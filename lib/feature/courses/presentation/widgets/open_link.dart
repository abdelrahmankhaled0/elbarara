import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

// الدروس بتتفتح برة الأبلكيشن (يوتيوب أو المتصفح)
Future<bool> openLink(BuildContext context, String url) async {
  final uri = Uri.tryParse(url);
  var opened = false;
  if (uri != null) {
    try {
      opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {}
  }
  if (!opened && context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "مقدرناش نفتح اللينك",
          style: TextStyle(fontFamily: AppFonts.cairoFont),
        ),
      ),
    );
  }
  return opened;
}
