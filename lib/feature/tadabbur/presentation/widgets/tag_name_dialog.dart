import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:material_ui/material_ui.dart';

// ديالوج إدخال اسم تاج (جديد أو تعديل)
// بيرجع الاسم أو null لو اتلغى (حتى لو بزرار الرجوع)
Future<String?> showTagNameDialog(
  BuildContext context, {
  required String title,
  String initialValue = "",
}) {
  return showDialog<String>(
    context: context,
    builder: (context) =>
        _TagNameDialog(title: title, initialValue: initialValue),
  );
}

// StatefulWidget عشان الـ controller يتقفل بعد ما الديالوج يقفل خالص
class _TagNameDialog extends StatefulWidget {
  const _TagNameDialog({required this.title, required this.initialValue});
  final String title;
  final String initialValue;

  @override
  State<_TagNameDialog> createState() => _TagNameDialogState();
}

class _TagNameDialogState extends State<_TagNameDialog> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.initialValue,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() => Navigator.pop(context, _controller.text.trim());

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(fontFamily: AppFonts.cairoFont);
    return AlertDialog(
      title: Text(
        widget.title,
        style: style.copyWith(fontWeight: FontWeight.w800),
      ),
      content: TextField(
        controller: _controller,
        autofocus: true,
        maxLength: 25,
        style: style,
        textInputAction: TextInputAction.done,
        onSubmitted: (_) => _submit(),
        decoration: InputDecoration(hintText: "مثلًا: الرضا", hintStyle: style),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text("إلغاء", style: style),
        ),
        TextButton(
          onPressed: _submit,
          child: Text(
            "حفظ",
            style: style.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}
