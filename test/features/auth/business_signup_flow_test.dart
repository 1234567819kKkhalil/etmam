import 'dart:async';

import 'package:etmam/app.dart';
import 'package:etmam/core/di/injection.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/session/session_manager.dart';
import 'package:etmam/core/widgets/etmam_pill_button.dart';
import 'package:etmam/features/auth/domain/entities/account_type.dart';
import 'package:etmam/features/auth/presentation/cubit/register_cubit.dart';
import 'package:etmam/features/auth/presentation/otp/cubit/otp_cubit.dart';
import 'package:etmam/features/auth/presentation/otp/pages/otp_page.dart';
import 'package:etmam/features/auth/presentation/pages/register_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

/// إنشاء حساب وكالة / موزّع / منتجات / مصنع برقم الجوال بس: رمز التحقق ← «تم إنشاء حسابك» ← «ابدأ الآن» ← الرئيسية،
/// بدون أي خطأ بالواجهة، والرئيسية بتعرض شارة الحساب التجاري.
void main() {
  for (final kind in BusinessKind.values) {
    testWidgets('sign-up as ${kind.apiValue} lands on home without UI errors', (tester) async {
      await getIt.reset();
      GoogleFonts.config.allowRuntimeFetching = false;
      FlutterSecureStorage.setMockInitialValues({});
      SharedPreferencesAsyncPlatform.instance = InMemorySharedPreferencesAsync.empty();
      final errors = <FlutterErrorDetails>[];
      final previous = FlutterError.onError;
      FlutterError.onError = (details) {
        // الخط بيتحمّل من النت، والتست ما فيه نت
        if (!details.exceptionAsString().contains('google_fonts')) errors.add(details);
      };
      addTearDown(() => FlutterError.onError = previous);

      await tester.runAsync(configureDependencies);
      tester.view.physicalSize = const Size(390 * 3, 844 * 3);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);

      Future<void> settle() async {
        for (var i = 0; i < 25; i++) {
          await tester.pump(const Duration(milliseconds: 200));
        }
      }

      await tester.pumpWidget(const EtmamApp());
      await settle();
      // نفس الستاك الحقيقي: نوع الحساب ← رقم الجوال بس ← رمز التحقق
      final router = GoRouter.of(tester.element(find.byType(Navigator).first))..go(AppRoutes.accountType);
      await settle();
      unawaited(router.push<void>(AppRoutes.registerFor(AccountType.business.apiValue, kind: kind.apiValue)));
      await settle();
      final register = BlocProvider.of<RegisterCubit>(tester.element(find.byType(RegisterPage)))
        ..setTermsAccepted(accepted: true);
      expect(register.state.businessKind, kind);
      await tester.runAsync(() => register.submit(phone: '55123456'));
      await settle();
      expect(router.state.uri.path, AppRoutes.verifyOtp);

      final cubit = BlocProvider.of<OtpCubit>(tester.element(find.byType(OtpPage)))..codeChanged('1234');
      await tester.runAsync(cubit.verify);
      await settle();
      expect(router.state.uri.path, AppRoutes.accountReady);

      await tester.tap(find.byType(EtmamPillButton).last);
      await settle();
      expect(router.state.uri.path, AppRoutes.home);
      expect(getIt<SessionManager>().businessKind, kind.apiValue);
      expect(errors.map((error) => error.exceptionAsString()), isEmpty);
    });
  }
}
