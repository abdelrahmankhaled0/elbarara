import 'package:json_annotation/json_annotation.dart';

import 'word.dart';

part 'ayah_words_data.g.dart';

@JsonSerializable()
class AyahWordsData {
  int? surah;
  int? ayah;
  @JsonKey(name: 'verse_key')
  String? verseKey;
  @JsonKey(name: 'word_count')
  int? wordCount;
  List<Word>? words;

  AyahWordsData({
    this.surah,
    this.ayah,
    this.verseKey,
    this.wordCount,
    this.words,
  });

  factory AyahWordsData.fromJson(Map<String, dynamic> json) {
    return _$AyahWordsDataFromJson(json);
  }

  Map<String, dynamic> toJson() => _$AyahWordsDataToJson(this);
}
