import 'package:elbarara/core/utils/app_colors.dart';
import 'package:material_ui/material_ui.dart';

// ألوان الأبلكيشن حسب الوضع (فاتح / داكن)
// بنحطها في الـ Theme كـ ThemeExtension، فأي widget بيقرأها بـ context.colors
// ولما الوضع يتغير، كل الشاشات بتتبني تاني بالألوان الجديدة لوحدها
@immutable
class AppColorsExtension extends ThemeExtension<AppColorsExtension> {
  final Color bg;
  final Color card;
  final Color primary;
  final Color gold;
  final Color text;
  // النص الخافت
  final Color muted;
  final Color border;
  // خلفية خفيفة ملوّنة (للأيقونات والتابات)
  final Color tint;
  // النص اللي فوق الكروت الخضرا
  final Color onCard;
  // ورق المصحف
  final Color paper;

  const AppColorsExtension({
    required this.bg,
    required this.card,
    required this.primary,
    required this.gold,
    required this.text,
    required this.muted,
    required this.border,
    required this.tint,
    required this.onCard,
    required this.paper,
  });

  static const light = AppColorsExtension(
    bg: AppColors.bgColorLight,
    card: AppColors.cardColorLight,
    primary: AppColors.primaryColorLight,
    gold: AppColors.goldColorLight,
    text: AppColors.textColorLight,
    muted: AppColors.lightColorLight,
    border: AppColors.borderColorLight,
    tint: AppColors.shadowColorLight,
    onCard: AppColors.textOnCard,
    paper: Color(0XFFFFFCF3),
  );

  static const dark = AppColorsExtension(
    bg: AppColors.bgColorDark,
    card: AppColors.cardColorDark,
    primary: AppColors.primaryColorDark,
    gold: AppColors.goldColorDark,
    text: AppColors.textColorDark,
    muted: AppColors.lightColorDark,
    border: AppColors.borderColorDark,
    tint: AppColors.shadowColorDark,
    onCard: AppColors.textOnCard,
    paper: AppColors.cardColorDark,
  );

  @override
  AppColorsExtension copyWith({
    Color? bg,
    Color? card,
    Color? primary,
    Color? gold,
    Color? text,
    Color? muted,
    Color? border,
    Color? tint,
    Color? onCard,
    Color? paper,
  }) {
    return AppColorsExtension(
      bg: bg ?? this.bg,
      card: card ?? this.card,
      primary: primary ?? this.primary,
      gold: gold ?? this.gold,
      text: text ?? this.text,
      muted: muted ?? this.muted,
      border: border ?? this.border,
      tint: tint ?? this.tint,
      onCard: onCard ?? this.onCard,
      paper: paper ?? this.paper,
    );
  }

  // بيستخدمها Flutter عشان يعمل انتقال ناعم بين الوضعين
  @override
  AppColorsExtension lerp(AppColorsExtension? other, double t) {
    if (other == null) return this;
    return AppColorsExtension(
      bg: Color.lerp(bg, other.bg, t)!,
      card: Color.lerp(card, other.card, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      gold: Color.lerp(gold, other.gold, t)!,
      text: Color.lerp(text, other.text, t)!,
      muted: Color.lerp(muted, other.muted, t)!,
      border: Color.lerp(border, other.border, t)!,
      tint: Color.lerp(tint, other.tint, t)!,
      onCard: Color.lerp(onCard, other.onCard, t)!,
      paper: Color.lerp(paper, other.paper, t)!,
    );
  }
}

extension AppColorsContext on BuildContext {
  AppColorsExtension get colors =>
      Theme.of(this).extension<AppColorsExtension>()!;
}
