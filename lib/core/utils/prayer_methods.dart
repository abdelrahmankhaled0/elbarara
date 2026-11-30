// أسماء طرق الحساب بالعربي (الـ API بترجعها بالإنجليزي)
// وبنعرض في الشيت الطرق اللي موجودة هنا بس
class PrayerMethods {
  static const Map<String, String> arabicNames = {
    "Egyptian": "الهيئة المصرية العامة للمساحة",
    "MuslimWorldLeague": "رابطة العالم الإسلامي",
    "UmmAlQura": "جامعة أم القرى، مكة المكرمة",
    "Karachi": "جامعة العلوم الإسلامية، كراتشي",
    "NorthAmerica": "الجمعية الإسلامية لأمريكا الشمالية",
    "Dubai": "دبي",
    "Kuwait": "الكويت",
    "Qatar": "قطر",
    "Gulf": "منطقة الخليج",
    "Turkey": "رئاسة الشؤون الدينية التركية",
    "MoonsightingCommittee": "لجنة رؤية الهلال",
    "Singapore": "سنغافورة",
    "JAKIM": "ماليزيا (جاكيم)",
    "Tehran": "معهد الجيوفيزياء، طهران",
    "UOIF": "اتحاد المنظمات الإسلامية بفرنسا",
    "Algeria": "الجزائر",
    "Tunisia": "تونس",
    "Morocco": "المغرب",
    "Jordan": "الأردن",
    "Palestine": "فلسطين",
    "Jafari": "المذهب الجعفري",
  };

  static String nameOf(String key) => arabicNames[key] ?? key;
}
