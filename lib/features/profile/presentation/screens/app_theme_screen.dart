import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/app/controllers/app_settings_controller.dart';
import 'package:nexora_smart_dashboard/core/constants/app_spacing.dart';
import 'package:nexora_smart_dashboard/core/extensions/context_extensions.dart';
import 'package:nexora_smart_dashboard/core/widgets/widgets.dart';
import 'package:nexora_smart_dashboard/l10n/app_localizations.dart';

class AppThemeScreen extends StatefulWidget {
  final AppSettingsController settingsController;

  const AppThemeScreen({
    super.key,
    required this.settingsController,
  });

  @override
  State<AppThemeScreen> createState() => _AppThemeScreenState();
}

class _AppThemeScreenState extends State<AppThemeScreen> {
  late ThemeMode _selectedMode;

  @override
  void initState() {
    super.initState();
    _selectedMode = widget.settingsController.themeMode;
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    final options = [
      _ThemeOption(t.themeLight, ThemeMode.light, Icons.light_mode_rounded),
      _ThemeOption(t.themeDark, ThemeMode.dark, Icons.dark_mode_rounded),
      _ThemeOption(
        t.themeSystem,
        ThemeMode.system,
        Icons.brightness_auto_rounded,
      ),
    ];

    return Scaffold(
      appBar: CustomAppBar.simple(title: t.appearanceTheme),
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.pagePadding,
          child: Column(
            children: [
              Expanded(
                child: ListView.separated(
                  itemCount: options.length,
                  separatorBuilder: (_, _) => AppSpacing.h12,
                  itemBuilder: (context, index) {
                    final option = options[index];
                    return AppSelectTile(
                      title: option.label,
                      leadingIcon: option.icon,
                      isSelected: _selectedMode == option.mode,
                      onTap: () => setState(() => _selectedMode = option.mode),
                    );
                  },
                ),
              ),
              AppSpacing.h16,
              AppButton(
                text: t.saveChanges,
                width: double.infinity,
                onPressed: () {
                  widget.settingsController.setThemeMode(_selectedMode);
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

class _ThemeOption {
  final String label;
  final ThemeMode mode;
  final IconData icon;

  const _ThemeOption(this.label, this.mode, this.icon);
}
