import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/utils/thousands_formatter.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/dashed_border.dart';
import 'package:etmam/core/widgets/etmam_bottom_sheet.dart';
import 'package:etmam/core/widgets/etmam_pill_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// ألوان وقياسات شاشات «أضف إعلانك» (فيجما AD / AS / AP / AR).
abstract final class AddAdStyle {
  /// خلفية الشاشات.
  static const Color background = AppColors.surfaceSoft;

  /// نص الأمثلة جوا الخانات.
  static const Color hint = Color(0xFFADA8BD);

  /// السويتش وهو مطفي.
  static const Color switchOff = Color(0xFFDBD9E5);

  /// أيام برّا الشهر بالتقويم.
  static const Color outsideDay = Color(0xFFC7C2D4);

  static const LinearGradient gradient = LinearGradient(
    begin: Alignment(-0.37, -1),
    end: Alignment(0.37, 1),
    colors: [AppColors.primaryGradientStart, AppColors.primary],
    stops: [0.14, 0.86],
  );

  static const List<BoxShadow> cardShadow = [BoxShadow(color: Color(0x0D4A0F8C), offset: Offset(0, 6), blurRadius: 9)];

  static Color tint(double alpha) => AppColors.primary.withValues(alpha: alpha);

  static TextStyle get label => AppTextStyles.bodySm.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink);

  static TextStyle get input =>
      AppTextStyles.bodySm.copyWith(fontSize: 13.5, fontWeight: FontWeight.w500, color: AppColors.ink);

  static TextStyle get hintStyle => AppTextStyles.bodySm.copyWith(fontSize: 13.5, color: hint);

  static TextStyle get muted => AppTextStyles.tinyMedium.copyWith(color: AppColors.textMuted, height: 1.2);
}

/// دايرة شفافة بالهيدر.
class _Bubble extends StatelessWidget {
  const _Bubble({required this.left, required this.top, required this.size, required this.color});

  final double left;
  final double top;
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: left,
      top: top,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
    );
  }
}

/// زر الرجوع / الإغلاق الأبيض الشفاف (40).
class AddAdHeaderButton extends StatelessWidget {
  const AddAdHeaderButton({required this.icon, required this.onTap, required this.tooltip, super.key});

  final String icon;
  final VoidCallback onTap;
  final String tooltip;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: tooltip,
      child: Material(
        color: AppColors.white.withValues(alpha: 0.18),
        shape: const CircleBorder(),
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: SizedBox.square(
            dimension: 40,
            child: Center(child: AppIcon(icon, size: 18, color: AppColors.white)),
          ),
        ),
      ),
    );
  }
}

/// «خطوة 3 من 5».
class AddAdStepPill extends StatelessWidget {
  const AddAdStepPill({required this.step, super.key, this.total = AddAdHeader.totalSteps});

  final int step;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        context.l10n.addAdStep(step, total),
        style: AppTextStyles.tiny.copyWith(fontWeight: FontWeight.w700, color: AppColors.white, height: 1.2),
      ),
    );
  }
}

/// هيدر شاشات البيانات (AD-BS / AS / AP / AR · 150): رجوع، عنوان، الخطوة، وشريط التقدّم.
class AddAdHeader extends StatelessWidget {
  const AddAdHeader({
    required this.title,
    required this.step,
    super.key,
    this.progress = true,
    this.onBack,
    this.subtitle,
    this.total = totalSteps,
    this.progressColor = AppColors.white,
  });

  static const int totalSteps = 5;

  /// طول الهيدر بفيجما من غير شريط الحالة (150 - 44).
  static const double height = 106;

  final String title;
  final int step;
  final bool progress;
  final VoidCallback? onBack;

  /// سطر تحت العنوان (إعلانات الحسابات التجارية: «اعرض وكالتك للتجار المهتمين»).
  final String? subtitle;

  /// عدد الخطوات («خطوة 2 من 3» بالحسابات التجارية).
  final int total;

  /// لون تعبئة شريط التقدّم (برتقالي بالحسابات التجارية).
  final Color progressColor;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    final subtitle = this.subtitle;
    return Container(
      height: height + top,
      width: double.infinity,
      decoration: const BoxDecoration(gradient: AddAdStyle.gradient),
      child: Stack(
        children: [
          _Bubble(left: 250, top: -100, size: 220, color: AppColors.white.withValues(alpha: 0.08)),
          PositionedDirectional(
            start: 16,
            end: 16,
            top: top + 6,
            child: Row(
              children: [
                AddAdHeaderButton(
                  icon: AppIcons.arrowBack,
                  tooltip: context.l10n.addAdBack,
                  onTap: onBack ?? () => Navigator.of(context).maybePop(),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.title.copyWith(fontSize: 17, color: AppColors.white, height: 1.2),
                      ),
                      if (subtitle != null) ...[
                        const SizedBox(height: 6),
                        Text(
                          subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.caption.copyWith(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w500,
                            color: AppColors.white.withValues(alpha: 0.85),
                            height: 1.2,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                AddAdStepPill(step: step, total: total),
              ],
            ),
          ),
          if (progress)
            PositionedDirectional(
              start: 16,
              end: 16,
              top: top + (subtitle == null ? 64 : 72),
              child: _Progress(value: step / total, color: progressColor),
            ),
        ],
      ),
    );
  }
}

class _Progress extends StatelessWidget {
  const _Progress({required this.value, required this.color});

  final double value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 6,
      decoration: BoxDecoration(color: AppColors.white.withValues(alpha: 0.25), borderRadius: BorderRadius.circular(3)),
      alignment: AlignmentDirectional.centerStart,
      child: FractionallySizedBox(
        widthFactor: value,
        child: Container(
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3)),
        ),
      ),
    );
  }
}

/// شكل الهيدر الكبير: نوع الإعلان (AD01) أو اختيار القسم (AD03).
enum AddAdHeroStyle { type, category }

/// الهيدر الكبير (AD01 · 200، AD03 · 186): إغلاق / رجوع، الخطوة، عنوان ووصف، و[bottom] (البحث).
class AddAdHeroHeader extends StatelessWidget {
  const AddAdHeroHeader({
    required this.title,
    required this.subtitle,
    required this.step,
    required this.style,
    super.key,
    this.bottom,
  });

  final String title;
  final String subtitle;
  final int step;
  final AddAdHeroStyle style;

  /// بيطلع نصّه فوق الهيدر ونصّه برّا (مربع البحث).
  final Widget? bottom;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    final isType = style == AddAdHeroStyle.type;
    final height = (isType ? 200.0 : 186.0) - 44 + top;
    final l10n = context.l10n;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Padding(
          padding: EdgeInsets.only(bottom: bottom == null ? 0 : 24),
          child: Container(
            height: height,
            width: double.infinity,
            decoration: const BoxDecoration(gradient: AddAdStyle.gradient),
            child: Stack(
              children: [
                _Bubble(left: 240, top: -90, size: 230, color: AppColors.white.withValues(alpha: 0.08)),
                if (isType) ...[
                  _Bubble(left: -60, top: 120 - 44 + top, size: 150, color: AppColors.white.withValues(alpha: 0.06)),
                  _Bubble(
                    left: 270,
                    top: 120 - 44 + top,
                    size: 130,
                    color: AppColors.secondary.withValues(alpha: 0.35),
                  ),
                ] else
                  _Bubble(
                    left: 270,
                    top: 110 - 44 + top,
                    size: 120,
                    color: AppColors.secondary.withValues(alpha: 0.30),
                  ),
                PositionedDirectional(
                  start: 16,
                  end: 16,
                  top: top + 10,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AddAdHeaderButton(
                        icon: isType ? AppIcons.x : AppIcons.arrowBack,
                        tooltip: isType ? l10n.close : l10n.addAdBack,
                        onTap: () => Navigator.of(context).maybePop(),
                      ),
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: AddAdStepPill(step: step),
                      ),
                    ],
                  ),
                ),
                PositionedDirectional(
                  start: 16,
                  end: 16,
                  top: top + (isType ? 66 : 64),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: AppTextStyles.title.copyWith(fontSize: 17, color: AppColors.white, height: 1.2),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.bodySm.copyWith(
                          fontSize: 12.5,
                          color: const Color(0xFFE5DBFF),
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        if (bottom case final bottom?) PositionedDirectional(start: 16, end: 16, bottom: 0, child: bottom),
      ],
    );
  }
}

/// كرت أبيض 22 بعنوان وشريط بنفسجي، وتلميح رمادي على الطرف التاني.
class AddAdCard extends StatelessWidget {
  const AddAdCard({required this.title, required this.children, super.key, this.hint});

  final String title;
  final String? hint;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: AddAdStyle.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 3,
                height: 16,
                decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(2)),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.cardTitle.copyWith(color: AppColors.ink, height: 1.2),
                ),
              ),
              if (hint case final hint?) ...[
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    hint,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.end,
                    style: AddAdStyle.muted,
                  ),
                ),
              ],
            ],
          ),
          for (final child in children) ...[const SizedBox(height: 14), child],
        ],
      ),
    );
  }
}

/// عنوان الخانة (13 Bold) ونجمة برتقالية إذا مطلوبة.
class AddAdLabel extends StatelessWidget {
  const AddAdLabel(this.text, {super.key, this.required = false});

  final String text;
  final bool required;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Flexible(
          child: Text(text, maxLines: 1, overflow: TextOverflow.ellipsis, style: AddAdStyle.label),
        ),
        if (required) ...[
          const SizedBox(width: 4),
          Text('*', style: AddAdStyle.label.copyWith(color: AppColors.secondary)),
        ],
      ],
    );
  }
}

/// برواز الخانة: تعبئة #F6F4FA، إطار 1، زوايا 14.
InputDecoration addAdInputDecoration({String? hint, String? suffix}) {
  OutlineInputBorder border(Color color, [double width = 1]) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(14),
    borderSide: BorderSide(color: color, width: width),
  );
  return InputDecoration(
    isDense: true,
    filled: true,
    fillColor: AppColors.surfaceSoft,
    hintText: hint,
    hintStyle: AddAdStyle.hintStyle,
    hintMaxLines: 4,
    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
    suffixIcon: suffix == null
        ? null
        : Padding(
            padding: const EdgeInsetsDirectional.only(end: 14, start: 8),
            child: Text(
              suffix,
              style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w700, color: AppColors.primary),
            ),
          ),
    suffixIconConstraints: const BoxConstraints(),
    errorStyle: AppTextStyles.tinyMedium.copyWith(color: AppColors.error, height: 1.2),
    errorMaxLines: 2,
    counterText: '',
    border: border(AppColors.borderInput),
    enabledBorder: border(AppColors.borderInput),
    focusedBorder: border(AppColors.primary, 1.5),
    errorBorder: border(AppColors.error),
    focusedErrorBorder: border(AppColors.error, 1.5),
  );
}

/// خانة نص بستايل «أضف إعلانك»: عنوان، مثال رمادي، عملة على الطرف، وعدّاد للوصف.
class AddAdTextField extends StatefulWidget {
  const AddAdTextField({
    required this.label,
    required this.onChanged,
    super.key,
    this.initialValue,
    this.hint,
    this.suffix,
    this.required = false,
    this.maxLines = 1,
    this.maxLength,
    this.keyboardType,
    this.inputFormatters,
    this.validator,
    this.helper,
    this.textDirection,
  });

  final String label;
  final String? initialValue;
  final String? hint;
  final String? suffix;
  final bool required;
  final int maxLines;

  /// بيظهر عدّاد «0 / 1000» تحت الخانة.
  final int? maxLength;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;

  /// إذا [required] وما في validator، بيطلع «هاي الخانة مطلوبة».
  final FormFieldValidator<String>? validator;

  /// سطر رمادي تحت الخانة («أول سوم بيبدأ من هالسعر»).
  final String? helper;
  final TextDirection? textDirection;
  final ValueChanged<String> onChanged;

  /// خانة سعر: أرقام بفواصل.
  static List<TextInputFormatter> get money => [ThousandsFormatter()];

  @override
  State<AddAdTextField> createState() => _AddAdTextFieldState();
}

class _AddAdTextFieldState extends State<AddAdTextField> {
  late int _length = widget.initialValue?.length ?? 0;

  String? _requiredValidator(String? value) => (value ?? '').trim().isEmpty ? context.l10n.addAdRequired : null;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final maxLength = widget.maxLength;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AddAdLabel(widget.label, required: widget.required),
        const SizedBox(height: 6),
        TextFormField(
          initialValue: widget.initialValue,
          style: AddAdStyle.input,
          minLines: widget.maxLines > 1 ? widget.maxLines : null,
          maxLines: widget.maxLines > 1 ? null : 1,
          maxLength: maxLength,
          keyboardType: widget.keyboardType ?? (widget.maxLines > 1 ? TextInputType.multiline : null),
          inputFormatters: widget.inputFormatters,
          textDirection: widget.textDirection,
          textInputAction: widget.maxLines > 1 ? TextInputAction.newline : TextInputAction.next,
          decoration: addAdInputDecoration(hint: widget.hint, suffix: widget.suffix),
          validator: widget.validator ?? (widget.required ? _requiredValidator : null),
          onChanged: (value) {
            if (maxLength != null) setState(() => _length = value.length);
            widget.onChanged(value);
          },
        ),
        if (widget.helper != null || maxLength != null) ...[
          const SizedBox(height: 6),
          Row(
            children: [
              if (widget.helper case final helper?)
                Expanded(child: Text(helper, style: AddAdStyle.muted))
              else
                const Spacer(),
              if (maxLength != null)
                Text(l10n.addAdCounter(_length, maxLength), textDirection: TextDirection.ltr, style: AddAdStyle.muted),
            ],
          ),
        ],
      ],
    );
  }
}

/// خانة اختيار بسهم «▾» (الدولة، المدينة، التاريخ...). [onTap] بيفتح الشيت.
class AddAdSelectField extends StatelessWidget {
  const AddAdSelectField({
    required this.label,
    required this.onTap,
    super.key,
    this.value,
    this.hint,
    this.required = false,
    this.leading,
    this.validator,
  });

  final String label;
  final String? value;
  final String? hint;
  final bool required;
  final Widget? leading;
  final VoidCallback onTap;

  /// بيتشيّك على [value] وقت «متابعة للمراجعة».
  final FormFieldValidator<String>? validator;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return FormField<String>(
      key: ValueKey(value),
      initialValue: value,
      validator: validator ?? (required ? (value) => value == null ? l10n.addAdRequired : null : null),
      builder: (field) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AddAdLabel(label, required: required),
          const SizedBox(height: 6),
          Material(
            color: AppColors.surfaceSoft,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: BorderSide(color: field.hasError ? AppColors.error : AppColors.borderInput),
            ),
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(14),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
                child: Row(
                  children: [
                    if (leading case final leading?) ...[leading, const SizedBox(width: 6)],
                    Expanded(
                      child: Text(
                        value ?? hint ?? '',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: value == null ? AddAdStyle.hintStyle : AddAdStyle.input,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '▾',
                      style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w700, color: AppColors.textMuted),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (field.errorText case final error?) ...[
            const SizedBox(height: 6),
            Text(error, style: AppTextStyles.tinyMedium.copyWith(color: AppColors.error, height: 1.2)),
          ],
        ],
      ),
    );
  }
}

/// شيت قائمة بسيطة (المدن، الأقسام). بيرجع الخيار أو null.
Future<T?> showAddAdOptionsSheet<T>(
  BuildContext context, {
  required String title,
  required List<T> options,
  required String Function(T option) label,
  T? selected,
}) {
  return showEtmamBottomSheet<T>(
    context,
    title: title,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final option in options)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Material(
              color: option == selected ? AddAdStyle.tint(0.08) : AppColors.surfaceSoft,
              borderRadius: BorderRadius.circular(14),
              child: InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: () => Navigator.of(context).pop(option),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          label(option),
                          style: AddAdStyle.input.copyWith(
                            fontWeight: option == selected ? FontWeight.w700 : FontWeight.w500,
                            color: option == selected ? AppColors.primary : AppColors.ink,
                          ),
                        ),
                      ),
                      if (option == selected) const AppIcon(AppIcons.check, size: 16, color: AppColors.primary),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    ),
  );
}

/// صفّين جنب بعض بفراغ 10.
class AddAdRow extends StatelessWidget {
  const AddAdRow({required this.start, required this.end, super.key});

  final Widget start;
  final Widget end;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: start),
        const SizedBox(width: 10),
        Expanded(child: end),
      ],
    );
  }
}

/// السويتش 46×28: متدرّج وهو شغّال، رمادي وهو مطفي.
class AddAdSwitch extends StatelessWidget {
  const AddAdSwitch({required this.value, required this.onChanged, super.key, this.semanticLabel});

  final bool value;
  final ValueChanged<bool> onChanged;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      toggled: value,
      label: semanticLabel,
      child: GestureDetector(
        onTap: () => onChanged(!value),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          width: 46,
          height: 28,
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            color: value ? null : AddAdStyle.switchOff,
            gradient: value ? AddAdStyle.gradient : null,
            borderRadius: BorderRadius.circular(14),
          ),
          child: AnimatedAlign(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOut,
            alignment: value ? AlignmentDirectional.centerStart : AlignmentDirectional.centerEnd,
            child: Container(
              width: 22,
              height: 22,
              decoration: const BoxDecoration(
                color: AppColors.white,
                shape: BoxShape.circle,
                boxShadow: [BoxShadow(color: Color(0x1F1F1535), blurRadius: 3, offset: Offset(0, 1))],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// سطر نص وسويتش («السعر قابل للتفاوض»).
class AddAdSwitchRow extends StatelessWidget {
  const AddAdSwitchRow({
    required this.title,
    required this.value,
    required this.onChanged,
    super.key,
    this.subtitle,
    this.icon,
    this.boxed = false,
  });

  final String title;
  final String? subtitle;
  final String? icon;
  final bool value;
  final ValueChanged<bool> onChanged;

  /// داخل صندوق رمادي (طرق التواصل).
  final bool boxed;

  @override
  Widget build(BuildContext context) {
    final row = Row(
      children: [
        if (icon case final icon?) ...[
          AppIcon(icon, size: 20, color: icon == AppIcons.whatsapp ? AppColors.whatsapp : AppColors.primary),
          const SizedBox(width: 8),
        ],
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: AppTextStyles.bodySm.copyWith(
                  fontSize: boxed ? 13.5 : 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink,
                  height: 1.2,
                ),
              ),
              if (subtitle case final subtitle?) ...[
                const SizedBox(height: 2),
                Text(subtitle, style: AddAdStyle.muted),
              ],
            ],
          ),
        ),
        const SizedBox(width: 10),
        AddAdSwitch(value: value, onChanged: onChanged, semanticLabel: title),
      ],
    );
    return MergeSemantics(child: row);
  }
}

/// خيارات بجنب بعض (واقف / تشغيل جزئي / تشغيل فعلي).
class AddAdSegmented<T> extends StatelessWidget {
  const AddAdSegmented({required this.options, required this.value, required this.onChanged, super.key});

  final List<(T, String)> options;
  final T value;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(color: AppColors.surfaceSoft, borderRadius: BorderRadius.circular(14)),
      child: Row(
        children: [
          for (final (index, (option, label)) in options.indexed) ...[
            if (index > 0) const SizedBox(width: 4),
            Expanded(
              child: Semantics(
                selected: option == value,
                button: true,
                child: GestureDetector(
                  onTap: () => onChanged(option),
                  behavior: HitTestBehavior.opaque,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      gradient: option == value ? AddAdStyle.gradient : null,
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.caption.copyWith(
                        fontSize: 12.5,
                        height: 1.2,
                        fontWeight: option == value ? FontWeight.w700 : FontWeight.w500,
                        color: option == value ? AppColors.white : AppColors.textMuted,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// شيب «يشمل البيع» / «المرافق والمزايا».
class AddAdChip extends StatelessWidget {
  const AddAdChip({required this.label, required this.selected, required this.onTap, super.key});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      button: true,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: selected ? AddAdStyle.tint(0.1) : AppColors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: selected ? AddAdStyle.tint(0.5) : AppColors.borderInput),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (selected) ...[
                const AppIcon(AppIcons.check, size: 13, color: AppColors.primary),
                const SizedBox(width: 6),
              ],
              Flexible(
                child: Text(
                  label,
                  style: AppTextStyles.caption.copyWith(
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    color: selected ? AppColors.primary : AppColors.textMuted,
                    height: 1.2,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// «أضف عنصر» بإطار منقّط.
class AddAdAddChip extends StatelessWidget {
  const AddAdAddChip({required this.label, required this.onTap, super.key});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: DashedBorder(
        color: AddAdStyle.tint(0.4),
        strokeWidth: 1,
        radius: 12,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(12)),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const AppIcon(AppIcons.plus, size: 12, color: AppColors.primary),
              const SizedBox(width: 6),
              Text(
                label,
                style: AppTextStyles.caption.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                  height: 1.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// صندوق ملاحظة ملوّن (بنفسجي أو برتقالي) بأيقونة.
class AddAdInfoBox extends StatelessWidget {
  const AddAdInfoBox({required this.text, super.key, this.warning = false, this.icon = AppIcons.info});

  final String text;
  final bool warning;
  final String icon;

  @override
  Widget build(BuildContext context) {
    final color = warning ? AppColors.noteInk : AppColors.primary;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: warning ? AppColors.secondary.withValues(alpha: 0.08) : AddAdStyle.tint(0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppIcon(icon, size: 16, color: warning ? AppColors.secondary : AppColors.primary),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: AppTextStyles.captionMedium.copyWith(color: color, height: 18 / 12),
            ),
          ),
        ],
      ),
    );
  }
}

/// ملاحظة الشاشة (AD01 «كل إعلان بيتراجع...»، AR01).
class AddAdNote extends StatelessWidget {
  const AddAdNote({required this.text, super.key, this.icon = AppIcons.clock});

  final String text;
  final String icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(color: AppColors.lavender, borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          AppIcon(icon, size: 18, color: AppColors.primary),
          const SizedBox(width: 8),
          Expanded(
            child: Text(text, style: AppTextStyles.captionMedium.copyWith(color: AppColors.primary, height: 1.4)),
          ),
        ],
      ),
    );
  }
}

/// الشريط الأبيض تحت: «متابعة» و«حفظ كمسودة».
class AddAdBottomBar extends StatelessWidget {
  const AddAdBottomBar({
    required this.label,
    required this.onContinue,
    super.key,
    this.onSaveDraft,
    this.loading = false,
    this.saving = false,
  });

  final String label;
  final VoidCallback? onContinue;
  final VoidCallback? onSaveDraft;
  final bool loading;
  final bool saving;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.white,
        boxShadow: [BoxShadow(color: Color(0x14330D66), offset: Offset(0, -6), blurRadius: 10)],
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(16, 12, 16, 12 + MediaQuery.paddingOf(context).bottom.clamp(12, 34)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            EtmamPillButton(
              label: label,
              isLoading: loading,
              onPressed: onContinue,
              labelStyle: AppTextStyles.title.copyWith(fontSize: 15.5, height: 1.2),
            ),
            if (onSaveDraft != null) ...[
              const SizedBox(height: 10),
              Center(
                child: TextButton(
                  onPressed: saving || loading ? null : onSaveDraft,
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    minimumSize: const Size(0, 24),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: saving
                      ? const SizedBox.square(
                          dimension: 16,
                          child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.primary),
                        )
                      : Text(
                          context.l10n.addAdSaveDraft,
                          style: AppTextStyles.bodySm.copyWith(fontWeight: FontWeight.w700, color: AppColors.primary),
                        ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
