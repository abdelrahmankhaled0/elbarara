// مقال قصير بيجاوب على سؤال "ليه؟" (من assets/data/why_articles.json)
class WhyArticle {
  final String id;
  final String title;
  final String intro;
  final List<String> points;
  final List<({String text, String ref})> evidence;
  final String action;

  const WhyArticle({
    required this.id,
    required this.title,
    required this.intro,
    required this.points,
    required this.evidence,
    required this.action,
  });

  factory WhyArticle.fromJson(Map<String, dynamic> json) => WhyArticle(
    id: json["id"] as String,
    title: json["title"] as String,
    intro: json["intro"] as String? ?? "",
    points: (json["points"] as List? ?? []).cast<String>(),
    evidence: [
      for (final item in json["evidence"] as List? ?? [])
        (text: item["text"] as String, ref: item["ref"] as String),
    ],
    action: json["action"] as String? ?? "",
  );
}
