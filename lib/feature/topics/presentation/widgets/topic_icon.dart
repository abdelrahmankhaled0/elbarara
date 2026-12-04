import 'package:material_ui/material_ui.dart';

// اسم الأيقونة في ملف المواضيع → IconData
IconData topicIcon(String name) => switch (name) {
  "hourglass" => Icons.hourglass_top_rounded,
  "hourglass_bottom" => Icons.hourglass_bottom_rounded,
  "handshake" => Icons.handshake_outlined,
  "grain" => Icons.grass_rounded,
  "spa" => Icons.spa_outlined,
  "cloud" => Icons.cloud_outlined,
  "refresh" => Icons.replay_rounded,
  "favorite" => Icons.favorite_outline_rounded,
  "pan" => Icons.pan_tool_outlined,
  "gift" => Icons.card_giftcard_rounded,
  "family" => Icons.family_restroom_rounded,
  "mosque" => Icons.mosque_outlined,
  "tasbih" => Icons.auto_awesome_outlined,
  "people" => Icons.people_outline_rounded,
  "balance" => Icons.balance_rounded,
  "gavel" => Icons.gavel_rounded,
  "park" => Icons.park_outlined,
  _ => Icons.menu_book_outlined,
};
