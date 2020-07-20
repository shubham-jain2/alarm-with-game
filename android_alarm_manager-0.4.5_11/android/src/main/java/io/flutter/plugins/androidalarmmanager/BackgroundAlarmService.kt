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
        fun getActivityIntent(context: Context, alarm: AlarmEntity?): Intent {
            var launchIntent: Intent? = null
            try {
                launchIntent = Intent(context, getAlarmActivity())
            } catch (e: Exception) {
                e.printStackTrace()
            }
            launchIntent!!.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP or Intent.FLAG_ACTIVITY_NO_USER_ACTION)
            launchIntent.putExtra("alarm", alarm)
            return launchIntent
        }

        private fun getAlarmActivity(): Class<*> {
            return Class.forName("com.crinoid.behend.AlarmShowActivity2")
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
                ACTION_ALARM_CLOSE -> handleCloseAlarmAction(notificationId)
                else -> {
                }
            }
        }
        return START_NOT_STICKY
    }

    private fun handleCloseAlarmAction(notificationId: Int) {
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
    private fun handleAlarmShowAction(intent: Intent, notificationId: Int) {
        AlarmAlertWakeLock.acquireCpuWakeLock(this)
        mTelephonyManager?.listen(mPhoneStateListener.init(), PhoneStateListener.LISTEN_CALL_STATE)
        setUpExecuter(notificationId)
        flutterBackgroundExecutor.executeDartCallbackInBackgroundIsolate(intent, null)
    }

    var bgChannel: MethodChannel? = null
    private fun setUpExecuter(notificationId: Int) {
        if (flutterBackgroundExecutor == null) {
            flutterBackgroundExecutor = FlutterBackgroundExecutor()
        }
        val context = applicationContext
        flutterBackgroundExecutor.startBackgroundIsolate(context)

        if (bgChannel == null)
            bgChannel = MethodChannel(flutterBackgroundExecutor.backgroundFlutterEngine.dartExecutor.binaryMessenger
                    , "myBackgroundChannel")
        bgChannel?.setMethodCallHandler { call: MethodCall, result: MethodChannel.Result ->
            if (call.method == "playAlarmFullScreen" || call.method == "playAlarmMin") {
                val alarm1 = call.arguments<HashMap<String, Any>>()!!

                val alarm = AlarmEntity(alarm1["id"]!!.toString().toInt(), alarm1["sortOrder"]!!.toString().toInt(), alarm1["title"]!!.toString()
                        , alarm1["soundType"]!!.toString())
//                val title = call.argument<String>("title")!!
//                val alarm = AlarmEntity(notificationId, title, sound)
                Log.d(TAG, "handleAlarmShowAction called from dart with args ")
                if (currentAlarm != null || isActivityRunning(getAlarmActivity())) {
                    showMissedAlarmNotification(alarm)
                } else {
                    executeAlarm(alarm)
                }

            }
            result.success("ok")
        }
    }

    private fun executeAlarm(alarm: AlarmEntity) {
        currentAlarm = alarm
        val activityShown = startFullScreenActivity(alarm)
        Log.d(TAG, "__---__activity is $activityShown shown-----")
        startForeground(alarm.id, showAlarmNotification(alarm
                , if (activityShown) NotificationCompat.PRIORITY_LOW else NotificationCompat.PRIORITY_MAX))
        startSound(alarm.soundType)
    }

    //    val alarmQueue = ArrayList<AlarmEntity>()
    var currentAlarm: AlarmEntity? = null

    private fun startSound(sound: String) {
//        var ringtoneUri = RingtoneManager.getDefaultUri(RingtoneManager.TYPE_NOTIFICATION)
//        if (!TextUtils.isEmpty(sound)) {
//            ringtoneUri = Uri.parse(sound)
//        }
        AlarmKlaxon.start(this, sound)
//        soundMgr?.play(ringtoneUri, 0);
    }

    private fun startFullScreenActivity(alarm: AlarmEntity): Boolean {
        try {
            startActivity(getActivityIntent(this, alarm))
        } catch (e: Exception) {
            e.printStackTrace()
            return false
        }
        return true
    }

    private fun showAlarmInProgressNotification(notificationId: Int): Notification? {
        Log.d(TAG, "showAlarmInProgressNotification $notificationId")
        val channelId = notificationId.toString() + ""

//        val continueIntent = PendingIntent.getActivity(this
//                , alarm.id, getActivityIntent(this, alarm)
//                , PendingIntent.FLAG_UPDATE_CURRENT)

        val mBuilder = NotificationCompat.Builder(this, channelId)
                .setSmallIcon(R.drawable.ic_stat_icon)
                .setLargeIcon(BitmapFactory.decodeResource(resources,
                        R.drawable.ic_launcher))
                .setContentTitle("Alarm in progress")
                .setContentText(SimpleDateFormat("EEE hh:mm aa", Locale("es", "ES")).format(Date()))
//        mBuilder.setContentIntent(continueIntent)
        mBuilder.priority = NotificationCompat.PRIORITY_MIN
        mBuilder.setCategory(NotificationCompat.CATEGORY_ALARM)
//        mBuilder.setFullScreenIntent(continueIntent, true)
        mBuilder.setAutoCancel(false)
//        mBuilder.addAction(NotificationCompat.Action(-1, "Cancel", cancelIntent))
//        mBuilder.setDeleteIntent(cancelIntent)
//        mBuilder.addAction(NotificationCompat.Action(-1, "Continue", continueIntent))
        val notifiation = mBuilder.build()
        notifiation.flags = notifiation.flags or Notification.FLAG_INSISTENT
        val mNotificationManager = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
        mNotificationManager.notify(notificationId, notifiation)
        return notifiation
    }

    private fun showMissedAlarmNotification(alarm: AlarmEntity): Notification? {
        Log.d(TAG, "showAlarmNotification $alarm")
        val channelId = "missed-alarm-channel"

        val mNotificationManager = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            var currentChannel = mNotificationManager.getNotificationChannel(channelId)
            if (currentChannel == null) {
                currentChannel = NotificationChannel(channelId, "Missed Alarms", NotificationManager.IMPORTANCE_LOW)
                mNotificationManager.createNotificationChannel(currentChannel)
            }
        }

        val mBuilder = NotificationCompat.Builder(this, channelId)
                .setSmallIcon(R.drawable.ic_stat_icon)
                .setLargeIcon(BitmapFactory.decodeResource(resources,
                        R.drawable.ic_launcher))
                .setContentTitle("Missed Alarm - ${alarm.title}")
                .setContentText(SimpleDateFormat("EEE hh:mm aa", Locale("es", "ES")).format(Date()))
        mBuilder.priority = NotificationCompat.PRIORITY_MIN
        mBuilder.setCategory(NotificationCompat.CATEGORY_ALARM)
        mBuilder.setAutoCancel(true)
        val notifiation = mBuilder.build()
        mNotificationManager.notify(alarm.id, notifiation)
        return notifiation
    }

    private fun showAlarmNotification(alarm: AlarmEntity, priority: Int): Notification? {
        Log.d(TAG, "showAlarmNotification $alarm")
        val channelId = alarm.id.toString() + ""

        val mNotificationManager = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            var currentChannel = mNotificationManager.getNotificationChannel(channelId)
            if (currentChannel == null) {
                currentChannel = NotificationChannel(channelId, alarm.title, NotificationManager.IMPORTANCE_HIGH)
                mNotificationManager.createNotificationChannel(currentChannel)
            }
        }
        val continueIntent = PendingIntent.getActivity(this
                , alarm.id, getActivityIntent(this, alarm)
                , PendingIntent.FLAG_UPDATE_CURRENT)
        val cancelIntent = PendingIntent.getService(this
                , alarm.id, getServiceIntent(this, alarm.id, ACTION_ALARM_CANCEL), PendingIntent.FLAG_UPDATE_CURRENT)
        val mBuilder = NotificationCompat.Builder(this, channelId)
                .setSmallIcon(R.drawable.ic_stat_icon)
                .setLargeIcon(BitmapFactory.decodeResource(resources,
                        R.drawable.ic_launcher))
                .setContentTitle(alarm.title)
                .setContentText(SimpleDateFormat("EEE hh:mm aa", Locale("es", "ES")).format(Date()))
        mBuilder.setContentIntent(continueIntent)
        mBuilder.priority = priority
        mBuilder.setCategory(NotificationCompat.CATEGORY_ALARM)
        mBuilder.setFullScreenIntent(continueIntent, true)
        mBuilder.setAutoCancel(true)
//        mBuilder.addAction(NotificationCompat.Action(-1, "Cancel", cancelIntent))
        mBuilder.setDeleteIntent(cancelIntent)
//        mBuilder.addAction(NotificationCompat.Action(-1, "Continue", continueIntent))
        val notifiation = mBuilder.build()
        notifiation.flags = notifiation.flags or Notification.FLAG_INSISTENT
//        mNotificationManager.notify(alarm.id, notifiation)
        return notifiation
    }

    protected open fun isActivityRunning(activityClass: Class<*>): Boolean {
        val activityManager = baseContext.getSystemService(Context.ACTIVITY_SERVICE) as ActivityManager
        val tasks = activityManager.getRunningTasks(Int.MAX_VALUE)
        for (task in tasks) {
            if (task != null)
                if (activityClass.canonicalName.equals((if (task.topActivity != null) task.topActivity else task.baseActivity).className, ignoreCase = true)) return true
        }
        return false
    }

    private fun stopAlarm() {
        currentAlarm = null
        mTelephonyManager!!.listen(mPhoneStateListener, PhoneStateListener.LISTEN_NONE)
        stopForeground(true)
        AlarmKlaxon.stop(this)
        AlarmAlertWakeLock.releaseCpuLock()
    }

    private fun handleAlarmContinueAction(notificationId: Int) {
//        showAlarmInProgressNotification(notificationId)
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
