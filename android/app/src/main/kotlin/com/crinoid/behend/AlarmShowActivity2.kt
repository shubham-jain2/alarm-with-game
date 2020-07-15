package com.crinoid.behend

import android.content.Context
import android.content.Intent
import android.graphics.PixelFormat
import android.os.Build
import android.os.Bundle
import android.view.Gravity
import android.view.LayoutInflater
import android.view.View
import android.view.WindowManager
import android.widget.Button
import android.widget.Toast
import androidx.annotation.LayoutRes
import androidx.appcompat.app.AppCompatActivity
import io.flutter.embedding.android.FlutterView
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.dart.DartExecutor
import io.flutter.view.FlutterMain


class AlarmShowActivity2 : AppCompatActivity() {
    var rootView: View? = null

    companion object {
        private var flutterEngine: FlutterEngine? = null
    }

    private var flutterView: FlutterView? = null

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

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val args = getArgsFromIntent(intent)
        // check if flutterEngine is null
        if (flutterEngine == null) {
            println(args)
            flutterEngine = FlutterEngine(this, args)
            flutterEngine!!.dartExecutor.executeDartEntrypoint(
                    // set which of dart methode will be used here
                    DartExecutor.DartEntrypoint(FlutterMain.findAppBundlePath(), "alarm")
                    // to set here the main methode you can use this function to do this
                    // inteade of DartEntrypoint(FlutterMain.findAppBundlePath(),"myMainDartMethod")
                    // write this mdethode DartEntrypoint.createDefault()
            )
        }

//        setContentView(R.layout.flutter_view_layout) // <- the layout that i use to show the flutterActivity inside it
        rootView = setupOverlay(R.layout.flutter_view_layout)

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
                0,  //              WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE
                //                      | WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE,
                PixelFormat.TRANSLUCENT)
        params.gravity = Gravity.CENTER or Gravity.TOP
        params.title = "Load Average"
        val wm = getSystemService(Context.WINDOW_SERVICE) as WindowManager
        val inflater = getSystemService(Context.LAYOUT_INFLATER_SERVICE) as LayoutInflater
        val mView: View = inflater.inflate(if (layoutToInflate == 0) R.layout.view_alarm_show else layoutToInflate, null)
//        mView.findViewById<Button>(R.id.btn_cancel).setOnClickListener { Toast.makeText(this, "cancel clicked", Toast.LENGTH_SHORT).show() }
//        mView.findViewById<Button>(R.id.btn_continue).setOnClickListener { Toast.makeText(this, "continue clicked", Toast.LENGTH_SHORT).show() }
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
        super.onPause()
//        flutterEngine!!.lifecycleChannel.appIsInactive()
    }

    // hire will be tested if the channel lifecycle is stoped
    override fun onStop() {
        super.onStop()
        flutterEngine!!.lifecycleChannel.appIsPaused()
    }

    // hire will be tested if the channel lifecycle is destroied
    override fun onDestroy() {
        flutterView!!.detachFromFlutterEngine()
        rootView?.let {
            ( getSystemService (WINDOW_SERVICE) as (WindowManager)).removeView(it)
        }
        super.onDestroy()
    }
}