package com.crinoid.behend

import android.app.KeyguardManager
import android.content.Context
import android.content.Intent
import android.os.Build
import android.os.Build.VERSION
import android.os.Bundle
import android.util.Log
import android.view.LayoutInflater
import android.view.View
import android.view.WindowManager
import androidx.appcompat.app.AppCompatActivity
import com.google.android.gms.ads.AdRequest
import com.google.android.gms.ads.AdView
import com.google.android.gms.ads.MobileAds
import com.google.android.gms.ads.initialization.InitializationStatus
import com.google.android.gms.ads.initialization.OnInitializationCompleteListener
import io.flutter.embedding.android.FlutterView
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.dart.DartExecutor
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugins.androidalarmmanager.AlarmEntity
import io.flutter.plugins.androidalarmmanager.BackgroundAlarmService
import io.flutter.plugins.androidalarmmanager.Utils
import io.flutter.view.FlutterMain

//Why we are not inheriting from flutter activity is because.. it makes our flutter view (attached to a floating window view)
// non-responsive when the activity is in pause state (after pressing the home button)
class AlarmShowActivity2 : AppCompatActivity() {
    var rootView: View? = null
    private var flutterView: FlutterView? = null

    private var methodChannel: MethodChannel? = null
    private val CHANNEL = "com.crinoid.behend.intentargs"
    private var flutterEngine: FlutterEngine? = null

    override fun onBackPressed() {
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        MobileAds.initialize(applicationContext) { p0 -> Log.d("asdf","${p0.adapterStatusMap}") }
//        window.statusBarColor = 0
        setupFlutterEngine(getArgsFromIntent(intent))
        if (!setupOverlay()) {
            updateStatusBarTransparency(false, true, false)
            setContentView(R.layout.view_alarm_show)
            flutterView = findViewById(R.id.flutter_view)
            flutterView?.attachToFlutterEngine(flutterEngine!!)
            hideNavigationBar()
        }
        setUpScreen()
        setUpBannerAds()
    }

    // to get and check returned intent
    private fun getArgsFromIntent(intent: Intent): Array<String>? {
        // Before adding more entries to this list, consider that arbitrary
        // Android applications can generate intents with extra data and that
        // there are many security-sensitive args in the binary.
        val args = ArrayList<String>()
        if (intent.getBooleanExtra("trace-startup", false)) {
            args.add("--trace-startup")
        }
        if (intent.getBooleanExtra("start-paused", false)) {
            args.add("--start-paused")
        }
        if (intent.getBooleanExtra("enable-dart-profiling", false)) {
            args.add("--enable-dart-profiling")
        }
        if (!args.isEmpty()) {
            return args.toTypedArray()
        }
        return null
    }

    private fun hideNavigationBar() {
        window.decorView.systemUiVisibility = window.decorView.systemUiVisibility or (View.SYSTEM_UI_FLAG_HIDE_NAVIGATION
                or View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION
                or View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY)
    }

    private fun setupFlutterEngine(args: Array<String>?) {
        // check if flutterEngine is null
        if (flutterEngine == null) {
//            Log.d("Asdf", "added args $args")
//            println(args)
//            args?.
            flutterEngine = FlutterEngine(this, args)
            flutterEngine!!.dartExecutor.executeDartEntrypoint(
                    // set which of dart methode will be used here
                    DartExecutor.DartEntrypoint(FlutterMain.findAppBundlePath(), "alarm")
                    // to set here the main methode you can use this function to do this
                    // inteade of DartEntrypoint(FlutterMain.findAppBundlePath(),"myMainDartMethod")
                    // write this mdethode DartEntrypoint.createDefault()
            )
//            flutterEngine!!.plugins.add(FirebaseAdMobPlugin())
//            flutterEngine!!.plugins.add(FirebaseCorePlugin())
        }
        methodChannel = MethodChannel(flutterEngine!!.dartExecutor.binaryMessenger, CHANNEL)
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
                call.method!!.contentEquals("alarmEnd") -> {
                    val requestCode = (call.arguments as ArrayList<Int>)[0]
                    handleAlarmEnd(requestCode)
                    result.success(true)
                }
                call.method!!.contentEquals("getIntentArgs") -> {
                    val currentAlarm = intent.getSerializableExtra("alarm") as AlarmEntity
                    val sharedData: HashMap<String, Int> = HashMap()
                    sharedData["alarmId"] = currentAlarm.id
                    result.success(sharedData)
                }
            }
        }
//        val currentAlarm = intent.getIntExtra("alarmId", -1)
//        val sharedData: HashMap<String, Int> = HashMap()
//        sharedData["alarmId"] = currentAlarm
//        methodChannel?.invokeMethod("onNewIntent", sharedData)
    }


    private fun updateStatusBarTransparency(
            showStatusBar: Boolean,
            showStatusBarIcons: Boolean,
            iconsDark: Boolean
    ) {
        window.decorView.systemUiVisibility = View.SYSTEM_UI_FLAG_LAYOUT_STABLE
        if (!showStatusBar) {
            if (showStatusBarIcons) {
                window.decorView.systemUiVisibility = window.decorView.systemUiVisibility or View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN
            } else {
                window.decorView.systemUiVisibility = View.SYSTEM_UI_FLAG_FULLSCREEN
            }
        }
        if (iconsDark) {
            if (VERSION.SDK_INT >= Build.VERSION_CODES.M) {
                window.decorView.systemUiVisibility = window.decorView.systemUiVisibility or View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR
            }
        }
    }

    private fun handleAlarmEnd(requestCode: Int) {
        mBannerAdMid?.visibility = View.VISIBLE
        mBannerAd?.visibility = View.VISIBLE
    }

    private fun handleCancel(alarmId: Int) {
        BackgroundAlarmService.startWithAction(this, null, null, alarmId, Utils.ACTION_ALARM_CANCEL)
    }

    private fun handleContinue(alarmId: Int) {
        BackgroundAlarmService.startWithAction(this, null, null, alarmId, Utils.ACTION_ALARM_CONTINUE)
        mBannerAd?.visibility = View.GONE
    }

    private fun handleClose(alarmId: Int) {
//        removeView()
        isStopping = true
        finish()
    }

    private fun setupOverlay(): Boolean {
        try {
            if (MainActivity.isOverlayPermissionEnabled(this)) {
//                var flags = setUpScreen()
                val params = WindowManager.LayoutParams(2038, 128 or 262176 or (if (VERSION.SDK_INT >= Build.VERSION_CODES.O_MR1) 16844137 else 524288) or (if (VERSION.SDK_INT >= Build.VERSION_CODES.O_MR1) 16844138 else 2097152) or 1 or 4194304, -3)
                params.systemUiVisibility = 1280
                val wm = getSystemService(Context.WINDOW_SERVICE) as WindowManager
                val inflater = getSystemService(Context.LAYOUT_INFLATER_SERVICE) as LayoutInflater
                val mView: View = inflater.inflate(R.layout.flutter_view_layout, null)
                wm.addView(mView, params)
                rootView = mView
                flutterView = mView.findViewById(R.id.flutter_view)
                flutterView!!.attachToFlutterEngine(flutterEngine!!)
            } else {
                return false
            }

        } catch (e: Exception) {
            e.printStackTrace()
            return false
        }
        return true;
    }

    private fun setUpScreen(): Int {
        var flags = 0;
        if (VERSION.SDK_INT >= Build.VERSION_CODES.O_MR1) {
            setShowWhenLocked(true)
            setTurnScreenOn(true)
        } else {
            flags = (WindowManager.LayoutParams.FLAG_SHOW_WHEN_LOCKED
                    or WindowManager.LayoutParams.FLAG_TURN_SCREEN_ON)
        }

        if (VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val kg = getSystemService(Context.KEYGUARD_SERVICE) as KeyguardManager
            if (kg.isKeyguardLocked) {
                kg.requestDismissKeyguard(this, null)
            }
        } else {
            flags = flags or WindowManager.LayoutParams.FLAG_DISMISS_KEYGUARD
        }
        window.addFlags(flags)
        return flags
    }

    // hire will be tested if the channel lifecycle is resumed
    override fun onResume() {
        super.onResume()
        flutterEngine?.lifecycleChannel?.appIsResumed()
    }

    // hire will be tested if the channel lifecycle is paused
    override fun onPause() {
        super.onPause()
        if (isStopping)
            flutterEngine?.lifecycleChannel?.appIsInactive()
    }

    // hire will be tested if the channel lifecycle is stoped
    override fun onStop() {
        super.onStop()
        if (isStopping)
            flutterEngine?.lifecycleChannel?.appIsPaused()
    }

    var isStopping = false;

    // hire will be tested if the channel lifecycle is destroied
    override fun onDestroy() {
//        flutterEngine?.lifecycleChannel?.appIsInactive()
//        flutterEngine?.lifecycleChannel?.appIsPaused()
        removeView()
        flutterEngine?.lifecycleChannel?.appIsDetached()
        super.onDestroy()
    }

    private fun removeView() {
        rootView?.let {
            (getSystemService(WINDOW_SERVICE) as (WindowManager)).removeView(it)
        }
        rootView = null
        flutterView?.let {
            flutterEngine?.lifecycleChannel?.appIsPaused()
            it.detachFromFlutterEngine()
        }
        flutterView = null
    }

    var mBannerAd: AdView? = null
    var mBannerAdMid: AdView? = null
    private fun setUpBannerAds() {
        mBannerAd = if (rootView != null) rootView?.findViewById(R.id.adView) else findViewById(R.id.adView)
        mBannerAdMid = if (rootView != null) rootView?.findViewById(R.id.adViewMid) else findViewById(R.id.adViewMid)
        if (mBannerAd != null) {
            mBannerAd?.visibility = View.VISIBLE
            val adRequest = AdRequest.Builder().build()
//            mBannerAd?.adListener = object : AdListener() {
//                override fun onAdFailedToLoad(p0: Int) {
//                    super.onAdFailedToLoad(p0)
//                }
//            }
            mBannerAd?.loadAd(adRequest)
        }
        if (mBannerAdMid != null) {
            val adRequest = AdRequest.Builder().build()
//            mBannerAdMid?.adListener = object : AdListener() {
//                override fun onAdFailedToLoad(p0: Int) {
//                    super.onAdFailedToLoad(p0)
//                }
//            }
            mBannerAdMid?.loadAd(adRequest)
        }
    }
}