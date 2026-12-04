// آية معلّمة للتدبر: معاها تاجز وملاحظة المستخدم
// بتتحفظ JSON على الموبايل (مش محتاجة نت ولا سيرفر)
class AyahMark {
  final int surah;
  final int ayah;
  final String surahName;
  final String text;
  final List<String> tags;
  final String note;
  final DateTime createdAt;

  const AyahMark({
    required this.surah,
    required this.ayah,
    required this.surahName,
    required this.text,
    required this.tags,
    required this.note,
    required this.createdAt,
  });

  String get key => "$surah:$ayah";

  AyahMark copyWith({
    String? surahName,
    String? text,
    List<String>? tags,
    String? note,
  }) {
    return AyahMark(
      surah: surah,
      ayah: ayah,
      surahName: surahName ?? this.surahName,
      text: text ?? this.text,
      tags: tags ?? this.tags,
      note: note ?? this.note,
      createdAt: createdAt,
    );
  }

  factory AyahMark.fromJson(Map<String, dynamic> json) {
    return AyahMark(
      surah: json["surah"] as int,
      ayah: json["ayah"] as int,
      surahName: json["surahName"] as String? ?? "",
      text: json["text"] as String? ?? "",
      tags: (json["tags"] as List? ?? []).cast<String>(),
      note: json["note"] as String? ?? "",
      createdAt:
          DateTime.tryParse(json["createdAt"] as String? ?? "") ??
          DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
    "surah": surah,
    "ayah": ayah,
    "surahName": surahName,
    "text": text,
    "tags": tags,
    "note": note,
    "createdAt": createdAt.toIso8601String(),
  };
}
