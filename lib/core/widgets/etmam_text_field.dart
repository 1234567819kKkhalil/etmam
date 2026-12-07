import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_sizes.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// حقل الإدخال الموحّد مثل فيجما:
/// عنوان فوق، حقل 52، ومربع أيقونة بنفسجي بالبداية ([iconAsset]).
/// - [isPassword]: بيطلع زر إظهار/إخفاء (إلا إذا انبعت [suffix]، مثل صح «الكلمتين متطابقتين»).
/// - [maxLength] مع [maxLines] > 1: بيصير «نبذة» وبيطلع العدّاد جوا الحقل (64 / 200).
class EtmamTextField extends StatefulWidget {
  const EtmamTextField({
    required this.label,
    super.key,
    this.controller,
    this.hint,
    this.validator,
    this.keyboardType,
    this.textInputAction,
    this.textDirection,
    this.iconAsset,
    this.suffix,
    this.isPassword = false,
    this.onChanged,
    this.maxLines = 1,
    this.maxLength,
    this.inputFormatters,
    this.autofillHints,
    this.helper,
    this.helperColor,
    this.textAlign = TextAlign.start,
  });

  final String label;
  final TextEditingController? controller;
  final String? hint;
  final FormFieldValidator<String>? validator;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final TextDirection? textDirection;
  final String? iconAsset;
  final Widget? suffix;
  final bool isPassword;
  final ValueChanged<String>? onChanged;
  final int maxLines;
  final int? maxLength;
  final List<TextInputFormatter>? inputFormatters;
  final Iterable<String>? autofillHints;

  /// ملاحظة صغيرة تحت الحقل (مثلاً «أساسي للتفعيل برمز التحقق»).
  final String? helper;
  final Color? helperColor;
  final TextAlign textAlign;

  @override
  State<EtmamTextField> createState() => _EtmamTextFieldState();
}

class _EtmamTextFieldState extends State<EtmamTextField> {
  late bool _obscure = widget.isPassword;
  late final TextEditingController _controller = widget.controller ?? TextEditingController();

  bool get _isTextArea => widget.maxLines > 1;

  @override
  void dispose() {
    if (widget.controller == null) _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final field = TextFormField(
      controller: _controller,
      validator: widget.validator,
      keyboardType: _isTextArea ? TextInputType.multiline : widget.keyboardType,
      textInputAction: widget.textInputAction,
      textDirection: widget.textDirection,
      textAlign: widget.textAlign,
      obscureText: _obscure,
      onChanged: widget.onChanged,
      maxLines: widget.maxLines,
      minLines: _isTextArea ? widget.maxLines : null,
      inputFormatters: [
        ...?widget.inputFormatters,
        if (widget.maxLength != null) LengthLimitingTextInputFormatter(widget.maxLength),
      ],
      autofillHints: widget.autofillHints,
      style: AppTextStyles.bodySm.copyWith(height: _isTextArea ? 21 / 13 : null),
      decoration: InputDecoration(
        hintText: widget.hint,
        hintMaxLines: _isTextArea ? 2 : 1,
        helperText: widget.helper,
        helperMaxLines: 2,
        helperStyle: AppTextStyles.tinyMedium.copyWith(color: widget.helperColor ?? AppColors.textTertiary),
        contentPadding: _isTextArea
            ? const EdgeInsetsDirectional.fromSTEB(14, 12, 14, 30)
            : null,
        prefixIcon: widget.iconAsset == null ? null : _IconBadge(widget.iconAsset!),
        prefixIconConstraints: const BoxConstraints(),
        suffixIcon: widget.suffix ?? (widget.isPassword ? _passwordToggle() : null),
        suffixIconConstraints: const BoxConstraints(),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label, style: AppTextStyles.bodySm),
        const SizedBox(height: AppSizes.xs),
        if (_isTextArea && widget.maxLength != null)
          Stack(
            children: [
              field,
              PositionedDirectional(
                end: 14,
                top: (widget.maxLines * 21) + 16,
                child: ValueListenableBuilder<TextEditingValue>(
                  valueListenable: _controller,
                  builder: (context, value, _) => Text(
                    '${value.text.characters.length} / ${widget.maxLength}',
                    style: AppTextStyles.tiny.copyWith(color: AppColors.textTertiary),
                  ),
                ),
              ),
            ],
          )
        else
          field,
      ],
    );
  }

  Widget _passwordToggle() => IconButton(
    onPressed: () => setState(() => _obscure = !_obscure),
    tooltip: _obscure ? 'إظهار كلمة المرور' : 'إخفاء كلمة المرور',
    icon: AppIcon(_obscure ? AppIcons.eyeOff : AppIcons.eye, size: 18),
  );
}

/// مربع الأيقونة البنفسجي 30×30 جوا الحقل.
class _IconBadge extends StatelessWidget {
  const _IconBadge(this.asset);

  final String asset;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 11, end: 10),
      child: Container(
        width: 30,
        height: 30,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(8)),
        child: AppIcon(asset, size: 16, color: AppColors.white),
      ),
    );
  }
}
