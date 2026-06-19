import 'package:flutter/material.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:nebula_quiz_ai/app/theme/app_colors.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/core/widgets/common/qw_button.dart';
import 'package:nebula_quiz_ai/core/widgets/decor/branded_auth_layout.dart';

class AccountRequiredScreen extends StatelessWidget {
  const AccountRequiredScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return Scaffold(
      body: BrandedAuthLayout(
        title: l10n.accountRequiredTitle,
        subtitle: l10n.accountRequiredBody,
        headerIcon: Icons.lock_rounded,
        onClose: () => context.go('/home'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Expanded(
              child: Center(
                child: Icon(
                  Icons.workspace_premium_outlined,
                  size: AppDimensions.iconXl * 2,
                  color: AppColors.primary.withValues(alpha: 0.35),
                ),
              ),
            ),
            QwButton(
              label: l10n.registerButton,
              onPressed: () => context.push('/register'),
            ),
            const SizedBox(height: AppDimensions.paddingSm),
            QwButton(
              label: l10n.loginButton,
              variant: QwButtonVariant.secondary,
              onPressed: () => context.push('/login'),
            ),
            TextButton(
              onPressed: () => context.go('/home'),
              child: Text(l10n.backToHome),
            ),
          ],
        ),
      ),
    );
  }
}
