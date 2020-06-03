package com.crinoid.behend

import android.content.Intent
import android.database.Cursor
import android.media.RingtoneManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel


class MainActivity : FlutterActivity() {
    private val CHANNEL = "com.crinoid.behend.intentargs"

    private val sharedData: HashMap<String, Int> = HashMap()
    private var methodChannel: MethodChannel? = null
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
                type = type ?: RingtoneManager.TYPE_ALARM
                val manager = RingtoneManager(this)
                manager.setType(type);

                val list: MutableMap<String, String> = HashMap()
                val cursor: Cursor = manager.cursor

                while (cursor.moveToNext()) {
                    val notificationTitle: String = cursor.getString(RingtoneManager.TITLE_COLUMN_INDEX)
                    val notificationUri: String = cursor.getString(RingtoneManager.URI_COLUMN_INDEX).toString() + "/" + cursor.getString(RingtoneManager.ID_COLUMN_INDEX)
                    list[notificationTitle] = notificationUri
                }
                result.success(list)
            }
        }
    }

    override fun onNewIntent(intent: Intent) {
        // Handle intent when app is resumed
        super.onNewIntent(intent)
        handleSendIntent(intent)
        methodChannel?.invokeMethod("onNewIntent", sharedData)
        sharedData.clear()
    }

    private fun handleSendIntent(intent: Intent) {
        sharedData["alarmId"] = intent.getIntExtra("alarmId", -1)
    }
}
