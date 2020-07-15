package com.crinoid.behend

import android.app.NotificationManager
import android.content.Context
import android.content.Intent
import android.database.Cursor
import android.media.AudioAttributes
import android.media.AudioAttributes.USAGE_ALARM
import android.media.Ringtone
import android.media.RingtoneManager
import android.net.Uri
import android.os.Build
import android.provider.Settings
import android.util.Log
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel


class MainActivity : FlutterActivity() {
    private val CHANNEL = "com.crinoid.behend.intentargs"

    private val sharedData: HashMap<String, Int> = HashMap()
    private var methodChannel: MethodChannel? = null
    private var currentRingtone: Ringtone? = null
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
                    val notificationUri: String = manager.getRingtoneUri(i++).path!!// cursor.getString(RingtoneManager.URI_COLUMN_INDEX).toString() + "/" + cursor.getString(RingtoneManager.ID_COLUMN_INDEX)
                    val ringtoneURI: Uri = manager.getRingtoneUri(cursor.position)
                    val stringUri = ringtoneURI.toString()
                    //instead of using the URI, using the position ixn cursor
                    list[notificationTitle] = stringUri//notificationUri//"${i++}"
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
                        .setUsage(USAGE_ALARM)
                        .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
                        .build()
//                RingtoneManager.get()
//                currentRingtone?.play()
            } else if (call.method!!.contentEquals("stopRingtone")) {
                Log.d("Asdf", "stop ringoten")
                currentRingtone?.stop()
            } else if (call.method!!.contentEquals("isOverlayPolicyAccessGranted")) {
                result.success(isOverlayPermissionEnabled())
            } else if (call.method!!.contentEquals("gotoOverlaySettings")) {
                showOverlaySetting()
                result.success(true)
            }
        }
    }
    override fun onStart() {
        super.onStart()
        startActivity(Intent(this,AlarmShowActivity2::class.java))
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

    private fun isOverlayPermissionEnabled(): Boolean {
        if (if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
                    !Settings.canDrawOverlays(this)
                } else {
                    return true;
                }) {
            return false
        }
        return true
    }

    private fun showOverlaySetting() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
            val settingIntent = Intent(Settings.ACTION_MANAGE_OVERLAY_PERMISSION, Uri.parse("package:$packageName"))
            startActivityForResult(settingIntent, 0)
        }
    }
}
