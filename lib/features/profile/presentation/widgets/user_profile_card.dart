import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/app/controllers/app_settings_controller.dart';
import 'package:nexora_smart_dashboard/app/theme/app_theme.dart';
import 'package:nexora_smart_dashboard/core/constants/app_constants.dart';
import 'package:nexora_smart_dashboard/core/constants/app_icons.dart';
import 'package:nexora_smart_dashboard/core/constants/app_spacing.dart';
import 'package:nexora_smart_dashboard/core/extensions/context_extensions.dart';
import 'package:nexora_smart_dashboard/core/widgets/widgets.dart';
import 'package:nexora_smart_dashboard/l10n/app_localizations.dart';

class UserProfileCard extends StatelessWidget {
  final AppSettingsController settingsController;

  const UserProfileCard({
    super.key,
    required this.settingsController,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return AppCard(
      child: Column(
        children: [
          Row(
            children: [
              AppAvatar(
                size: 60,
                borderColor: scheme.primary,
                showOnlineDot: true,
              ),
              AppSpacing.w16,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      settingsController.userFullName,
                      style: AppTextStyles.headlineSm,
                    ),
                    AppSpacing.h4,
                    AppText(
                      settingsController.userRole,
                      style: AppTextStyles.bodySm,
                    ),
                  ],
                ),
              ),
            ],
          ),
          AppSpacing.h16,
          const Divider(),
          AppSpacing.h12,
          _infoRow(
            svgIcon: AppIcons.mail,
            label: settingsController.userEmail,
            iconColor: scheme.primary,
          ),
          AppSpacing.h8,
          _infoRow(
            svgIcon: AppIcons.phone,
            label: settingsController.userPhone,
            iconColor: scheme.secondary,
          ),
        ],
      ),
    );
  }

  Widget _infoRow({
    required String svgIcon,
    required String label,
    required Color iconColor,
  }) {
    return Row(
      children: [
        AppIcon(svgPath: svgIcon, size: 16, color: iconColor),
        AppSpacing.w12,
        Expanded(
          child: AppText(
            label,
            style: AppTextStyles.bodyMd,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

void showEditProfileDialog(
  BuildContext context,
  AppSettingsController settingsController,
) {
  final t = AppLocalizations.of(context);
  final scheme = Theme.of(context).colorScheme;
  final nameController =
      TextEditingController(text: settingsController.userFullName);
  final roleController =
      TextEditingController(text: settingsController.userRole);
  final emailController =
      TextEditingController(text: settingsController.userEmail);
  final phoneController =
      TextEditingController(text: settingsController.userPhone);

  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: scheme.surfaceContainer,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppConstants.radiusXl),
      ),
    ),
    builder: (sheetContext) {
      return GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: sheetContext.hideKeyboard,
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.xl,
            AppSpacing.xl,
            AppSpacing.xl,
            MediaQuery.of(sheetContext).viewInsets.bottom + AppSpacing.xl,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(t.userDetails, style: AppTextStyles.headlineSm),
              AppSpacing.h16,
              _EditInput(controller: nameController, label: t.fieldName),
              AppSpacing.h12,
              _EditInput(controller: roleController, label: t.fieldRoleCity),
              AppSpacing.h12,
              _EditInput(controller: emailController, label: t.fieldEmail),
              AppSpacing.h12,
              _EditInput(controller: phoneController, label: t.fieldPhone),
              AppSpacing.h20,
              AppButton(
                text: t.saveChanges,
                width: double.infinity,
                onPressed: () {
                  settingsController.updateProfile(
                    fullName: nameController.text,
                    email: emailController.text,
                    role: roleController.text,
                    phone: phoneController.text,
                  );
                  Navigator.pop(sheetContext);
                  context.showSnack(t.changesSaved);
                },
              ),
            ],
          ),
        ),
      );
    },
  );
}

class _EditInput extends StatelessWidget {
  final TextEditingController controller;
  final String label;

  const _EditInput({
    required this.controller,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onTapOutside: (_) => context.hideKeyboard(),
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(
          borderRadius: AppConstants.borderRadiusMd,
        ),
      ),
    );
  }
}
