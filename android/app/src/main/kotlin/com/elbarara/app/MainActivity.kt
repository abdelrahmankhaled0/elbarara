package com.elbarara.app

import android.hardware.GeomagneticField
import com.ryanheise.audioservice.AudioServiceActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

// AudioServiceActivity بدل FlutterActivity عشان التلاوة تشتغل في الخلفية
// (audio_service) — هي نفسها FlutterActivity بس معاها ربط خدمة الصوت
class MainActivity : AudioServiceActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        // - getDeclination: الانحراف المغناطيسي لمكان المستخدم (عشان القبلة)
        // - hasRawResource: هل ملف صوت الأذان موجود
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "elbarara/compass")
            .setMethodCallHandler { call, result ->
                if (call.method == "getDeclination") {
                    val latitude = call.argument<Double>("latitude") ?: 0.0
                    val longitude = call.argument<Double>("longitude") ?: 0.0
                    val field = GeomagneticField(
                        latitude.toFloat(),
                        longitude.toFloat(),
                        0f,
                        System.currentTimeMillis()
                    )
                    result.success(field.declination.toDouble())
                } else if (call.method == "hasRawResource") {
                    // هل ملف الصوت (زي adhan.mp3) موجود في res/raw؟
                    val name = call.argument<String>("name") ?: ""
                    val id = resources.getIdentifier(name, "raw", packageName)
                    result.success(id != 0)
                } else {
                    result.notImplemented()
                }
            }
    }
}
