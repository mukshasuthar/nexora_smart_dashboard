import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/app/controllers/app_settings_controller.dart';
import 'package:nexora_smart_dashboard/core/constants/app_spacing.dart';
import 'package:nexora_smart_dashboard/core/extensions/context_extensions.dart';
import 'package:nexora_smart_dashboard/core/widgets/widgets.dart';
import 'package:nexora_smart_dashboard/l10n/app_localizations.dart';

class LanguageScreen extends StatefulWidget {
  final AppSettingsController settingsController;

  const LanguageScreen({super.key, required this.settingsController});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  late String _selectedCode;

  @override
  void initState() {
    super.initState();
    _selectedCode = widget.settingsController.locale.languageCode;
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    const languages = [
      _LanguageOption('English', 'English (US)', 'en'),
      _LanguageOption('हिन्दी', 'Hindi', 'hi'),
      _LanguageOption('Español', 'Spanish', 'es'),
    ];

    return Scaffold(
      appBar: CustomAppBar.simple(title: t.languageSection),
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.pagePadding,
          child: Column(
            children: [
              Expanded(
                child: ListView.separated(
                  itemCount: languages.length,
                  separatorBuilder: (_, _) => AppSpacing.h12,
                  itemBuilder: (context, index) {
                    final lang = languages[index];
                    return AppSelectTile(
                      title: lang.title,
                      subtitle: lang.subtitle,
                      leadingIcon: Icons.translate_rounded,
                      isSelected: _selectedCode == lang.code,
                      onTap: () => setState(() => _selectedCode = lang.code),
                    );
                  },
                ),
              ),
              AppSpacing.h16,
              AppButton(
                text: t.saveChanges,
                width: double.infinity,
                onPressed: () {
                  widget.settingsController.setLocale(Locale(_selectedCode));
                  Navigator.pop(context);
                  context.showSnack(t.changesSaved);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LanguageOption {
  final String title;
  final String subtitle;
  final String code;

  const _LanguageOption(this.title, this.subtitle, this.code);
}
