import 'package:elbarara/core/utils/app_constants.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:intl/intl.dart';

// 12500.5 => "١٢,٥٠٠.٥ ج.م"
String formatMoney(double? value) {
  final formatted = NumberFormat('#,##0.##', 'en').format(value ?? 0);
  return "${toArabicDigits(formatted)} ${AppConstants.currencySymbol}";
}
