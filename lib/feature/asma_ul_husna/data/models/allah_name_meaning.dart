// معنى الاسم بالعربي + أثره في حياة المسلم (من assets/data/asma_ul_husna_ar.json)
class AllahNameMeaning {
  final int number;
  final String name;
  final String meaning;
  final String effect;

  const AllahNameMeaning({
    required this.number,
    required this.name,
    required this.meaning,
    required this.effect,
  });

  factory AllahNameMeaning.fromJson(Map<String, dynamic> json) =>
      AllahNameMeaning(
        number: json["number"] as int,
        name: json["name"] as String,
        meaning: json["meaning"] as String,
        effect: json["effect"] as String,
      );
}
