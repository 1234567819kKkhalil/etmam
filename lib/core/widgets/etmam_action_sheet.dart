import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:flutter/material.dart';

/// شيت الإجراءات من فيجما (تقييم، مشاركة، إبلاغ، اتصال...):
/// أبيض بزوايا 28 من فوق، مقبض 40×4، وهيدر فيه العنوان ودائرة الإغلاق 36.
/// المسافات: 12 فوق، 20 عالجنبين، و34 تحت (فوق شريط النظام).
Future<T?> showEtmamActionSheet<T>(BuildContext context, {required WidgetBuilder builder}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppColors.white,
    barrierColor: AppColors.shade.withValues(alpha: 0.55),
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
    sheetAnimationStyle: const AnimationStyle(duration: Duration(milliseconds: 300), curve: Curves.easeOut),
    builder: (context) => ConstrainedBox(
      constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.92),
      child: Padding(
        // الكيبورد بيدفع الشيت لفوق (حقول التعليق والتفاصيل)
        padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 34),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(color: AppColors.borderInput, borderRadius: BorderRadius.circular(2)),
                ),
              ),
              Builder(builder: builder),
            ],
          ),
        ),
      ),
    ),
  );
}

/// هيدر الشيت: العنوان (19 Bold) بالبداية، ودائرة الإغلاق بالنهاية.
/// [leading]: أيقونة جنب العنوان (مثلاً دائرة العلم البرتقالية بالإبلاغ).
class EtmamSheetHeader extends StatelessWidget {
  const EtmamSheetHeader({required this.title, super.key, this.leading, this.fontSize = 19});

  final String title;
  final Widget? leading;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Row(
        children: [
          if (leading != null) ...[leading!, const SizedBox(width: 8)],
          Expanded(
            child: Text(
              title,
              style: AppTextStyles.title.copyWith(fontSize: fontSize, color: AppColors.ink),
            ),
          ),
          Semantics(
            button: true,
            label: MaterialLocalizations.of(context).closeButtonTooltip,
            child: InkResponse(
              onTap: () => Navigator.of(context).maybePop(),
              radius: 20,
              child: Container(
                width: 36,
                height: 36,
                alignment: Alignment.center,
                decoration: const BoxDecoration(color: AppColors.surfaceSoft, shape: BoxShape.circle),
                child: const AppIcon(AppIcons.x, size: 16, color: AppColors.ink),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// زر الكبسولة الملوّن بالشيتات («إرسال التقييم»، «إرسال البلاغ»): نص 16 Bold ودائرة سهم 42.
class EtmamSheetPillButton extends StatelessWidget {
  const EtmamSheetPillButton({
    required this.label,
    required this.onPressed,
    super.key,
    this.color = AppColors.primary,
    this.isLoading = false,
    this.fontSize = 16,
  });

  final String label;
  final VoidCallback? onPressed;
  final Color color;
  final bool isLoading;
  final double fontSize;

  bool get _enabled => onPressed != null && !isLoading;

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: onPressed == null ? 0.45 : 1,
      duration: const Duration(milliseconds: 200),
      child: Material(
        color: color,
        borderRadius: BorderRadius.circular(29),
        child: InkWell(
          onTap: _enabled ? onPressed : null,
          borderRadius: BorderRadius.circular(29),
          child: SizedBox(
            height: 58,
            child: Padding(
              padding: const EdgeInsetsDirectional.only(start: 24, end: 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.title.copyWith(fontSize: fontSize, color: AppColors.white),
                    ),
                  ),
                  Container(
                    width: 42,
                    height: 42,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(color: AppColors.white.withValues(alpha: 0.18), shape: BoxShape.circle),
                    child: isLoading
                        ? const SizedBox.square(
                            dimension: 18,
                            child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.white),
                          )
                        : const AppIcon(AppIcons.arrowNext, size: 18, color: AppColors.white),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
