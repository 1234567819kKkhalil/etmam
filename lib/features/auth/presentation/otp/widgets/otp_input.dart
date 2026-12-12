import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// مربعات الرمز 68×68 (فيجما A05): المربع النشط أبيض بإطار بنفسجي ومؤشر بيرمش،
/// والمعبّى رمادي فاتح برقم بولد 20. بيقرأ الرمز من SMS تلقائياً (oneTimeCode).
class OtpInput extends StatefulWidget {
  const OtpInput({required this.length, required this.value, required this.onChanged, super.key, this.hasError = false});

  final int length;
  final String value;
  final ValueChanged<String> onChanged;
  final bool hasError;

  @override
  State<OtpInput> createState() => _OtpInputState();
}

class _OtpInputState extends State<OtpInput> {
  late final TextEditingController _controller = TextEditingController(text: widget.value);
  final _focusNode = FocusNode();

  static const Color _digitColor = Color(0xFF3B1C7A);

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() => setState(() {}));
  }

  @override
  void didUpdateWidget(OtpInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    // الرمز انمسح من برا (بعد خطأ أو إعادة إرسال)
    if (widget.value != _controller.text) {
      _controller.value = TextEditingValue(
        text: widget.value,
        selection: TextSelection.collapsed(offset: widget.value.length),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = widget.value;

    return GestureDetector(
      onTap: _focusNode.requestFocus,
      child: Stack(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 0; i < widget.length; i++) ...[
                if (i > 0) const SizedBox(width: 14),
                Flexible(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 68),
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: _Box(
                        digit: i < text.length ? text[i] : null,
                        active: _focusNode.hasFocus && i == text.length,
                        hasError: widget.hasError,
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
          // حقل مخفي فوق المربعات بياخد الكيبورد
          Positioned.fill(
            child: Opacity(
              opacity: 0,
              child: TextField(
                controller: _controller,
                focusNode: _focusNode,
                autofocus: true,
                keyboardType: TextInputType.number,
                autofillHints: const [AutofillHints.oneTimeCode],
                showCursor: false,
                enableInteractiveSelection: false,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(widget.length),
                ],
                decoration: const InputDecoration(border: InputBorder.none, filled: false, counterText: ''),
                onChanged: widget.onChanged,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Box extends StatelessWidget {
  const _Box({required this.digit, required this.active, required this.hasError});

  final String? digit;
  final bool active;
  final bool hasError;

  @override
  Widget build(BuildContext context) {
    final borderColor = hasError ? AppColors.error : AppColors.primary;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: active ? AppColors.white : AppColors.surfaceSoft,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: active || hasError ? borderColor : Colors.transparent, width: 1.4),
      ),
      child: digit != null
          ? Text(
              digit!,
              style: AppTextStyles.h2.copyWith(color: _OtpInputState._digitColor, height: 1.2),
            )
          : (active ? const _BlinkingCursor() : null),
    );
  }
}

class _BlinkingCursor extends StatefulWidget {
  const _BlinkingCursor();

  @override
  State<_BlinkingCursor> createState() => _BlinkingCursorState();
}

class _BlinkingCursorState extends State<_BlinkingCursor> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 530),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _controller,
      child: Container(width: 2, height: 26, color: AppColors.primary),
    );
  }
}
