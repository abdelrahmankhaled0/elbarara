package com.elbarara.app

import com.ryanheise.audioservice.AudioServiceActivity

// AudioServiceActivity بدل FlutterActivity عشان التلاوة تشتغل في الخلفية
// (just_audio_background) — هي نفسها FlutterActivity بس معاها ربط خدمة الصوت
class MainActivity : AudioServiceActivity()
