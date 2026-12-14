import 'dart:async';
import 'dart:developer';

import 'package:etmam/app.dart';
import 'package:etmam/core/bloc/app_bloc_observer.dart';
import 'package:etmam/core/di/injection.dart';
import 'package:etmam/core/router/app_router.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/services/motivational_notifications.dart';
import 'package:etmam/core/session/session_manager.dart';
import 'package:etmam/core/widgets/etmam_error_fallback.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // أي خطأ بالواجهة بينطبع ومينسجّل (لاحقاً منربطه بـ Crashlytics)
  FlutterError.onError = (details) {
    FlutterError.presentError(details);
    log(details.exceptionAsString(), name: 'FlutterError', stackTrace: details.stack);
  };

  // بنسخة الإطلاق: بدل الشاشة الرمادية، رسالة وزر للرئيسية (بالتطوير بتضل الشاشة الحمرا عشان نشوف الخطأ)
  if (!kDebugMode) {
    ErrorWidget.builder = (_) => EtmamErrorFallback(onGoHome: () => AppRouter.router.go(AppRoutes.home));
  }

  Bloc.observer = AppBlocObserver();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await configureDependencies();

  runApp(const EtmamApp());

  // إشعار تحفيزي من إتمام كل 10 دقائق (بعد ما يبيّن التطبيق، عشان طلب الإذن ما يأخّر الفتح)
  unawaited(getIt<MotivationalNotifications>().start(languageCode: getIt<SessionManager>().languageCode));
}
