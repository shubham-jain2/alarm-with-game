package io.flutter.plugins.androidalarmmanager

import android.app.*
import android.content.Context
import android.content.Intent
import android.graphics.BitmapFactory
import android.os.Build
import android.os.IBinder
import android.telephony.PhoneStateListener
import android.telephony.TelephonyManager
import android.text.TextUtils
import android.util.Log
import androidx.core.app.NotificationCompat
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugins.androidalarmmanager.AlarmService.flutterBackgroundExecutor
import io.flutter.plugins.androidalarmmanager.Utils.*
import java.text.SimpleDateFormat
import java.util.*

abstract class BackgroundAlarmService : Service() {
    private val TAG: String = "BackgroundAlarmService"

    companion object {
        open fun getActivityIntent(context: Context, requestCode: Int, sound: String?): Intent {
            var launchIntent: Intent? = null
            try {
                launchIntent = Intent(context,
                        Class.forName("com.crinoid.behend.AlarmShowActivity2"))
            } catch (e: Exception) {
                e.printStackTrace()
            }
            launchIntent!!.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP or Intent.FLAG_ACTIVITY_NO_USER_ACTION)
            launchIntent.putExtra("alarmId", requestCode)
            launchIntent.putExtra("sound", sound)
            return launchIntent
        }

        fun startWithAction(context: Context, title: String?, sound: String?, notificationId: Int, action: String) {
            val intent = getServiceIntent(context, notificationId, action)
            sound.let { intent.putExtra("SOUND", it) }
            title.let { intent.putExtra("TITLE", it) }
            if (action != ACTION_ALARM_CANCEL && action != ACTION_ALARM_CONTINUE && Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                context.startForegroundService(intent)
            } else {
                context.startService(intent)
            }
        }

        fun getServiceIntent(context: Context, requestCode: Int, action: String): Intent {
            val launchIntent = Intent(context, AlarmService::class.java)
            launchIntent.putExtra(ACTIVE_ALARM_NOTIFICATION_ID, requestCode)
            if (!TextUtils.isEmpty(action)) launchIntent.action = action
            return launchIntent
        }

    }


    override fun onStartCommand(intent: Intent, flags: Int, startId: Int): Int {
        val action = intent.action
        if (action != null) {
            val notificationId = intent.getIntExtra(ACTIVE_ALARM_NOTIFICATION_ID, 0)
            when (action) {
                ACTION_ALARM_CANCEL -> handleAlarmCancelAction(notificationId)
                ACTION_ALARM_CONTINUE -> handleAlarmContinueAction(notificationId)
                ACTION_ALARM_SHOW_FULL -> handleAlarmShowAction(intent, notificationId)
                ACTION_ALARM_UPCOMING -> handleUpcomingAlarmAction(intent, notificationId)
                else -> {
                }
            }
        }
        return START_NOT_STICKY
    }

    private fun handleUpcomingAlarmAction(intent: Intent, notificationId: Int) {

    }

    override fun onCreate() {
        super.onCreate()
        mTelephonyManager = getSystemService(Context.TELEPHONY_SERVICE) as TelephonyManager

    }

    private var mTelephonyManager: TelephonyManager? = null

    /** Listener for changes in phone state.  */
    private val mPhoneStateListener = PhoneStateChangeListener()
    protected fun handleAlarmShowAction(intent: Intent, notificationId: Int) {
        AlarmAlertWakeLock.acquireCpuWakeLock(this)
        mTelephonyManager?.listen(mPhoneStateListener.init(), PhoneStateListener.LISTEN_CALL_STATE)
        setUpExecuter(notificationId)
        flutterBackgroundExecutor.executeDartCallbackInBackgroundIsolate(intent, null)
    }

    var bgChannel: MethodChannel? = null
    private fun setUpExecuter(notificationId: Int) {
        if (AlarmService.flutterBackgroundExecutor == null) {
            AlarmService.flutterBackgroundExecutor = FlutterBackgroundExecutor()
        }
        val context = applicationContext
        AlarmService.flutterBackgroundExecutor.startBackgroundIsolate(context)
//      Log.d(TAG, "onCreate() called starting main activity");
        //      Log.d(TAG, "onCreate() called starting main activity");
        if (bgChannel == null)
            bgChannel = MethodChannel(AlarmService.flutterBackgroundExecutor.backgroundFlutterEngine.dartExecutor.binaryMessenger
                    , "myBackgroundChannel")
        bgChannel?.setMethodCallHandler { call: MethodCall, result: MethodChannel.Result ->
            if (call.method == "playAlarmFullScreen" || call.method == "playAlarmMin") {
                //        val title = intent.getStringExtra("TITLE")
                val sound = call.argument<String>("soundType")!!
                val title = call.argument<String>("title")!!
                Log.d(TAG, "handleAlarmShowAction called from dart with args ")
//        if (showFull) {
                var activityShown = startFullScreenActivity(notificationId, sound)
                activityShown = activityShown
                Log.d(TAG, "__---__activity is $activityShown shown-----")
                startForeground(notificationId, showAlarmNotification(notificationId, title, sound, true
                        , if (activityShown) NotificationCompat.PRIORITY_LOW else NotificationCompat.PRIORITY_MAX))
//        } else {
//            startForeground(notificationId, showAlarmNotification(notificationId, title, sound, false
//                    , NotificationCompat.PRIORITY_MAX))
//        }
                startSound(sound)
//                handleAlarmShowAction(call.argument("title")!!, call.argument("soundType")!!, call.argument("id")!!)
//                int alarmId = call.<Integer>argument("id");
//                BackgroundAlarmService.Companion.startWithAction(this, call.argument("title"), call.argument("soundType"), alarmId, Utils.ACTION_ALARM_SHOW_FULL);
            }
//            else if (call.method.equals("playAlarmMin")) {
//                int alarmId = call.<Integer>argument("id");
//                BackgroundAlarmService.Companion.startWithAction(this, call.<String>argument("title"), call.<String>argument("soundType"), alarmId, Utils.ACTION_ALARM_SHOW_MIN);
//            }
            result.success("ok")
        }
    }

    private fun startSound(sound: String) {
//        var ringtoneUri = RingtoneManager.getDefaultUri(RingtoneManager.TYPE_NOTIFICATION)
//        if (!TextUtils.isEmpty(sound)) {
//            ringtoneUri = Uri.parse(sound)
//        }
        AlarmKlaxon.start(this, sound)
//        soundMgr?.play(ringtoneUri, 0);
    }

    private fun startFullScreenActivity(notificationId: Int, sound: String?): Boolean {
        try {
            startActivity(getActivityIntent(this, notificationId, sound))
        } catch (e: Exception) {
            e.printStackTrace()
            return false
        }
        return true
    }

    private fun showAlarmNotification(alarmId: Int, title: String, sound: String, withFullScreen: Boolean, priority: Int): Notification? {
        Log.d(TAG, "showAlarmNotification $alarmId $title $sound $withFullScreen")
        val channelId = alarmId.toString() + ""

        val mNotificationManager = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            var currentChannel = mNotificationManager.getNotificationChannel(channelId)
            if (currentChannel == null) {
                currentChannel = NotificationChannel(channelId, title, NotificationManager.IMPORTANCE_HIGH)
                mNotificationManager.createNotificationChannel(currentChannel)
            }
        }
        val continueIntent = PendingIntent.getActivity(this
                , alarmId, getActivityIntent(this, alarmId, sound)
                , PendingIntent.FLAG_UPDATE_CURRENT)
        val cancelIntent = PendingIntent.getService(this
                , alarmId, getServiceIntent(this, alarmId, ACTION_ALARM_CANCEL), PendingIntent.FLAG_UPDATE_CURRENT)
        val mBuilder = NotificationCompat.Builder(this, channelId)
                .setSmallIcon(R.drawable.ic_stat_icon)
                .setLargeIcon(BitmapFactory.decodeResource(resources,
                        R.drawable.ic_launcher))
                .setContentTitle(title)
                .setContentText(SimpleDateFormat("EEE hh:mm aa", Locale("es", "ES")).format(Date()))
        mBuilder.setContentIntent(continueIntent)
        mBuilder.priority = priority
        mBuilder.setCategory(NotificationCompat.CATEGORY_ALARM)
//        AsyncRingtonePlayer(this).stop();
//        new AsyncRingtonePlayer(this).play(ringtoneUri, 0);
//        mBuilder.setSound(ringtoneUri, AudioManager.STREAM_ALARM)
        if (withFullScreen) {
            mBuilder.setFullScreenIntent(continueIntent, true)
        }
        mBuilder.setAutoCancel(true)
//        mBuilder.addAction(NotificationCompat.Action(-1, "Cancel", cancelIntent))
        mBuilder.setDeleteIntent(cancelIntent)
//        mBuilder.addAction(NotificationCompat.Action(-1, "Continue", continueIntent))
        val notifiation = mBuilder.build()
        notifiation.flags = notifiation.flags or Notification.FLAG_INSISTENT
        mNotificationManager.notify(alarmId, notifiation)
//        setVibration()
        return notifiation
    }


    private fun stopAlarm() {
        mTelephonyManager!!.listen(mPhoneStateListener, PhoneStateListener.LISTEN_NONE)
        stopForeground(true)
        AlarmKlaxon.stop(this)
        AlarmAlertWakeLock.releaseCpuLock()
    }

    private fun handleAlarmContinueAction(notificationId: Int) {
        stopAlarm()
    }

    private fun handleAlarmCancelAction(notificationId: Int) {
        bgChannel?.invokeMethod("alarmCancelled", notificationId);
        stopAlarm()
    }

    override fun onBind(intent: Intent?): IBinder? {
        return null
    }

    override fun onDestroy() {
        super.onDestroy()
        AlarmKlaxon.stop(this)
//        soundMgr?.stop()
    }

    private class PhoneStateChangeListener : PhoneStateListener() {
        private var mPhoneCallState = 0
        fun init(): PhoneStateChangeListener {
            mPhoneCallState = -1
            return this
        }

        override fun onCallStateChanged(state: Int, ignored: String) {
            if (mPhoneCallState == -1) {
                mPhoneCallState = state
            }
            if (state != TelephonyManager.CALL_STATE_IDLE && state != mPhoneCallState) {
//                startService(AlarmStateManager.createStateChangeIntent(this@AlarmService,
//                        "AlarmService", mCurrentAlarm, AlarmInstance.MISSED_STATE))
            }
        }
    }

}
