import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_skeleton.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// الهيدر الأبيض بصفحات الإعدادات (ST02 ← ST19): زوايا 28 تحت، العنوان بالنص 17، وزر رجوع 40.
class SettingsAppBar extends StatelessWidget {
  const SettingsAppBar({required this.title, super.key, this.onBack});

  final String title;

  /// null = رجوع عادي.
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    return Container(
      padding: EdgeInsets.fromLTRB(16, top + 6, 16, 14),
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
        boxShadow: [BoxShadow(color: AppColors.softShadow, blurRadius: 16, offset: Offset(0, 6))],
      ),
      child: SizedBox(
        height: 44,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 52),
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.title.copyWith(fontSize: 17, color: AppColors.ink, height: 1.2),
              ),
            ),
            PositionedDirectional(
              start: 0,
              child: SettingsCircleButton(
                icon: AppIcons.arrowBack,
                label: MaterialLocalizations.of(context).backButtonTooltip,
                onTap: onBack ?? () => Navigator.of(context).maybePop(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// دائرة 40 بخلفية بنفسجية فاتحة (الرجوع، الإغلاق).
class SettingsCircleButton extends StatelessWidget {
  const SettingsCircleButton({
    required this.icon,
    required this.label,
    required this.onTap,
    super.key,
    this.background = AppColors.surfaceSoft,
    this.color = AppColors.ink,
  });

  final String icon;
  final String label;
  final VoidCallback onTap;
  final Color background;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: Material(
        color: background,
        shape: const CircleBorder(),
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: SizedBox.square(
            dimension: 40,
            child: Center(child: AppIcon(icon, size: 18, color: color)),
          ),
        ),
      ),
    );
  }
}

/// صفحة إعدادات: الهيدر الأبيض وتحته المحتوى بحشوة 16، وزر اختياري ثابت تحت.
class SettingsScaffold extends StatelessWidget {
  const SettingsScaffold({required this.title, required this.children, super.key, this.bottomBar, this.onBack});

  final String title;
  final List<Widget> children;
  final Widget? bottomBar;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final bottomBar = this.bottomBar;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.scaffold,
        body: Column(
          children: [
            SettingsAppBar(title: title, onBack: onBack),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
                keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                children: children,
              ),
            ),
          ],
        ),
        bottomNavigationBar: bottomBar == null
            ? null
            : SafeArea(
                top: false,
                child: Padding(padding: const EdgeInsets.fromLTRB(16, 8, 16, 12), child: bottomBar),
              ),
      ),
    );
  }
}

/// كرت أبيض بزوايا 20 وحشوة 16 (وعنوان 15 بولد اختياري).
class SettingsCard extends StatelessWidget {
  const SettingsCard({required this.children, super.key, this.title, this.padding = const EdgeInsets.all(16)});

  final String? title;
  final List<Widget> children;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final title = this.title;
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [BoxShadow(color: AppColors.softShadow, blurRadius: 16, offset: Offset(0, 6))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (title != null) ...[
            Text(title, style: AppTextStyles.title.copyWith(fontSize: 15.5, color: AppColors.ink, height: 1.3)),
            const SizedBox(height: 12),
          ],
          ...children,
        ],
      ),
    );
  }
}

/// لون دائرة أيقونة الصف (ST01).
enum SettingsTint {
  /// بنفسجي فاتح (العادي).
  primary,

  /// برتقالي فاتح (سوماتي، المفضلة).
  warm,

  /// أحمر (تسجيل الخروج، حذف الحساب).
  danger;

  Color get background => switch (this) {
    SettingsTint.primary => AppColors.lavender,
    SettingsTint.warm => AppColors.peach,
    SettingsTint.danger => AppColors.expiredSoft,
  };

  Color get ink => switch (this) {
    SettingsTint.primary => AppColors.primary,
    SettingsTint.warm => AppColors.secondary,
    SettingsTint.danger => AppColors.expired,
  };
}

/// صف بحسابي (61): دائرة أيقونة 36، العنوان 14.5، قيمة رمادية 12، وسهم.
class SettingsRow extends StatelessWidget {
  const SettingsRow({
    required this.icon,
    required this.title,
    required this.onTap,
    super.key,
    this.value,
    this.valueColor,
    this.tint = SettingsTint.primary,
  });

  final String icon;
  final String title;
  final String? value;
  final Color? valueColor;
  final SettingsTint tint;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final value = this.value;
    final danger = tint == SettingsTint.danger;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: tint.background, borderRadius: BorderRadius.circular(12)),
              child: AppIcon(icon, size: 18, color: tint.ink),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.bodyMd.copyWith(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w600,
                  color: danger ? AppColors.expired : AppColors.ink,
                  height: 1.2,
                ),
              ),
            ),
            if (value != null) ...[
              const SizedBox(width: 8),
              Text(
                value,
                maxLines: 1,
                textDirection: value.startsWith('+') ? TextDirection.ltr : null,
                style: AppTextStyles.caption.copyWith(color: valueColor ?? AppColors.textMuted, height: 1.2),
              ),
            ],
            const SizedBox(width: 8),
            const SettingsChevron(),
          ],
        ),
      ),
    );
  }
}

/// السهم الصغير بآخر الصف (بيتقلب مع الاتجاه).
class SettingsChevron extends StatelessWidget {
  const SettingsChevron({super.key, this.color = AppColors.textMuted});

  final Color color;

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return AppIcon(rtl ? AppIcons.chevronLeft : AppIcons.chevronRight, size: 16, color: color);
  }
}

/// مجموعة صفوف بعنوان رمادي فوقها («حسابي»، «نشاطي»...) وفواصل بينها.
class SettingsGroup extends StatelessWidget {
  const SettingsGroup({required this.rows, super.key, this.label});

  final String? label;
  final List<Widget> rows;

  @override
  Widget build(BuildContext context) {
    final label = this.label;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (label != null) ...[
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 4),
            child: Text(
              label,
              style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w700, color: AppColors.textMuted),
            ),
          ),
          const SizedBox(height: 8),
        ],
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [BoxShadow(color: AppColors.softShadow, blurRadius: 16, offset: Offset(0, 6))],
          ),
          child: Column(
            children: [
              for (final (index, row) in rows.indexed) ...[
                if (index > 0) const Divider(height: 1, indent: 12, endIndent: 12, color: AppColors.divider),
                row,
              ],
            ],
          ),
        ),
      ],
    );
  }
}

/// المفتاح بنفس ستايل فيجما (بنفسجي لما يشتغل).
class SettingsSwitch extends StatelessWidget {
  const SettingsSwitch({required this.value, required this.onChanged, super.key});

  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Switch(
      value: value,
      onChanged: onChanged,
      activeTrackColor: AppColors.primary,
      inactiveTrackColor: AppColors.borderInput,
      inactiveThumbColor: AppColors.white,
      trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
    );
  }
}

/// صف بمفتاح: العنوان 14.5 والوصف 12 (وأيقونة اختيارية بالبداية).
class SettingsSwitchRow extends StatelessWidget {
  const SettingsSwitchRow({
    required this.title,
    required this.value,
    required this.onChanged,
    super.key,
    this.body,
    this.icon,
    this.tint = SettingsTint.warm,
  });

  final String title;
  final String? body;
  final String? icon;
  final SettingsTint tint;
  final bool value;

  /// null = معطّل (مثلاً لما كل الإشعارات مكتومة).
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final body = this.body;
    final icon = this.icon;
    return MergeSemantics(
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 200),
        opacity: onChanged == null ? 0.5 : 1,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            children: [
              if (icon != null) ...[
                Container(
                  width: 36,
                  height: 36,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: tint.background, borderRadius: BorderRadius.circular(12)),
                  child: AppIcon(icon, size: 18, color: tint.ink),
                ),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTextStyles.bodyMd.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink,
                        height: 1.3,
                      ),
                    ),
                    if (body != null) ...[
                      const SizedBox(height: 3),
                      Text(body, style: AppTextStyles.caption.copyWith(color: AppColors.textMuted, height: 1.35)),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 8),
              SettingsSwitch(value: value, onChanged: onChanged),
            ],
          ),
        ),
      ),
    );
  }
}

/// خيار قابل للاختيار (ST07 اللغة، ST08 الدولة): المختار بنفسجي فاتح بإطار، ودائرة ✓.
class SettingsOption extends StatelessWidget {
  const SettingsOption({
    required this.title,
    required this.selected,
    required this.onTap,
    super.key,
    this.subtitle,
    this.leading,
  });

  final String title;
  final String? subtitle;
  final Widget? leading;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final subtitle = this.subtitle;
    final leading = this.leading;
    return Semantics(
      button: true,
      selected: selected,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: selected ? AppColors.lavender : AppColors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: selected ? AppColors.primary : AppColors.white.withValues(alpha: 0), width: 1.4),
          ),
          child: Row(
            children: [
              if (leading != null) ...[leading, const SizedBox(width: 12)],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTextStyles.bodyMd.copyWith(
                        fontWeight: FontWeight.w700,
                        color: selected ? AppColors.primary : AppColors.ink,
                        height: 1.3,
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(subtitle, style: AppTextStyles.tinyMedium.copyWith(color: AppColors.textMuted)),
                    ],
                  ],
                ),
              ),
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 22,
                height: 22,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: selected ? AppColors.primary : AppColors.white,
                  border: selected ? null : Border.all(color: AppColors.borderInput, width: 1.5),
                ),
                child: selected ? const AppIcon(AppIcons.check, size: 12, color: AppColors.white) : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// تحميل وخطأ صفحات الإعدادات.
class SettingsLoadView extends StatelessWidget {
  const SettingsLoadView({required this.status, required this.onRetry, super.key, this.message, this.height = 220});

  final LoadStatus status;
  final String? message;
  final VoidCallback onRetry;
  final double height;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    if (status != LoadStatus.failure) return EtmamSkeleton(height: height, radius: 20);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40),
      child: Column(
        children: [
          const AppIcon(AppIcons.info, size: 32, color: AppColors.textMuted),
          const SizedBox(height: 10),
          Text(
            message ?? l10n.genericError,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodySm.copyWith(color: AppColors.textMuted),
          ),
          const SizedBox(height: 12),
          TextButton(onPressed: onRetry, child: Text(l10n.retry)),
        ],
      ),
    );
  }
}
