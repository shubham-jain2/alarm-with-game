package com.crinoid.behend

import android.content.Context
import android.graphics.PixelFormat
import android.os.Build
import android.os.Bundle
import android.view.Gravity
import android.view.LayoutInflater
import android.view.View
import android.view.WindowManager
import androidx.annotation.LayoutRes
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.android.FlutterView
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugins.androidalarmmanager.BackgroundAlarmService
import io.flutter.plugins.androidalarmmanager.Utils


class AlarmShowActivity3 : FlutterActivity() {
    var rootView: View? = null
    private var flutterView: FlutterView? = null

    private var methodChannel: MethodChannel? = null
    private val CHANNEL = "com.crinoid.behend.alarmappear"

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        updateStatusBarTransparency(false, true, false)
        setContentView(R.layout.view_alarm_show)
        try {
            rootView = setupOverlay(R.layout.flutter_view_layout)
        } catch (e: Exception) {
            e.printStackTrace()
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O_MR1) {
            setShowWhenLocked(true)
            setTurnScreenOn(true)
        } else {
            this.window.addFlags(WindowManager.LayoutParams.FLAG_SHOW_WHEN_LOCKED or
                    WindowManager.LayoutParams.FLAG_TURN_SCREEN_ON)
        }
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        setupFlutterEngine(flutterEngine)
    }

    override fun getDartEntrypointFunctionName(): String {
        return "alarm";
    }

    private fun setupFlutterEngine(flutterEngine: FlutterEngine) {
        methodChannel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
        methodChannel?.setMethodCallHandler { call, result ->
            when {
                call.method!!.contentEquals("cancelClicked") -> {
                    val requestCode = (call.arguments as ArrayList<Int>)[0]
                    handleCancel(requestCode)
                    result.success(true)
                }
                call.method!!.contentEquals("continueClicked") -> {
                    val requestCode = (call.arguments as ArrayList<Int>)[0]
                    handleContinue(requestCode)
                    result.success(true)
                }
                call.method!!.contentEquals("closeClicked") -> {
                    val requestCode = (call.arguments as ArrayList<Int>)[0]
                    handleClose(requestCode)
                    result.success(true)
                }
            }
        }
    }
    private fun updateStatusBarTransparency(
            showStatusBar: Boolean?,
            showStatusBarIcons: Boolean,
            iconsDark: Boolean
    ) {
        window.decorView.systemUiVisibility = View.SYSTEM_UI_FLAG_LAYOUT_STABLE
        if (!showStatusBar!!) {
            if (showStatusBarIcons) {
                window.decorView.systemUiVisibility = window.decorView.systemUiVisibility or View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN
            } else {
                window.decorView.systemUiVisibility = View.SYSTEM_UI_FLAG_FULLSCREEN
            }
        }
        if (iconsDark) {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
                window.decorView.systemUiVisibility = window.decorView.systemUiVisibility or View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR
            }
        }
    }
    private fun handleCancel(alarmId: Int) {
        BackgroundAlarmService.startWithAction(this, null, null, alarmId, Utils.ACTION_ALARM_CANCEL)
    }

    private fun handleContinue(alarmId: Int) {
        BackgroundAlarmService.startWithAction(this, null, null, alarmId, Utils.ACTION_ALARM_CONTINUE)
    }

    private fun handleClose(alarmId: Int) {
    }

    private fun setupOverlay(@LayoutRes layoutToInflate: Int): View {
        var _type = 0
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            _type = WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY
        } else {
            _type = WindowManager.LayoutParams.TYPE_SYSTEM_OVERLAY
        }
        val params = WindowManager.LayoutParams(
                WindowManager.LayoutParams.MATCH_PARENT,
                WindowManager.LayoutParams.MATCH_PARENT,
                _type,
                WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS ,
                PixelFormat.TRANSLUCENT)
        params.gravity = Gravity.CENTER or Gravity.TOP
        params.title = "Behend Despertador"
        val wm = getSystemService(Context.WINDOW_SERVICE) as WindowManager
        val inflater = getSystemService(Context.LAYOUT_INFLATER_SERVICE) as LayoutInflater
        val mView: View = inflater.inflate(if (layoutToInflate == 0) R.layout.view_alarm_show else layoutToInflate, null)
        flutterView = mView.findViewById(R.id.flutter_view)
        flutterView!!.attachToFlutterEngine(flutterEngine!!)
        wm.addView(mView, params)

        return mView;
    }

    // hire will be tested if the channel lifecycle is resumed
    override fun onResume() {
        super.onResume()
        flutterEngine!!.lifecycleChannel.appIsResumed()
    }

    // hire will be tested if the channel lifecycle is paused
    override fun onPause() {
//        super.onPause()
//        flutterEngine!!.lifecycleChannel.appIsInactive()
    }

    // hire will be tested if the channel lifecycle is stoped
    override fun onStop() {
//        super.onStop()
//        flutterEngine!!.lifecycleChannel.appIsPaused()
    }
    

    // hire will be tested if the channel lifecycle is destroied
    override fun onDestroy() {
        flutterView!!.detachFromFlutterEngine()
        rootView?.let {
            (getSystemService(WINDOW_SERVICE) as (WindowManager)).removeView(it)
        }
        super.onDestroy()
    }
}