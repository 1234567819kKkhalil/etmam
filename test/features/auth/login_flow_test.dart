import 'dart:async';

import 'package:etmam/app.dart';
import 'package:etmam/core/di/injection.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/session/session_manager.dart';
import 'package:etmam/features/auth/presentation/cubit/login_cubit.dart';
import 'package:etmam/features/auth/presentation/otp/cubit/otp_cubit.dart';
import 'package:etmam/features/auth/presentation/otp/pages/otp_page.dart';
import 'package:etmam/features/auth/presentation/pages/login_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

/// تسجيل الدخول برقم الجوال ورمز التحقق والكيبورد مفتوح (جوال كبير): لازم يوصل للرئيسية
/// (أو للشاشة المحمية اللي طلبها) بدون أي خطأ بالواجهة (كان يطلع شاشة رمادية).
void main() {
  Future<GoRouter> boot(WidgetTester tester, List<String> errors) async {
    await getIt.reset();
    GoogleFonts.config.allowRuntimeFetching = false;
    FlutterSecureStorage.setMockInitialValues({});
    SharedPreferencesAsyncPlatform.instance = InMemorySharedPreferencesAsync.empty();
    final previous = FlutterError.onError;
    FlutterError.onError = (details) {
      // الخط بيتحمّل من النت، والتست ما فيه نت
      if (!details.exceptionAsString().contains('google_fonts')) errors.add(details.exceptionAsString());
    };
    addTearDown(() => FlutterError.onError = previous);
    await tester.runAsync(configureDependencies);
    tester.view.physicalSize = const Size(430 * 3, 932 * 3);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const EtmamApp());
    await _settle(tester);
    return GoRouter.of(tester.element(find.byType(Navigator).first));
  }

  Future<void> verify(WidgetTester tester) async {
    final login = BlocProvider.of<LoginCubit>(tester.element(find.byType(LoginPage)));
    await tester.runAsync(() => login.requestOtp(phone: '+96555123456'));
    await _settle(tester);
    tester.view.viewInsets = const FakeViewPadding(bottom: 336 * 3);
    await _settle(tester);
    final otp = BlocProvider.of<OtpCubit>(tester.element(find.byType(OtpPage)))..codeChanged('1234');
    await tester.runAsync(otp.verify);
    await _settle(tester);
    tester.view.viewInsets = FakeViewPadding.zero;
    await _settle(tester);
  }

  testWidgets('login from the welcome screen lands on home', (tester) async {
    final errors = <String>[];
    final router = await boot(tester, errors);
    expect(router.state.uri.path, AppRoutes.welcome);
    unawaited(router.push<void>(AppRoutes.login));
    await _settle(tester);
    await verify(tester);
    expect(router.state.uri.path, AppRoutes.home);
    expect(getIt<SessionManager>().isLoggedIn, isTrue);
    expect(errors, isEmpty);
  });

  testWidgets('a guest opening a protected tab logs in and lands on it', (tester) async {
    final errors = <String>[];
    final router = await boot(tester, errors)
      ..go(AppRoutes.home);
    await _settle(tester);
    unawaited(router.push<void>(AppRoutes.deals));
    await _settle(tester);
    expect(router.state.uri.path, AppRoutes.login);
    await verify(tester);
    expect(router.state.uri.path, AppRoutes.deals);
    expect(errors, isEmpty);
  });
}

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 30; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
}
