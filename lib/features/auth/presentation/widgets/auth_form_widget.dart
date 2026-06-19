import 'package:flutter/material.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/core/utils/validators.dart';
import 'package:nebula_quiz_ai/core/widgets/common/qw_text_field.dart';

class AuthFormWidget extends StatelessWidget {
  const AuthFormWidget({
    super.key,
    required this.emailController,
    required this.passwordController,
    this.nameController,
    this.showName = false,
  });

  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController? nameController;
  final bool showName;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        if (showName && nameController != null) ...<Widget>[
          QwTextField(
            controller: nameController,
            label: l10n.nameLabel,
            prefixIcon: Icons.person_outline,
            validator: (String? v) {
              if (!Validators.isValidName(v ?? '')) return l10n.validationName;
              return null;
            },
          ),
          const SizedBox(height: AppDimensions.paddingMd),
        ],
        QwTextField(
          controller: emailController,
          label: l10n.emailLabel,
          keyboardType: TextInputType.emailAddress,
          prefixIcon: Icons.email_outlined,
          validator: (String? v) {
            if (!Validators.isValidEmail(v ?? '')) return l10n.validationEmail;
            return null;
          },
        ),
        const SizedBox(height: AppDimensions.paddingMd),
        QwTextField(
          controller: passwordController,
          label: l10n.passwordLabel,
          obscure: true,
          prefixIcon: Icons.lock_outline,
          validator: (String? v) {
            if (!Validators.isValidPassword(v ?? '')) return l10n.validationPassword;
            return null;
          },
        ),
      ],
    );
  }
}
