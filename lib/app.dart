import 'package:etmam/core/di/injection.dart';
import 'package:etmam/core/l10n/generated/app_localizations.dart';
import 'package:etmam/core/router/app_router.dart';
import 'package:etmam/core/session/session_manager.dart';
import 'package:etmam/core/theme/app_theme.dart';
import 'package:etmam/core/widgets/design_scale.dart';
import 'package:flutter/material.dart';

class EtmamApp extends StatefulWidget {
  const EtmamApp({super.key});

  @override
  State<EtmamApp> createState() => _EtmamAppState();
}

class _EtmamAppState extends State<EtmamApp> {
  final SessionManager _session = getIt<SessionManager>();
  late String _languageCode = _session.languageCode;

  @override
  void initState() {
    super.initState();
    _session.addListener(_onSessionChanged);
  }

  @override
  void dispose() {
    _session.removeListener(_onSessionChanged);
    super.dispose();
  }

  // اللغة من «الإعدادات ← اللغة» (ST07): لما تتغير بيتبدّل التطبيق كله (والاتجاه معها).
  // باقي تغييرات الجلسة (دخول، خروج، دولة) ما بتعيد بناء التطبيق كله: الراوتر بيسمعها لحاله.
  void _onSessionChanged() {
    if (_session.languageCode == _languageCode) return;
    setState(() => _languageCode = _session.languageCode);
  }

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
      locale: Locale(_languageCode),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
    );
  }
}
