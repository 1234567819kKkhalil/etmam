import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/services/media_picker.dart';
import 'package:etmam/features/auth/domain/entities/business_register_params.dart';
import 'package:etmam/features/auth/domain/repositories/auth_repository.dart';
import 'package:etmam/features/auth/presentation/business/business_flow_config.dart';
import 'package:etmam/features/auth/presentation/business/cubit/business_register_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// النصوص اللي بيكتبها المستخدم (من الـ controllers بالصفحة).
typedef BusinessTextValues = ({
  String fullName,
  String phone,
  String password,
  String companyName,
  String brandName,
  String establishedYear,
  String fleetSize,
  String pointsOfSale,
  String crNumber,
});

/// خطوات إنشاء حساب الوكالة / الموزّع / المنتجات / المصنع.
/// الفالديشن تبع كل خطوة بالصفحة (Form)، وهون التنقّل والاختيارات والإرسال.
class BusinessRegisterCubit extends Cubit<BusinessRegisterState> {
  BusinessRegisterCubit(this._repository, {required this.config, required Country initialCountry})
    : super(BusinessRegisterState(phoneCountry: initialCountry, hqCountry: initialCountry));

  final AuthRepository _repository;
  final BusinessFlowConfig config;

  BusinessStep get currentStep => config.steps[state.stepIndex];
  bool get isLastStep => state.stepIndex == config.steps.length - 1;

  // ---------- التنقّل ----------

  void nextStep() {
    if (isLastStep) return;
    emit(state.copyWith(stepIndex: state.stepIndex + 1));
  }

  /// بيرجع false إذا إحنا بأول خطوة (يعني الصفحة نفسها لازم تسكّر).
  bool previousStep() {
    if (state.stepIndex == 0) return false;
    emit(state.copyWith(stepIndex: state.stepIndex - 1));
    return true;
  }

  // ---------- الخطوة 1 ----------

  void selectRole(String roleId) => emit(state.copyWith(roleId: roleId));

  void setPhoneCountry(Country country) => emit(state.copyWith(phoneCountry: country));

  void setAvatar(String? path) => emit(state.copyWith(avatarPath: () => path));

  // ---------- الخطوة 2 ----------

  /// تغيير دولة المقر بيفضّي المدينة ومناطق التغطية.
  void setHqCountry(Country country) {
    if (country == state.hqCountry) return;
    emit(state.copyWith(hqCountry: country, hqCity: () => null, coverageIds: const {}));
  }

  void selectHqCity(String? city) => emit(state.copyWith(hqCity: () => city));

  void setSectors(List<String> ids) => emit(state.copyWith(sectorIds: List.unmodifiable(ids)));

  void setLogo(PickedFile? file) => emit(state.copyWith(logo: () => file));

  void toggleCoverage(String id) => emit(state.copyWith(coverageIds: _toggle(state.coverageIds, id)));

  void selectSupplierType(String id) => emit(state.copyWith(supplierTypeId: id));

  void toggleShipping(String id) => emit(state.copyWith(shippingIds: _toggle(state.shippingIds, id)));

  // ---------- القدرة التشغيلية ----------

  void toggleChannel(String id) => emit(state.copyWith(channelIds: _toggle(state.channelIds, id)));

  // ---------- التوثيق ----------

  void setCrFile(PickedFile? file) => emit(state.copyWith(crFile: () => file));

  void setTermsAccepted({required bool accepted}) => emit(state.copyWith(acceptedTerms: accepted));

  Future<void> submit(BusinessTextValues values, {bool skipVerification = false}) async {
    final city = state.hqCity;
    final roleId = state.roleId;
    if (state.isSubmitting || city == null || roleId == null || !state.acceptedTerms) return;

    emit(state.copyWith(status: BusinessRegisterStatus.submitting));
    final skip = skipVerification && !config.verificationRequired;
    final result = await _repository.registerBusiness(
      BusinessRegisterParams(
        kind: config.kind,
        fullName: values.fullName.trim(),
        roleId: roleId,
        phone: values.phone,
        phoneCountry: state.phoneCountry,
        password: values.password,
        avatarPath: config.hasAvatar ? state.avatarPath : null,
        companyName: values.companyName.trim(),
        brandName: config.hasBrandName ? _nullIfEmpty(values.brandName) : null,
        hqCountry: state.hqCountry,
        hqCity: city,
        sectorIds: state.sectorIds,
        logoPath: state.logo?.path,
        establishedYear: config.hasEstablishedYear ? int.tryParse(values.establishedYear) : null,
        coverageIds: config.hasCoverage ? state.coverageIds.toList() : const [],
        fleetSize: int.tryParse(values.fleetSize),
        pointsOfSale: int.tryParse(values.pointsOfSale),
        channelIds: state.channelIds.toList(),
        supplierTypeId: config.hasSupplierType ? state.supplierTypeId : null,
        shippingIds: config.hasShipping ? state.shippingIds.toList() : const [],
        skipVerification: skip,
        crNumber: skip ? null : _nullIfEmpty(values.crNumber.replaceAll(' ', '')),
        crFilePath: skip ? null : state.crFile?.path,
      ),
    );
    if (isClosed) return;
    result.fold(
      (failure) => emit(state.copyWith(status: BusinessRegisterStatus.failure, errorMessage: failure.message)),
      (challenge) => emit(state.copyWith(status: BusinessRegisterStatus.otpSent, challenge: challenge)),
    );
  }

  /// بعد ما نروح على رمز التحقق ونرجع (تغيير الرقم)، بنرجّع الحالة لتعديل.
  void resetStatus() => emit(state.copyWith(status: BusinessRegisterStatus.editing));

  static Set<String> _toggle(Set<String> set, String id) =>
      Set.unmodifiable(set.contains(id) ? ({...set}..remove(id)) : {...set, id});

  static String? _nullIfEmpty(String value) => value.trim().isEmpty ? null : value.trim();
}
