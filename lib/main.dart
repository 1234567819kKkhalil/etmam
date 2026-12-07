import 'dart:developer';

import 'package:etmam/app.dart';
import 'package:etmam/core/bloc/app_bloc_observer.dart';
import 'package:etmam/core/di/injection.dart';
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

  Bloc.observer = AppBlocObserver();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await configureDependencies();

  runApp(const EtmamApp());
}
