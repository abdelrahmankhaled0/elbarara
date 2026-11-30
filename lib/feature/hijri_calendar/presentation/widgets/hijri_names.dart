// أسماء الشهور الهجرية والمناسبات بالعربي (الـ API بترجع المناسبات بالإنجليزي)
const List<String> hijriMonthNames = [
  "محرم",
  "صفر",
  "ربيع الأول",
  "ربيع الآخر",
  "جمادى الأولى",
  "جمادى الآخرة",
  "رجب",
  "شعبان",
  "رمضان",
  "شوال",
  "ذو القعدة",
  "ذو الحجة",
];

String hijriMonthName(int month) =>
    month >= 1 && month <= 12 ? hijriMonthNames[month - 1] : "";

String islamicEventName(String? name) => switch (name) {
  "Islamic New Year" => "رأس السنة الهجرية",
  "Day of Ashura" => "يوم عاشوراء",
  "Mawlid an-Nabi" => "المولد النبوي",
  "Isra and Mi'raj" => "ليلة الإسراء والمعراج",
  "Mid-Sha'ban" => "ليلة النصف من شعبان",
  "Start of Ramadan" => "أول أيام شهر رمضان",
  "Laylat al-Qadr window begins" => "بداية العشر الأواخر (ليلة القدر)",
  "Eid al-Fitr" => "عيد الفطر",
  "Hajj begins" => "بداية الحج",
  "Day of Arafah" => "يوم عرفة",
  "Eid al-Adha" => "عيد الأضحى",
  _ => name ?? "",
};
