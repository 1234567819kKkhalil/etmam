import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/cities.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/di/injection.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/services/media_picker.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_sizes.dart';
import 'package:etmam/core/utils/validators.dart';
import 'package:etmam/core/widgets/etmam_dropdown_field.dart';
import 'package:etmam/core/widgets/etmam_hero_header.dart';
import 'package:etmam/core/widgets/etmam_note_box.dart';
import 'package:etmam/core/widgets/etmam_phone_field.dart';
import 'package:etmam/core/widgets/etmam_pill_button.dart';
import 'package:etmam/core/widgets/etmam_terms_checkbox.dart';
import 'package:etmam/core/widgets/etmam_text_field.dart';
import 'package:etmam/features/auth/presentation/cubit/register_cubit.dart';
import 'package:etmam/features/auth/presentation/cubit/register_state.dart';
import 'package:etmam/features/auth/presentation/pages/account_ready_page.dart';
import 'package:etmam/features/auth/presentation/widgets/auth_footer_link.dart';
import 'package:etmam/features/auth/presentation/widgets/avatar_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// إنشاء حساب بائع / مشتري (فيجما 59:2 فاضي، 58:57 معبّى).
/// زر «إنشاء الحساب» معطّل لحد ما تتعبّى الحقول الأساسية وتنعلّم الشروط.
class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _bioController = TextEditingController();
  late final Listenable _requiredFields = Listenable.merge([
    _nameController,
    _phoneController,
    _passwordController,
  ]);

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  Future<void> _pickAvatar() async {
    final file = await getIt<MediaPicker>().pickImage();
    if (file != null && mounted) context.read<RegisterCubit>().setAvatar(file.path);
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();
    await context.read<RegisterCubit>().submit(
      fullName: _nameController.text,
      phone: _phoneController.text,
      password: _passwordController.text,
      bio: _bioController.text,
    );
  }

  bool _canSubmit(RegisterState state) =>
      _nameController.text.trim().isNotEmpty &&
      _phoneController.text.isNotEmpty &&
      _passwordController.text.isNotEmpty &&
      state.city != null &&
      state.acceptedTerms;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.scaffold,
        body: BlocConsumer<RegisterCubit, RegisterState>(
          listenWhen: (previous, current) => previous.status != current.status,
          listener: (context, state) {
            if (state.status == RegisterStatus.success) {
              context.go(
                AppRoutes.accountReady,
                extra: AccountReadyArgs(
                  title: l10n.registerSuccessTitle,
                  body: l10n.registerSuccessBody(state.user?.name.split(' ').first ?? ''),
                ),
              );
            } else if (state.status == RegisterStatus.failure) {
              context.showSnack(state.errorMessage ?? l10n.genericError, isError: true);
            }
          },
          builder: (context, state) {
            final cubit = context.read<RegisterCubit>();
            return SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: Column(
                children: [
                  EtmamHeroHeader(title: l10n.registerTitle, subtitle: l10n.registerSubtitle),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSizes.screenPadding,
                      14,
                      AppSizes.screenPadding,
                      AppSizes.lg,
                    ),
                    child: AutofillGroup(
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            AvatarPicker(
                              imagePath: state.avatarPath,
                              title: state.avatarPath == null ? l10n.addPhoto : l10n.changePhoto,
                              hint: l10n.photoHint,
                              onTap: _pickAvatar,
                            ),
                            const SizedBox(height: 20),
                            EtmamTextField(
                              label: l10n.fullName,
                              controller: _nameController,
                              hint: l10n.fullNameHint,
                              iconAsset: AppIcons.user,
                              textInputAction: TextInputAction.next,
                              autofillHints: const [AutofillHints.name],
                              validator: Validators.fullName,
                            ),
                            const SizedBox(height: 14),
                            EtmamPhoneField(
                              label: l10n.phone,
                              controller: _phoneController,
                              country: state.country,
                              onCountryChanged: cubit.selectCountry,
                            ),
                            const SizedBox(height: 14),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: EtmamDropdownField<Country>(
                                    label: l10n.country,
                                    value: state.country,
                                    hint: l10n.selectCountry,
                                    items: Country.values,
                                    itemLabel: (country) => country.nameAr,
                                    onChanged: (country) {
                                      if (country != null) cubit.selectCountry(country);
                                    },
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: EtmamDropdownField<String>(
                                    label: l10n.city,
                                    value: state.city,
                                    hint: l10n.choose,
                                    items: state.country.cities,
                                    itemLabel: (city) => city,
                                    onChanged: cubit.selectCity,
                                    validator: Validators.requiredSelection(l10n.cityRequired),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            EtmamTextField(
                              label: l10n.password,
                              controller: _passwordController,
                              hint: l10n.passwordHint,
                              iconAsset: AppIcons.lock,
                              isPassword: true,
                              textInputAction: TextInputAction.next,
                              autofillHints: const [AutofillHints.newPassword],
                              validator: Validators.newPassword,
                            ),
                            const SizedBox(height: 14),
                            EtmamTextField(
                              label: l10n.bio,
                              controller: _bioController,
                              hint: l10n.bioHint,
                              maxLines: 3,
                              maxLength: 200,
                            ),
                            // المسافات من فيجما 58:57: 14 بين العناصر، 16 قبل الرابط، 34 قبل الزر
                            const SizedBox(height: 14),
                            EtmamTermsCheckbox(
                              value: state.acceptedTerms,
                              onChanged: (accepted) => cubit.setTermsAccepted(accepted: accepted),
                            ),
                            const SizedBox(height: 14),
                            EtmamNoteBox(l10n.registerLaterNote),
                            const SizedBox(height: 16),
                            const HaveAccountLink(),
                            const SizedBox(height: 34),
                            ListenableBuilder(
                              listenable: _requiredFields,
                              builder: (context, _) => EtmamPillButton(
                                label: l10n.createAccountAction,
                                isLoading: state.isSubmitting,
                                onPressed: _canSubmit(state) ? _submit : null,
                              ),
                            ),
                            SizedBox(height: MediaQuery.paddingOf(context).bottom),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
