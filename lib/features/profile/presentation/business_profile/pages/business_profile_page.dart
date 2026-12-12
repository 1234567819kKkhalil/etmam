import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_sizes.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/etmam_hero_header.dart';
import 'package:etmam/core/widgets/etmam_pill_button.dart';
import 'package:etmam/features/profile/presentation/business_profile/business_flow_config.dart';
import 'package:etmam/features/profile/presentation/business_profile/business_form_controllers.dart';
import 'package:etmam/features/profile/presentation/business_profile/cubit/business_profile_cubit.dart';
import 'package:etmam/features/profile/presentation/business_profile/cubit/business_profile_state.dart';
import 'package:etmam/features/profile/presentation/business_profile/widgets/company_step.dart';
import 'package:etmam/features/profile/presentation/business_profile/widgets/operations_step.dart';
import 'package:etmam/features/profile/presentation/business_profile/widgets/person_step.dart';
import 'package:etmam/features/profile/presentation/business_profile/widgets/verification_step.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// توثيق الحساب ← بيانات الحساب التجاري: وكالة / موزّع / منتجات / مصنع (فيجما A02 → A04).
/// الحساب انعمل برقم الجوال ورمز التحقق، وهون بيكمّل بياناته. بترجع حالة التوثيق بعد الإرسال.
/// صفحة وحدة بتعرض الخطوة الحالية حسب [BusinessFlowConfig]، والانتقال Dissolve 0.25s مثل فيجما.
class BusinessProfilePage extends StatefulWidget {
  const BusinessProfilePage({super.key});

  @override
  State<BusinessProfilePage> createState() => _BusinessProfilePageState();
}

class _BusinessProfilePageState extends State<BusinessProfilePage> {
  final _controllers = BusinessFormControllers();
  final _scrollController = ScrollController();

  /// Form واحد حوالين الخطوة الحالية: الخطوات القديمة بتنشال، فـ validate بيفحص بس الحالية.
  final _formKey = GlobalKey<FormState>();

  static const _transition = Duration(milliseconds: 250);

  @override
  void dispose() {
    _controllers.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  bool _validateCurrent() => _formKey.currentState?.validate() ?? false;

  Future<void> _onPrimary({bool skipVerification = false}) async {
    final cubit = context.read<BusinessProfileCubit>();
    // «تخطّي التوثيق» ما بيفحص حقول السجل التجاري
    if (!skipVerification && !_validateCurrent()) return;
    FocusScope.of(context).unfocus();
    if (cubit.isLastStep) {
      await cubit.submit(_controllers.values, skipVerification: skipVerification);
    } else {
      cubit.nextStep();
    }
  }

  void _onBack() {
    if (!context.read<BusinessProfileCubit>().previousStep()) context.pop();
  }

  Widget _stepBody(BusinessStep step, int number) => switch (step) {
    BusinessStep.person => PersonStep(number: number, controllers: _controllers),
    BusinessStep.company => CompanyStep(number: number, controllers: _controllers),
    BusinessStep.operations => OperationsStep(number: number, controllers: _controllers),
    BusinessStep.verification => VerificationStep(number: number, controllers: _controllers),
  };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<BusinessProfileCubit>();
    final config = cubit.config;

    return BlocConsumer<BusinessProfileCubit, BusinessProfileState>(
      listenWhen: (previous, current) =>
          previous.status != current.status || previous.stepIndex != current.stepIndex,
      listener: (context, state) {
        if (state.status == BusinessProfileStatus.submitted) {
          context
            ..showSnack(l10n.businessProfileSent)
            ..pop(state.verification);
          return;
        } else if (state.status == BusinessProfileStatus.failure) {
          context.showSnack(state.errorMessage ?? l10n.genericError, isError: true);
        }
        if (_scrollController.hasClients) {
          _scrollController.animateTo(0, duration: _transition, curve: Curves.easeOut);
        }
      },
      builder: (context, state) {
        final step = config.steps[state.stepIndex];
        final total = config.steps.length;
        final isLast = cubit.isLastStep;
        final primaryLabel = isLast
            ? config.submitLabel(l10n)
            : l10n.nextTo(config.stepTitle(config.steps[state.stepIndex + 1], l10n));

        return PopScope(
          canPop: state.stepIndex == 0,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) cubit.previousStep();
          },
          child: AnnotatedRegion<SystemUiOverlayStyle>(
            value: SystemUiOverlayStyle.light,
            child: Scaffold(
              backgroundColor: AppColors.scaffold,
              body: SingleChildScrollView(
                controller: _scrollController,
                keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                child: Column(
                  children: [
                    EtmamHeroHeader(
                      title: config.title(l10n),
                      subtitle: l10n.stepProgress(state.stepIndex + 1, total, config.stepTitle(step, l10n)),
                      progress: (state.stepIndex + 1) / total,
                      onBack: _onBack,
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(AppSizes.screenPadding, 14, AppSizes.screenPadding, 24),
                      child: Form(
                        key: _formKey,
                        child: AnimatedSwitcher(
                          duration: _transition,
                          switchInCurve: Curves.easeOut,
                          switchOutCurve: Curves.easeOut,
                          layoutBuilder: (current, previous) => Stack(children: [...previous, ?current]),
                          child: AutofillGroup(
                            key: ValueKey(state.stepIndex),
                            child: _stepBody(step, state.stepIndex + 1),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              bottomNavigationBar: SafeArea(
                minimum: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(AppSizes.screenPadding, 8, AppSizes.screenPadding, 4),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      EtmamPillButton(label: primaryLabel, isLoading: state.isSubmitting, onPressed: _onPrimary),
                      if (isLast && !config.verificationRequired)
                        TextButton(
                          onPressed: state.isSubmitting ? null : () => _onPrimary(skipVerification: true),
                          child: Text(
                            l10n.skipVerification,
                            style: AppTextStyles.bodySm.copyWith(color: AppColors.textSecondary),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
