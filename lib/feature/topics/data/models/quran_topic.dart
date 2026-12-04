// موضوع من مواضيع القرآن (الصبر، الرزق، ...) ومعاه آيات مختارة
// من assets/data/quran_topics.json
class TopicAyah {
  final int surah;
  final int ayah;
  final String surahName;
  final String text;

  const TopicAyah({
    required this.surah,
    required this.ayah,
    required this.surahName,
    required this.text,
  });

  factory TopicAyah.fromJson(Map<String, dynamic> json) => TopicAyah(
    surah: json["surah"] as int,
    ayah: json["ayah"] as int,
    surahName: json["surahName"] as String? ?? "",
    text: json["text"] as String? ?? "",
  );
}

class QuranTopic {
  final String id;
  final String title;
  final String icon;
  final List<String> keywords;
  final List<TopicAyah> ayat;

  const QuranTopic({
    required this.id,
    required this.title,
    required this.icon,
    required this.keywords,
    required this.ayat,
  });

  factory QuranTopic.fromJson(Map<String, dynamic> json) => QuranTopic(
    id: json["id"] as String,
    title: json["title"] as String,
    icon: json["icon"] as String? ?? "",
    keywords: (json["keywords"] as List? ?? []).cast<String>(),
    ayat: [
      for (final item in json["ayat"] as List? ?? [])
        TopicAyah.fromJson(Map<String, dynamic>.from(item as Map)),
    ],
  );
}

// سؤال بيساعد على تدبر أي آية
class TadabburQuestion {
  final String id;
  final String question;
  final String hint;

  const TadabburQuestion({
    required this.id,
    required this.question,
    required this.hint,
  });

  factory TadabburQuestion.fromJson(Map<String, dynamic> json) =>
      TadabburQuestion(
        id: json["id"] as String,
        question: json["question"] as String,
        hint: json["hint"] as String? ?? "",
      );
}
