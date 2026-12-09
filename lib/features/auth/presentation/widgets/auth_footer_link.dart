import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// سطر «سؤال رمادي  رابط بنفسجي» تحت النماذج (فيجما: 13 Regular، بالنص).
/// بدون padding إضافي، عشان المسافات حوله تمشي نفس فيجما بالظبط.
class AuthFooterLink extends StatelessWidget {
  const AuthFooterLink({required this.prompt, required this.link, required this.onTap, super.key});

  final String prompt;
  final String link;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Semantics(
        button: true,
        child: GestureDetector(
          onTap: onTap,
          behavior: HitTestBehavior.opaque,
          child: Text.rich(
            TextSpan(
              style: AppTextStyles.bodySm.copyWith(color: AppColors.textGrey),
              children: [
                TextSpan(text: prompt),
                TextSpan(
                  text: link,
                  style: const TextStyle(color: AppColors.primary),
                ),
              ],
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}

/// «عندك حساب؟  سجّل دخول».
class HaveAccountLink extends StatelessWidget {
  const HaveAccountLink({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AuthFooterLink(prompt: l10n.haveAccount, link: l10n.loginLink, onTap: () => context.go(AppRoutes.login));
  }
}
