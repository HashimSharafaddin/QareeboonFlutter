import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hajj_tracking_app/config/strings.dart';
import 'package:hajj_tracking_app/utils/shared_prefrences_helper.dart';

/// Shows a dialog to choose between Arabic and English. On selection, saves
/// the locale and updates the app language.
Future<void> showLanguagePickerDialog(BuildContext context) async {
  await showDialog<void>(
    context: context,
    builder: (BuildContext ctx) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(tr(Strings.change_language)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _LanguageOption(
              label: tr(Strings.languageArabic),
              locale: const Locale('ar'),
              isSelected: ctx.locale.languageCode == 'ar',
            ),
            const SizedBox(height: 12),
            _LanguageOption(
              label: tr(Strings.languageEnglish),
              locale: const Locale('en'),
              isSelected: ctx.locale.languageCode == 'en',
            ),
          ],
        ),
      );
    },
  );
}

class _LanguageOption extends StatelessWidget {
  final String label;
  final Locale locale;
  final bool isSelected;

  const _LanguageOption({
    required this.label,
    required this.locale,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(label),
      trailing: isSelected ? const Icon(Icons.check, color: Colors.green) : null,
      onTap: () async {
        await saveLocale(
          locale.languageCode,
          locale.countryCode?.isNotEmpty == true ? locale.countryCode : null,
        );
        if (context.mounted) {
          await context.setLocale(locale);
          Get.updateLocale(locale);
          if (context.mounted) Navigator.of(context).pop();
        }
      },
    );
  }
}
