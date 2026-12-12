import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/utils/validators.dart';
import 'package:etmam/core/widgets/etmam_bottom_sheet.dart';
import 'package:etmam/core/widgets/etmam_pill_button.dart';
import 'package:etmam/core/widgets/etmam_text_field.dart';
import 'package:etmam/features/ads/presentation/cubit/advertiser_name_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// «شو اسمك؟» قبل أول إعلان: حقل الاسم بس. بترجع true إذا انحفظ.
Future<bool> showAdvertiserNameSheet(BuildContext context) async {
  final cubit = context.read<AdvertiserNameCubit>();
  final l10n = context.l10n;
  final saved = await showEtmamBottomSheet<bool>(
    context,
    title: l10n.advertiserNameTitle,
    subtitle: l10n.advertiserNameSubtitle,
    child: BlocProvider.value(value: cubit, child: const _AdvertiserNameForm()),
  );
  return saved ?? false;
}

class _AdvertiserNameForm extends StatefulWidget {
  const _AdvertiserNameForm();

  @override
  State<_AdvertiserNameForm> createState() => _AdvertiserNameFormState();
}

class _AdvertiserNameFormState extends State<_AdvertiserNameForm> {
  final _formKey = GlobalKey<FormState>();
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final cubit = context.read<AdvertiserNameCubit>();
    final saved = await cubit.save(_controller.text);
    if (!mounted) return;
    if (saved) {
      Navigator.of(context).pop(true);
    } else {
      context.showSnack(cubit.state.errorMessage ?? context.l10n.genericError, isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final saving = context.select<AdvertiserNameCubit, bool>((cubit) => cubit.state.isSaving);
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            EtmamTextField(
              label: l10n.fullName,
              controller: _controller,
              hint: l10n.fullNameHint,
              helper: l10n.advertiserNameHelper,
              iconAsset: AppIcons.user,
              textInputAction: TextInputAction.done,
              autofillHints: const [AutofillHints.name],
              validator: Validators.fullName,
            ),
            const SizedBox(height: 18),
            EtmamPillButton(label: l10n.continueAction, isLoading: saving, onPressed: _save),
          ],
        ),
      ),
    );
  }
}
