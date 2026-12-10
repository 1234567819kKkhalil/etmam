import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_sizes.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract final class AppTheme {
  static ThemeData get light {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        primary: AppColors.primary,
        secondary: AppColors.secondary,
        error: AppColors.error,
        surface: AppColors.background,
      ),
    );

    OutlineInputBorder border(BorderSide side) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppSizes.radiusMd),
      borderSide: side,
    );

    return base.copyWith(
      scaffoldBackgroundColor: AppColors.background,
      textTheme: base.textTheme.apply(
        fontFamily: GoogleFonts.tajawal().fontFamily,
        bodyColor: AppColors.textPrimary,
        displayColor: AppColors.textPrimary,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textPrimary,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: AppTextStyles.title,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.white,
          elevation: 0,
          minimumSize: const Size.fromHeight(AppSizes.buttonHeight),
          textStyle: AppTextStyles.button,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizes.radiusMd)),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primary,
          textStyle: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w700),
        ),
      ),
      // الحقول مثل فيجما: رمادي فاتح بدون إطار، ولما تنضغط بتصير بيضا بإطار بنفسجي
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: WidgetStateColor.resolveWith(
          (states) => states.contains(WidgetState.focused) ? AppColors.white : AppColors.surfaceSoft,
        ),
        contentPadding: const EdgeInsetsDirectional.symmetric(horizontal: 14, vertical: 18),
        hintStyle: AppTextStyles.bodySm.copyWith(color: AppColors.textPlaceholder),
        labelStyle: AppTextStyles.bodySm.copyWith(color: AppColors.textSecondary),
        errorStyle: AppTextStyles.tiny.copyWith(color: AppColors.error),
        border: border(BorderSide.none),
        enabledBorder: border(BorderSide.none),
        disabledBorder: border(BorderSide.none),
        focusedBorder: border(const BorderSide(color: AppColors.borderFocus, width: 1.2)),
        errorBorder: border(const BorderSide(color: AppColors.error, width: 1.2)),
        focusedErrorBorder: border(const BorderSide(color: AppColors.error, width: 1.2)),
      ),
      checkboxTheme: CheckboxThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        contentTextStyle: AppTextStyles.bodyMd.copyWith(color: AppColors.white),
      ),
    );
  }

  /// حقول شاشات إنشاء الحساب: إطار رفيع بلون الشعار البنفسجي، ولما ينضغط الحقل بيصير أسمك.
  static ThemeData signUpFields(ThemeData theme) {
    OutlineInputBorder border(Color color, double width) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppSizes.radiusMd),
      borderSide: BorderSide(color: color, width: width),
    );

    final idle = border(AppColors.signUpFieldBorder, AppSizes.fieldBorderIdle);
    return theme.copyWith(
      inputDecorationTheme: theme.inputDecorationTheme.copyWith(
        border: idle,
        enabledBorder: idle,
        disabledBorder: idle,
        focusedBorder: border(AppColors.borderFocus, AppSizes.fieldBorderFocused),
        errorBorder: border(AppColors.error, AppSizes.fieldBorderIdle),
        focusedErrorBorder: border(AppColors.error, AppSizes.fieldBorderFocused),
      ),
    );
  }
}

/// بيلبّس الحقول اللي تحته شكل حقول إنشاء الحساب ([AppTheme.signUpFields]).
class SignUpFieldsTheme extends StatelessWidget {
  const SignUpFieldsTheme({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) => Theme(data: AppTheme.signUpFields(Theme.of(context)), child: child);
}
