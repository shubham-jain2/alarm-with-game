package com.crinoid.behend

import android.app.NotificationManager
import android.content.Context
import android.content.Intent
import android.database.Cursor
import android.media.RingtoneManager
import android.net.Uri
import android.os.Build
import android.provider.Settings
import androidx.core.app.NotificationManagerCompat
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
                val manager = RingtoneManager(this)
                val list: MutableMap<String, String> = HashMap()
                val cursor: Cursor = manager.cursor
                while (cursor.moveToNext()) {
                    val notificationTitle: String = cursor.getString(RingtoneManager.TITLE_COLUMN_INDEX)
                    val ringtoneURI: Uri = manager.getRingtoneUri(cursor.position)
                    val stringUri = ringtoneURI.toString()
                    //instead of using the URI, using the position ixn cursor
                    list[notificationTitle] = stringUri//notificationUri//"${i++}"
                }
                result.success(list)
            } else if (call.method!!.contentEquals("isOverlayPolicyAccessGranted")) {
                result.success(isOverlayPermissionEnabled())
            } else if (call.method!!.contentEquals("gotoOverlaySettings")) {
                showOverlaySetting()
                result.success(true)
            } else if (call.method!!.contentEquals("isNotificationsAllowed")) {
                result.success(checkNotificationsEnabled())
            } else if (call.method!!.contentEquals("navigateToNotificationSettings")) {
                result.success(navigateToNotificationSettings())
            }
        }
    }

    private fun checkNotificationsEnabled(): Boolean {
        return NotificationManagerCompat.from(context).areNotificationsEnabled()
    }

    private fun navigateToNotificationSettings(): Boolean {
        val intent = Intent()
        when {
            Build.VERSION.SDK_INT >= Build.VERSION_CODES.O -> {
                intent.action = Settings.ACTION_APP_NOTIFICATION_SETTINGS
                intent.putExtra(Settings.EXTRA_APP_PACKAGE, context.packageName)
            }
            Build.VERSION.SDK_INT >= Build.VERSION_CODES.LOLLIPOP -> {
                intent.action = "android.settings.APP_NOTIFICATION_SETTINGS"
                intent.putExtra("app_package", context.packageName)
                intent.putExtra("app_uid", context.applicationInfo.uid)
            }
            else -> {
                intent.action = Settings.ACTION_APPLICATION_DETAILS_SETTINGS
                intent.addCategory(Intent.CATEGORY_DEFAULT)
                intent.data = Uri.parse("package:" + context.packageName)
            }
        }
        try {
            context.startActivity(intent)
        } catch (e: Exception) {
            e.printStackTrace()
            return false
        }
        return true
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
                    return true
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

    override fun onStart() {
        super.onStart()
//        startActivity(Intent(this, AlarmShowActivity2::class.java))

    }
}
