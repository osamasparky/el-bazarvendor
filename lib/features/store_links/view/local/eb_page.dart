import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:zeina_seller/main.export.dart';
import 'package:zeina_seller/theme/eb_tokens.dart';

import 'store_links_kit.dart';

/// A page in the new design (white, Cairo), without changing the app's theme.
class EbPage extends StatelessWidget {
  const EbPage({super.key, required this.title, required this.child, this.bottom = const []});

  final String title;
  final Widget child;
  final List<Widget> bottom;

  @override
  Widget build(BuildContext context) => Theme(
        data: ebTheme(context),
        child: Scaffold(
          backgroundColor: EbColors.ground,
          appBar: AppBar(
            backgroundColor: EbColors.ground,
            foregroundColor: EbColors.ink,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            scrolledUnderElevation: 0,
            centerTitle: true,
            iconTheme: const IconThemeData(color: EbColors.ink),
            title: Text(title, style: ebText(19, 30, FontWeight.w700)),
          ),
          body: child,
          bottomNavigationBar: bottom.isEmpty
              ? null
              : DecoratedBox(
                  decoration: const BoxDecoration(
                    color: EbColors.ground,
                    border: Border(top: BorderSide(color: EbColors.line)),
                  ),
                  child: SafeArea(
                    minimum: const EdgeInsets.only(bottom: 12),
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(16, 14, 16, MediaQuery.viewInsetsOf(context).bottom),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        spacing: 10,
                        children: bottom,
                      ),
                    ),
                  ),
                ),
        ),
      );
}

ThemeData ebTheme(BuildContext context) {
  final scheme = ColorScheme.fromSeed(seedColor: EbColors.cyan).copyWith(
    primary: EbColors.cyan,
    onPrimary: EbColors.ink,
    surface: EbColors.ground,
    onSurface: EbColors.ink,
    error: EbColors.danger,
  );
  return ThemeData(
    colorScheme: scheme,
    fontFamily: GoogleFonts.cairo().fontFamily,
    textSelectionTheme: const TextSelectionThemeData(cursorColor: EbColors.ink),
  );
}

/// A label over its field, 52 high with radius 16.
class EbField extends StatelessWidget {
  const EbField({
    super.key,
    required this.label,
    required this.controller,
    this.hint,
    this.note,
    this.error,
    this.isLtr = false,
    this.keyboard,
    this.maxLength,
    this.onChanged,
  });

  final String label;
  final TextEditingController controller;
  final String? hint;
  final String? note;
  final String? error;
  final bool isLtr;
  final TextInputType? keyboard;
  final int? maxLength;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    OutlineInputBorder border(Color color, [double width = 1]) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(EbRadius.md),
          borderSide: BorderSide(color: color, width: width),
        );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 6,
      children: [
        Text(label, style: ebText(15, 24, FontWeight.w700)),
        Semantics(
          label: label,
          child: TextField(
            controller: controller,
            onChanged: onChanged,
            keyboardType: keyboard,
            autocorrect: !isLtr,
            enableSuggestions: !isLtr,
            textDirection: isLtr ? TextDirection.ltr : null,
            maxLength: maxLength,
            style: ebText(16, 26),
            decoration: InputDecoration(
              counterText: '',
              hintText: hint,
              hintTextDirection: isLtr ? TextDirection.ltr : null,
              hintStyle: ebText(16, 26, FontWeight.w400, EbColors.inkSoft),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
              enabledBorder: border(error == null ? EbColors.controlLine : EbColors.danger),
              focusedBorder: border(EbColors.cyan, 2),
            ),
          ),
        ),
        if (error != null)
          Text(error!, style: ebText(13, 20, FontWeight.w600, EbColors.danger))
        else if (note != null)
          Text(note!, style: ebText(13, 20, FontWeight.w400, EbColors.inkSoft)),
      ],
    );
  }
}

Future<void> openOutside(String url) => launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);

/// Asks before deleting a number or a link.
Future<bool> confirmDelete(BuildContext context, String name) async {
  final tr = TR.of(context);
  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => Theme(
      data: ebTheme(ctx),
      child: AlertDialog(
        backgroundColor: EbColors.ground,
        title: Text(tr.links_delete_ask(name), style: ebText(17, 28, FontWeight.w700)),
        content: Text(tr.links_delete_note, style: ebText(15, 24)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(tr.cancel, style: ebText(15, 24, FontWeight.w600)),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(tr.delete, style: ebText(15, 24, FontWeight.w700, EbColors.danger)),
          ),
        ],
      ),
    ),
  );
  return ok == true;
}
