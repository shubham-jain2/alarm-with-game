// Copyright 2017 The Chromium Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

package io.flutter.plugins.androidalarmmanager;

import android.app.AlarmManager;
import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.BitmapFactory;
import android.media.AudioAttributes;
import android.media.AudioManager;
import android.media.RingtoneManager;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.os.VibrationEffect;
import android.os.Vibrator;
import android.text.TextUtils;
import android.util.Log;

import androidx.annotation.Nullable;
import androidx.annotation.RequiresApi;
import androidx.core.app.AlarmManagerCompat;
import androidx.core.app.JobIntentService;
import androidx.core.app.NotificationCompat;

import org.json.JSONException;
import org.json.JSONObject;

import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Date;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.concurrent.CountDownLatch;

import io.flutter.plugin.common.MethodChannel;
import io.flutter.plugin.common.PluginRegistry.PluginRegistrantCallback;

import static android.app.PendingIntent.FLAG_UPDATE_CURRENT;
import static androidx.core.app.NotificationCompat.CATEGORY_ALARM;
import static androidx.core.app.NotificationCompat.PRIORITY_HIGH;

public class AlarmService extends JobIntentService {
    private static final String TAG = "AlarmService";
    private static final String PERSISTENT_ALARMS_SET_KEY = "persistent_alarm_ids";
    protected static final String SHARED_PREFERENCES_KEY = "io.flutter.android_alarm_manager_plugin";
    private static final int JOB_ID = 1984; // Random job ID.
    private static final Object persistentAlarmsLock = new Object();

    // TODO(mattcarroll): make alarmQueue per-instance, not static.
    private static List<Intent> alarmQueue = Collections.synchronizedList(new LinkedList<Intent>());

    /**
     * Background Dart execution context.
     */
    private static FlutterBackgroundExecutor flutterBackgroundExecutor;

    private static MethodChannel bgChannel;

    /**
     * Schedule the alarm to be handled by the {@link AlarmService}.
     */
    public static void enqueueAlarmProcessing(Context context, Intent alarmContext) {
        enqueueWork(context, AlarmService.class, JOB_ID, alarmContext);
    }

    /**
     * Starts the background isolate for the {@link AlarmService}.
     *
     * <p>Preconditions:
     *
     * <ul>
     *   <li>The given {@code callbackHandle} must correspond to a registered Dart callback. If the
     *       handle does not resolve to a Dart callback then this method does nothing.
     *   <li>A static {pluginRegistrantCallback} must exist, otherwise a {@link
     *       PluginRegistrantException} will be thrown.
     * </ul>
     */
    public static void startBackgroundIsolate(Context context, long callbackHandle) {
        if (flutterBackgroundExecutor != null) {
            Log.w(TAG, "Attempted to start a duplicate background isolate. Returning...");
            return;
        }
        flutterBackgroundExecutor = new FlutterBackgroundExecutor();
        flutterBackgroundExecutor.startBackgroundIsolate(context, callbackHandle);
    }

    /**
     * Called once the Dart isolate ({@code flutterBackgroundExecutor}) has finished initializing.
     *
     * <p>Invoked by {@link AndroidAlarmManagerPlugin} when it receives the {@code
     * AlarmService.initialized} message. Processes all alarm events that came in while the isolate
     * was starting.
     */
    /* package */
    static void onInitialized() {
        Log.i(TAG, "AlarmService started!");
        synchronized (alarmQueue) {
            // Handle all the alarm events received before the Dart isolate was
            // initialized, then clear the queue.
            Iterator<Intent> i = alarmQueue.iterator();
            while (i.hasNext()) {
                flutterBackgroundExecutor.executeDartCallbackInBackgroundIsolate(i.next(), null);
            }
            alarmQueue.clear();
        }
    }

    /**
     * Sets the Dart callback handle for the Dart method that is responsible for initializing the
     * background Dart isolate, preparing it to receive Dart callback tasks requests.
     */
    public static void setCallbackDispatcher(Context context, long callbackHandle) {
        FlutterBackgroundExecutor.setCallbackDispatcher(context, callbackHandle);
    }

    /**
     * Sets the {@link PluginRegistrantCallback} used to register the plugins used by an application
     * with the newly spawned background isolate.
     *
     * <p>This should be invoked in {@lik Application.onCreate} with {@lik
     * GeneratedPluginRegistrant} in applications using the V1 embedding API in order to use other
     * plugins in the background isolate. For applications using the V2 embedding API, it is not
     * necessary to set a {@link PluginRegistrantCallback} as plugins are registered automatically.
     */
    public static void setPluginRegistrant(PluginRegistrantCallback callback) {
        // Indirectly set in FlutterBackgroundExecutor for backwards compatibility.
        FlutterBackgroundExecutor.setPluginRegistrant(callback);
    }

    private static void scheduleAlarm(
            Context context,
            int requestCode,
            boolean alarmClock,
            boolean allowWhileIdle,
            boolean repeating,
            boolean exact,
            boolean wakeup,
            long startMillis,
            long intervalMillis,
            boolean rescheduleOnReboot,
            long callbackHandle) {
        if (rescheduleOnReboot) {
            addPersistentAlarm(
                    context,
                    requestCode,
                    alarmClock,
                    allowWhileIdle,
                    repeating,
                    exact,
                    wakeup,
                    startMillis,
                    intervalMillis,
                    callbackHandle);
        }
//        Uri tmpo = RingtoneManager.getDefaultUri(RingtoneManager.TYPE_NOTIFICATION);
//        Uri ringtoneUri = Uri.parse("content://media/internal/audio/media/170");
//
//        new AsyncRingtonePlayer(context).play(ringtoneUri,0);

        // Create an Intent for the alarm and set the desired Dart callback handle.
        Intent alarm = new Intent(context, AlarmBroadcastReceiver.class);
        alarm.putExtra("id", requestCode);
        alarm.putExtra("callbackHandle", callbackHandle);
        PendingIntent pendingIntent = //PendingIntent.getActivity(context, requestCode, launchIntent, FLAG_UPDATE_CURRENT);
                PendingIntent.getBroadcast(context, requestCode, alarm, FLAG_UPDATE_CURRENT);

        // Use the appropriate clock.
        int clock = AlarmManager.RTC;
        if (wakeup) {
            clock = AlarmManager.RTC_WAKEUP;
        }

        // Schedule the alarm.
        AlarmManager manager = (AlarmManager) context.getSystemService(Context.ALARM_SERVICE);

        if (alarmClock) {
            AlarmManagerCompat.setAlarmClock(manager, startMillis, pendingIntent, pendingIntent);
            return;
        }

        if (exact) {
            if (repeating) {
                manager.setRepeating(clock, startMillis, intervalMillis, pendingIntent);
            } else {
                if (allowWhileIdle) {
                    AlarmManagerCompat.setExactAndAllowWhileIdle(manager, clock, startMillis, pendingIntent);
                } else {
                    AlarmManagerCompat.setExact(manager, clock, startMillis, pendingIntent);
                }
            }
        } else {
            if (repeating) {
                manager.setInexactRepeating(clock, startMillis, intervalMillis, pendingIntent);
            } else {
                if (allowWhileIdle) {
                    AlarmManagerCompat.setAndAllowWhileIdle(manager, clock, startMillis, pendingIntent);
                } else {
                    manager.set(clock, startMillis, pendingIntent);
                }
            }
        }
    }

    public static boolean isAlarmScheduled(Context context, int requestCode) {
        // Check the alarm with the system alarm service.
        Intent alarm = new Intent(context, AlarmBroadcastReceiver.class);
        PendingIntent existingIntent =
                PendingIntent.getBroadcast(context, requestCode, alarm, PendingIntent.FLAG_NO_CREATE);
        if (existingIntent == null) {
//            Log.i(TAG, "Alarm not found");
            return false;
        }
        return true;
    }

    public static ArrayList<Boolean> areAlarmsScheduled(Context context, ArrayList<Integer> requestCodes) {
        ArrayList<Boolean> result = new ArrayList<>();
        for (int i = 0; i < requestCodes.size(); i++) {
            result.add(isAlarmScheduled(context, requestCodes.get(i)));
        }
        Log.i(TAG, "scheduled check: " + requestCodes + " status: " + result);

        return result;
    }

    private Intent getActivityIntent(Context context, int requestCode, String sound) {
        Intent launchIntent = null;
        try {
            launchIntent = new Intent(context,
                    Class.forName("com.crinoid.behend.AlarmShowActivity"));
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
//        Intent launchIntent = context.getPackageManager().getLaunchIntentForPackage("com.crinoid.behend");
        assert launchIntent != null;
        launchIntent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TOP);
        launchIntent.putExtra("alarmId", requestCode);
        launchIntent.putExtra("sound", sound);

        return launchIntent;
    }

    private Intent getServiceIntent(Context context, int requestCode) {
        Intent launchIntent = new Intent(this, AlarmService.class);
        launchIntent.putExtra("alarmId", requestCode);
        return launchIntent;
    }

    /**
     * Schedules a one-shot alarm to be executed once in the future.
     */
    public static void setOneShot(Context context, AndroidAlarmManagerPlugin.OneShotRequest request) {
        final boolean repeating = false;
        scheduleAlarm(
                context,
                request.requestCode,
                request.alarmClock,
                request.allowWhileIdle,
                repeating,
                request.exact,
                request.wakeup,
                request.startMillis,
                0,
                request.rescheduleOnReboot,
                request.callbackHandle);
    }

    /**
     * Schedules a periodic alarm to be executed repeatedly in the future.
     */
    public static void setPeriodic(
            Context context, AndroidAlarmManagerPlugin.PeriodicRequest request) {
        final boolean repeating = true;
        final boolean allowWhileIdle = false;
        final boolean alarmClock = false;
        scheduleAlarm(
                context,
                request.requestCode,
                alarmClock,
                allowWhileIdle,
                repeating,
                request.exact,
                request.wakeup,
                request.startMillis,
                request.intervalMillis,
                request.rescheduleOnReboot,
                request.callbackHandle);
    }

    /**
     * Cancels an alarm with ID {@code requestCode}.
     */
    public static void cancel(Context context, int requestCode) {
        // Clear the alarm if it was set to be rescheduled after reboots.
        clearPersistentAlarm(context, requestCode);

        // Cancel the alarm with the system alarm service.
        Intent alarm = new Intent(context, AlarmBroadcastReceiver.class);
        PendingIntent existingIntent =
                PendingIntent.getBroadcast(context, requestCode, alarm, PendingIntent.FLAG_NO_CREATE);
        if (existingIntent == null) {
            Log.i(TAG, "cancel: failed, not found for id " + requestCode);
            return;
        }
        Log.i(TAG, "cancel: successful for id " + requestCode);

        AlarmManager manager = (AlarmManager) context.getSystemService(Context.ALARM_SERVICE);
        manager.cancel(existingIntent);
    }

    private static String getPersistentAlarmKey(int requestCode) {
        return "android_alarm_manager/persistent_alarm_" + Integer.toString(requestCode);
    }

    private static void addPersistentAlarm(
            Context context,
            int requestCode,
            boolean alarmClock,
            boolean allowWhileIdle,
            boolean repeating,
            boolean exact,
            boolean wakeup,
            long startMillis,
            long intervalMillis,
            long callbackHandle) {
        HashMap<String, Object> alarmSettings = new HashMap<>();
        alarmSettings.put("alarmClock", alarmClock);
        alarmSettings.put("allowWhileIdle", allowWhileIdle);
        alarmSettings.put("repeating", repeating);
        alarmSettings.put("exact", exact);
        alarmSettings.put("wakeup", wakeup);
        alarmSettings.put("startMillis", startMillis);
        alarmSettings.put("intervalMillis", intervalMillis);
        alarmSettings.put("callbackHandle", callbackHandle);
        JSONObject obj = new JSONObject(alarmSettings);
        String key = getPersistentAlarmKey(requestCode);
        SharedPreferences prefs = context.getSharedPreferences(SHARED_PREFERENCES_KEY, 0);

        synchronized (persistentAlarmsLock) {
            Set<String> persistentAlarms = prefs.getStringSet(PERSISTENT_ALARMS_SET_KEY, null);
            if (persistentAlarms == null) {
                persistentAlarms = new HashSet<>();
            }
            if (persistentAlarms.isEmpty()) {
                RebootBroadcastReceiver.enableRescheduleOnReboot(context);
            }
            persistentAlarms.add(Integer.toString(requestCode));
            prefs
                    .edit()
                    .putString(key, obj.toString())
                    .putStringSet(PERSISTENT_ALARMS_SET_KEY, persistentAlarms)
                    .apply();
        }
    }

    private static void clearPersistentAlarm(Context context, int requestCode) {
        SharedPreferences p = context.getSharedPreferences(SHARED_PREFERENCES_KEY, 0);
        synchronized (persistentAlarmsLock) {
            Set<String> persistentAlarms = p.getStringSet(PERSISTENT_ALARMS_SET_KEY, null);
            if ((persistentAlarms == null) || !persistentAlarms.contains(requestCode)) {
                return;
            }
            persistentAlarms.remove(requestCode);
            String key = getPersistentAlarmKey(requestCode);
            p.edit().remove(key).putStringSet(PERSISTENT_ALARMS_SET_KEY, persistentAlarms).apply();

            if (persistentAlarms.isEmpty()) {
                RebootBroadcastReceiver.disableRescheduleOnReboot(context);
            }
        }
    }

    public static void reschedulePersistentAlarms(Context context) {
        synchronized (persistentAlarmsLock) {
            SharedPreferences p = context.getSharedPreferences(SHARED_PREFERENCES_KEY, 0);
            Set<String> persistentAlarms = p.getStringSet(PERSISTENT_ALARMS_SET_KEY, null);
            // No alarms to reschedule.
            if (persistentAlarms == null) {
                return;
            }

            Iterator<String> it = persistentAlarms.iterator();
            while (it.hasNext()) {
                int requestCode = Integer.parseInt(it.next());
                String key = getPersistentAlarmKey(requestCode);
                String json = p.getString(key, null);
                if (json == null) {
                    Log.e(
                            TAG, "Data for alarm request code " + Integer.toString(requestCode) + " is invalid.");
                    continue;
                }
                try {
                    JSONObject alarm = new JSONObject(json);
                    boolean alarmClock = alarm.getBoolean("alarmClock");
                    boolean allowWhileIdle = alarm.getBoolean("allowWhileIdle");
                    boolean repeating = alarm.getBoolean("repeating");
                    boolean exact = alarm.getBoolean("exact");
                    boolean wakeup = alarm.getBoolean("wakeup");
                    long startMillis = alarm.getLong("startMillis");
                    long intervalMillis = alarm.getLong("intervalMillis");
                    long callbackHandle = alarm.getLong("callbackHandle");
                    scheduleAlarm(
                            context,
                            requestCode,
                            alarmClock,
                            allowWhileIdle,
                            repeating,
                            exact,
                            wakeup,
                            startMillis,
                            intervalMillis,
                            false,
                            callbackHandle);
                } catch (JSONException e) {
                    Log.e(TAG, "Data for alarm request code " + requestCode + " is invalid: " + json);
                }
            }
        }
    }

    @Override
    public int onStartCommand(@Nullable Intent intent, int flags, int startId) {
        int cancelAlarmId = intent.getIntExtra("alarmId", -1);
        if (cancelAlarmId > 0) {
            bgChannel.invokeMethod("alarmCancelled", cancelAlarmId);
            NotificationManager mNotificationManager = (NotificationManager) getSystemService(Context.NOTIFICATION_SERVICE);
            mNotificationManager.cancel(cancelAlarmId);
        }
        new AsyncRingtonePlayer(this).stop();
        return super.onStartCommand(intent, flags, startId);
    }

    @Override
    public void onCreate() {
        super.onCreate();
        if (flutterBackgroundExecutor == null) {
            flutterBackgroundExecutor = new FlutterBackgroundExecutor();
        }
        Context context = getApplicationContext();
        flutterBackgroundExecutor.startBackgroundIsolate(context);
//      Log.d(TAG, "onCreate() called starting main activity");
        bgChannel = new MethodChannel(flutterBackgroundExecutor.getBackgroundFlutterEngine().getDartExecutor().getBinaryMessenger()
                , "myBackgroundChannel");

        bgChannel.setMethodCallHandler((call, result) -> {
            if (call.method.equals("playAlarmFullScreen")) {
                Log.d(TAG, "playAlarmFullScreen called from dart with args " + call.arguments);
                if (Build.VERSION.SDK_INT > Build.VERSION_CODES.P) {
                    Log.d(TAG, "overriding for android p+");
                    //TODO overriding full screen alarm to minmal alarm for 29 and above android. need to find a way around this
                    showAlarmNotification(call.<Integer>argument("id"), call.argument("title"), call.argument("soundType"), true);
                } else {
                    try {
//                    JSONObject alarmData = new JSONObject(call.arguments.toString());
                        startActivity(getActivityIntent(context, call.<Integer>argument("id"), call.argument("soundType")));
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                }
            } else if (call.method.equals("playAlarmMin")) {
                Log.d(TAG, "playAlarmMin called from dart with args " + call.arguments);
                showAlarmNotification(call.<Integer>argument("id"), call.argument("title"), call.argument("soundType"), false);
            }
            result.success("ok");
        });
    }

    @RequiresApi(api = Build.VERSION_CODES.O)
    private void setNotificationChannelAudio(NotificationChannel notificationChannel, Uri ringtoneUri) {
        AudioAttributes audioAttributes = new AudioAttributes.Builder()
                .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
                .setUsage(AudioAttributes.USAGE_ALARM)
                .build();
        notificationChannel.setSound(ringtoneUri, audioAttributes);
        notificationChannel.enableVibration(true);
        notificationChannel.setVibrationPattern(getVibrationPattern());
    }

    private void showAlarmNotification(int alarmId, String title, String sound, boolean withFullScreen) {
        Log.d("asdf", "showAlarmNotification " + alarmId + " " + title + " " + sound + " " + withFullScreen);
        String channelId = alarmId + "";
        //RingtoneManager.getDefaultUri(RingtoneManager.TYPE_NOTIFICATION)
        Uri ringtoneUri = RingtoneManager.getDefaultUri(RingtoneManager.TYPE_NOTIFICATION);
        if (!TextUtils.isEmpty(sound)) {
            ringtoneUri = Uri.parse(sound);
        }
        NotificationManager mNotificationManager = (NotificationManager) getSystemService(Context.NOTIFICATION_SERVICE);
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            NotificationChannel currentChannel = mNotificationManager.getNotificationChannel(channelId);
            if (currentChannel == null) {
                currentChannel = new NotificationChannel(channelId, title, NotificationManager.IMPORTANCE_HIGH);
                setNotificationChannelAudio(currentChannel, ringtoneUri);
                mNotificationManager.createNotificationChannel(currentChannel);
            } else {
                setNotificationChannelAudio(currentChannel, ringtoneUri);
            }
        }
        PendingIntent continueIntent = PendingIntent.getActivity(this
                , alarmId, getActivityIntent(this, alarmId, sound)
                , FLAG_UPDATE_CURRENT);
        PendingIntent cancelIntent = PendingIntent.getService(this
                , alarmId, getServiceIntent(this, alarmId), FLAG_UPDATE_CURRENT);

        NotificationCompat.Builder mBuilder =
                new NotificationCompat.Builder(this, channelId)
                        .setSmallIcon(R.drawable.ic_stat_icon)
                        .setVibrate(getVibrationPattern())
                        .setLargeIcon(BitmapFactory.decodeResource(getResources(),
                                R.drawable.ic_launcher))
                        .setContentTitle(title)
                        .setContentText(new SimpleDateFormat("EEE hh:mm aa", new Locale("es", "ES")).format(new Date()));
        mBuilder.setContentIntent(continueIntent);
        mBuilder.setPriority(PRIORITY_HIGH);
        mBuilder.setCategory(CATEGORY_ALARM);

//        new AsyncRingtonePlayer(this).play(ringtoneUri, 0);
        mBuilder.setSound(ringtoneUri, AudioManager.STREAM_ALARM);
        if (withFullScreen) {
            mBuilder.setFullScreenIntent(continueIntent, true);
        }

        mBuilder.setAutoCancel(true);

        mBuilder.addAction(new NotificationCompat.Action(-1, "Cancel", cancelIntent));
        mBuilder.addAction(new NotificationCompat.Action(-1, "Continue", continueIntent));
        Notification notifiation = mBuilder.build();
        notifiation.flags |= Notification.FLAG_INSISTENT;
        mNotificationManager.notify(alarmId, notifiation);
        setVibration();
    }

    public static long[] getVibrationPattern() {
        return new long[]{0, 500, 1000};
    }

    private void setVibration() {
        Vibrator v = (Vibrator) getSystemService(Context.VIBRATOR_SERVICE);
        // Vibrate for 500 milliseconds
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            v.vibrate(VibrationEffect.createOneShot(500, VibrationEffect.DEFAULT_AMPLITUDE));
        } else {
            //deprecated in API 26
            v.vibrate(500);
        }
    }

    private void readPreferences() {

    }

    private boolean isOverlayEnabled() {
        return false;
    }

    /**
     * Executes a Dart callback, as specified within the incoming {@code intent}.
     *
     * <p>Invoked by our {@link JobIntentService} superclass after a call to {@link
     * JobIntentService#enqueueWork(Context, Class, int, Intent);}.
     *
     * <p>If there are no pre-existing callback execution requests, other than the incoming {@code
     * intent}, then the desired Dart callback is invoked immediately.
     *
     * <p>If there are any pre-existing callback requests that have yet to be executed, the incoming
     * {@code intent} is added to the {@link #alarmQueue} to invoked later, after all pre-existing
     * callbacks have been executed.
     */
    @Override
    protected void onHandleWork(final Intent intent) {
        // If we're in the middle of processing queued alarms, add the incoming
        // intent to the queue and return.
        synchronized (alarmQueue) {
            if (!flutterBackgroundExecutor.isRunning()) {
                Log.i(TAG, "AlarmService has not yet started.");
                alarmQueue.add(intent);
                return;
            }
        }

        // There were no pre-existing callback requests. Execute the callback
        // specified by the incoming intent.
        final CountDownLatch latch = new CountDownLatch(1);
        new Handler(getMainLooper())
                .post(
                        new Runnable() {
                            @Override
                            public void run() {
                                flutterBackgroundExecutor.executeDartCallbackInBackgroundIsolate(intent, latch);
                            }
                        });

        try {
            latch.await();
        } catch (InterruptedException ex) {
            Log.i(TAG, "Exception waiting to execute Dart callback", ex);
        }
    }
}
