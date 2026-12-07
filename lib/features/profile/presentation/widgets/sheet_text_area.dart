import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/features/profile/presentation/widgets/seller_common.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// حقل نص كبير بالشيتات (تعليق التقييم، تفاصيل البلاغ) مع عدّاد «68 / 300» تحته.
/// رمادي فاتح، ولما ينضغط إطاره بيصير بنفسجي (فيجما SP03).
class SheetTextArea extends StatefulWidget {
  const SheetTextArea({
    required this.hint,
    required this.maxLength,
    required this.onChanged,
    super.key,
    this.fontSize = 13,
    this.lineHeight = 21,
    this.radius = 14,
    this.padding = const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
    this.minLines = 2,
  });

  final String hint;
  final int maxLength;
  final ValueChanged<String> onChanged;
  final double fontSize;
  final double lineHeight;
  final double radius;
  final EdgeInsets padding;
  final int minLines;

  @override
  State<SheetTextArea> createState() => _SheetTextAreaState();
}

class _SheetTextAreaState extends State<SheetTextArea> {
  final _controller = TextEditingController();
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _focus.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final style = AppTextStyles.bodySm.copyWith(
      fontSize: widget.fontSize,
      color: AppColors.ink,
      height: widget.lineHeight / widget.fontSize,
    );
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      padding: widget.padding,
      decoration: BoxDecoration(
        color: AppColors.surfaceSoft,
        borderRadius: BorderRadius.circular(widget.radius),
        border: Border.all(
          color: _focus.hasFocus ? AppColors.primary : AppColors.borderInput,
          width: _focus.hasFocus ? 1.5 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: _controller,
            focusNode: _focus,
            minLines: widget.minLines,
            maxLines: 5,
            keyboardType: TextInputType.multiline,
            textCapitalization: TextCapitalization.sentences,
            inputFormatters: [LengthLimitingTextInputFormatter(widget.maxLength)],
            onChanged: widget.onChanged,
            style: style,
            decoration: InputDecoration(
              hintText: widget.hint,
              hintStyle: style.copyWith(color: AppColors.textPlaceholder),
              filled: false,
              isCollapsed: true,
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
            ),
          ),
          const SizedBox(height: 6),
          ValueListenableBuilder<TextEditingValue>(
            valueListenable: _controller,
            builder: (context, value, _) => Text(
              context.l10n.charsCount(value.text.characters.length, widget.maxLength),
              // فيجما: العدّاد على اليسار (نهاية السطر بالعربي) والأرقام LTR
              textDirection: TextDirection.ltr,
              textAlign: Directionality.of(context) == TextDirection.rtl ? TextAlign.left : TextAlign.right,
              style: SellerText.muted.copyWith(fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }
}
