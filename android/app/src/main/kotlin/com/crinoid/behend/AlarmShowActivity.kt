package com.crinoid.behend

import android.app.NotificationManager
import android.content.Context
import android.content.Intent
import android.database.Cursor
import android.media.AudioAttributes
import android.media.Ringtone
import android.media.RingtoneManager
import android.net.Uri
import android.os.Bundle
import android.os.PersistableBundle
import android.util.AttributeSet
import android.util.Log
import android.view.View
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class AlarmShowActivity : FlutterActivity() {
    private val CHANNEL = "com.crinoid.behend.intentargs"

    private val sharedData: HashMap<String, Int> = HashMap()
    private var methodChannel: MethodChannel? = null
    private var currentRingtone: Ringtone? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val currentAlarmSound = intent.getStringExtra("sound")
//        Log.d("asdf", "AlarmShowActivity with alarmId = " + intent.getIntExtra("alarmId",-1))
//        Log.d("asdf", "AlarmShowActivity with alarmId2 = " + savedInstanceState?.get("alarmId"))
        //TODO replace uri with the sound saved in alarm
        val alarmSound: Uri = RingtoneManager.getDefaultUri(RingtoneManager.TYPE_NOTIFICATION)
        val manager = RingtoneManager(this)
        currentRingtone = RingtoneManager.getRingtone(this, alarmSound)
        currentRingtone?.play()
    }

    override fun onCreateView(name: String?, context: Context?, attrs: AttributeSet?): View? {
        Log.d("asdf", "AlarmShowActivity with alarmId3 = " + intent.getIntExtra("alarmId",-1))
        return super.onCreateView(name, context, attrs)
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        if (methodChannel == null) {
            methodChannel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
        }
        methodChannel?.setMethodCallHandler { call, result ->
            if (call.method!!.contentEquals("getIntentArgs")) {
                handleSendIntent(intent)
                result.success(sharedData)
                sharedData.clear()
            } else if (call.method!!.contentEquals("getRingtoneList")) {
                var type = call.argument<Int>("type")
//                type = type ?: RingtoneManager.TYPE_ALARM
                type = RingtoneManager.TYPE_ALARM
                val manager = RingtoneManager(this)
//                manager.setType(type);

                val list: MutableMap<String, String> = HashMap()
                val cursor: Cursor = manager.cursor
                var i = 0
                while (cursor.moveToNext()) {
                    val notificationTitle: String = cursor.getString(RingtoneManager.TITLE_COLUMN_INDEX)
//                    val notificationUri: String = manager.getRingtoneUri(i++).path!!// cursor.getString(RingtoneManager.URI_COLUMN_INDEX).toString() + "/" + cursor.getString(RingtoneManager.ID_COLUMN_INDEX)
                    //instead of using the URI, using the position ixn cursor
                    list[notificationTitle] = "${i++}"
                }
//                cursor.close()
                result.success(list)
            } else if (call.method!!.contentEquals("playRingtone")) {
                val ringtoneUri = (call.arguments as String).toInt()
                Log.d("asdf", "try to play ringtone with uri : $ringtoneUri")
                val mgr = RingtoneManager(this)
//                mgr.setType(RingtoneManager.TYPE_ALARM);

//                val tmp = MediaStore.Audio.Media.getc
//                val index = mgr.getRingtonePosition(DEFAULT_RINGTONE_URI)
                currentRingtone = mgr.getRingtone(0)// Uri.parse(ringtoneUri)))
                currentRingtone?.audioAttributes = AudioAttributes.Builder()
                        .setUsage(AudioAttributes.USAGE_ALARM)
                        .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
                        .build()
//                RingtoneManager.get()
//                currentRingtone?.play()
            } else if (call.method!!.contentEquals("stopRingtone")) {
                Log.d("Asdf", "stop ringoten")
                currentRingtone?.stop()
                currentRingtone = null
            }
        }
    }

    override fun onDestroy() {
        super.onDestroy()
        currentRingtone?.stop()
        currentRingtone = null
    }

    override fun onNewIntent(intent: Intent) {
        // Handle intent when app is resumed
        super.onNewIntent(intent)
        handleSendIntent(intent)
        methodChannel?.invokeMethod("onNewIntent", sharedData)
        sharedData.clear()
    }

    private fun handleSendIntent(intent: Intent) {
        val currentAlarm = intent.getIntExtra("alarmId", -1)
        if (currentAlarm > 0) {
            val mNotificationManager = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
            mNotificationManager.cancel(currentAlarm)
        }
        sharedData["alarmId"] = currentAlarm
    }

    override fun getDartEntrypointFunctionName(): String {
        return "alarm";
    }
}