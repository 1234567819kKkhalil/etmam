import 'package:equatable/equatable.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/ads/domain/entities/business_ad.dart';
import 'package:etmam/features/ads/domain/entities/business_ad_draft.dart';
import 'package:etmam/features/ads/domain/repositories/business_ads_repository.dart';
import 'package:etmam/features/agencies/domain/entities/agency.dart';
import 'package:etmam/features/agencies/domain/entities/distributor.dart';
import 'package:etmam/features/agencies/domain/entities/trade_category.dart';
import 'package:etmam/features/auth/domain/entities/account_type.dart';
import 'package:etmam/features/industries/domain/entities/industry.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

final class BusinessAdFormState extends Equatable {
  const BusinessAdFormState({required this.draft, this.submitting = false, this.saving = false, this.errorMessage});

  final BusinessAdDraft draft;
  final bool submitting;
  final bool saving;
  final String? errorMessage;

  bool get busy => submitting || saving;

  BusinessAdFormState copyWith({BusinessAdDraft? draft, bool? submitting, bool? saving, String? errorMessage}) {
    return BusinessAdFormState(
      draft: draft ?? this.draft,
      submitting: submitting ?? this.submitting,
      saving: saving ?? this.saving,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [draft, submitting, saving, errorMessage];
}

/// AD-AG / AD-DS / AD-PR / AD-FC · بيانات إعلان الحساب التجاري.
/// «اسم المؤسسة أو الشركة» بيبدأ من بيانات الحساب (`company`).
class BusinessAdFormCubit extends Cubit<BusinessAdFormState> {
  BusinessAdFormCubit(this._repository, {required BusinessKind kind, String company = '', Country? country})
    : super(
        BusinessAdFormState(
          draft: BusinessAdDraft(kind: kind, company: company, country: country ?? Country.saudi),
        ),
      );

  final BusinessAdsRepository _repository;

  BusinessAdDraft get _draft => state.draft;

  void _update(BusinessAdDraft draft) => emit(state.copyWith(draft: draft));

  void addPhotos(List<String> paths) {
    final room = BusinessAdDraft.maxPhotos - _draft.photos.length;
    if (room <= 0) return;
    _update(_draft.copyWith(photos: [..._draft.photos, ...paths.take(room)]));
  }

  void removePhoto(String path) =>
      _update(_draft.copyWith(photos: _draft.photos.where((item) => item != path).toList()));

  void setName(String value) => _update(_draft.copyWith(name: value));

  void setCompany(String value) => _update(_draft.copyWith(company: value));

  void setDescription(String value) => _update(_draft.copyWith(description: value));

  /// الدولة الجديدة بتمسح المدينة والمناطق (قوائمها بتختلف).
  void setCountry(Country country) {
    if (country == _draft.country) return;
    _update(_draft.copyWith(country: country, clearCity: true, regions: const []));
  }

  void setCity(String city) => _update(_draft.copyWith(city: city));

  void setCategory(TradeCategory category) => _update(_draft.copyWith(category: category));

  void setAgencyType(AgencyType type) => _update(_draft.copyWith(agencyType: type));

  void setCoverage(String value) => _update(_draft.copyWith(coverage: value));

  void setCapital(num? value) => _update(_draft.copyWith(capital: value, clearCapital: value == null));

  void setNegotiable({required bool value}) => _update(_draft.copyWith(negotiable: value));

  void setDistributionType(DistributionType type) => _update(_draft.copyWith(distributionType: type));

  void toggleRegion(String region) {
    final regions = _draft.regions;
    _update(
      _draft.copyWith(
        regions: regions.contains(region) ? regions.where((item) => item != region).toList() : [...regions, region],
      ),
    );
  }

  void setFleet(int? value) => _update(_draft.copyWith(fleet: value, clearFleet: value == null));

  void setSalesPoints(int? value) => _update(_draft.copyWith(salesPoints: value, clearSalesPoints: value == null));

  void setFoundedYear(int year) => _update(_draft.copyWith(foundedYear: year));

  void setIndustry(Industry industry) => _update(_draft.copyWith(industry: industry));

  void setSells(String value) => _update(_draft.copyWith(sells: value));

  void setLeadTime(String value) => _update(_draft.copyWith(leadTime: value));

  /// «متابعة للمراجعة». بيرجع الإعلان، أو null إذا فشل (الرسالة بـ errorMessage).
  Future<BusinessAd?> submit() async {
    if (state.busy) return null;
    emit(state.copyWith(submitting: true));
    final result = await _repository.submit(_draft);
    if (isClosed) return result.toNullable();
    return result.fold<BusinessAd?>(
      (failure) {
        emit(state.copyWith(submitting: false, errorMessage: failure.message));
        return null;
      },
      (ad) {
        emit(state.copyWith(submitting: false));
        return ad;
      },
    );
  }

  /// «حفظ كمسودة».
  Future<bool> saveDraft() async {
    if (state.busy) return false;
    emit(state.copyWith(saving: true));
    final result = await _repository.saveDraft(_draft);
    if (isClosed) return result.isRight();
    final error = result.fold((failure) => failure.message, (_) => null);
    emit(state.copyWith(saving: false, errorMessage: error));
    return error == null;
  }
}
