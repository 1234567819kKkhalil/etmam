import 'package:etmam/core/l10n/generated/app_localizations.dart';
import 'package:etmam/core/router/app_router.dart';
import 'package:etmam/core/theme/app_theme.dart';
import 'package:etmam/core/widgets/design_scale.dart';
import 'package:flutter/material.dart';

class EtmamApp extends StatelessWidget {
  const EtmamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'إتمام',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: AppRouter.router,
      // كل الشاشات بتنرسم على عرض فيجما (390) وبتتكبّر حسب الجهاز
      builder: (context, child) => DesignScale(child: child ?? const SizedBox.shrink()),
      // العربي هو الأساس، والـ RTL بيشتغل تلقائياً
      locale: const Locale('ar'),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
    );
  }
}
