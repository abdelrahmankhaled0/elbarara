// الـ API بترجع اسم الكتاب بالإنجليزي، فبنترجمه هنا بالـ key بتاعه
String hadithCollectionName(String? collection) {
  switch (collection) {
    case "bukhari":
      return "صحيح البخاري";
    case "muslim":
      return "صحيح مسلم";
    case "abudawud":
      return "سنن أبي داود";
    case "tirmidhi":
      return "جامع الترمذي";
    case "ibnmajah":
      return "سنن ابن ماجه";
    case "nasai":
      return "سنن النسائي";
    case "malik":
      return "موطأ مالك";
    case "nawawi":
      return "الأربعون النووية";
    case "qudsi":
      return "الأحاديث القدسية";
    case "dehlawi":
      return "أربعون الدهلوي";
    default:
      return "";
  }
}
