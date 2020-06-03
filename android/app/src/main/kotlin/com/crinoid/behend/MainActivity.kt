package com.crinoid.behend

import android.content.Intent
import android.os.Bundle
import android.os.PersistableBundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugins.GeneratedPluginRegistrant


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
