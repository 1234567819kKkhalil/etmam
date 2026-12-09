import 'package:equatable/equatable.dart';
import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/constants/cities.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/ads/domain/entities/ad_draft.dart';
import 'package:etmam/features/ads/domain/entities/ad_form_spec.dart';
import 'package:etmam/features/ads/domain/repositories/add_ad_repository.dart';
import 'package:etmam/features/projects/domain/entities/project_category.dart';
import 'package:etmam/features/projects/domain/entities/project_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

final class AddAdFormState extends Equatable {
  const AddAdFormState({
    required this.target,
    this.status = LoadStatus.loading,
    this.categorySpec,
    this.rentSpec,
    this.draft,
    this.customOptions = const [],
    this.submitting = false,
    this.saving = false,
    this.errorMessage,
  });

  final AdTarget target;
  final LoadStatus status;
  final CategoryFormSpec? categorySpec;
  final RentFormSpec? rentSpec;
  final AdDraft? draft;

  /// شيبس زادها البائع بـ«أضف عنصر» / «أضف ميزة».
  final List<String> customOptions;
  final bool submitting;
  final bool saving;
  final String? errorMessage;

  bool get busy => submitting || saving;

  /// كل شيبس «يشمل البيع» أو «المرافق والمزايا».
  List<String> get options => [...?categorySpec?.includes, ...?rentSpec?.amenities, ...customOptions];

  AddAdFormState copyWith({
    AdTarget? target,
    LoadStatus? status,
    CategoryFormSpec? categorySpec,
    RentFormSpec? rentSpec,
    AdDraft? draft,
    List<String>? customOptions,
    bool? submitting,
    bool? saving,
    String? errorMessage,
  }) {
    return AddAdFormState(
      target: target ?? this.target,
      status: status ?? this.status,
      categorySpec: categorySpec ?? this.categorySpec,
      rentSpec: rentSpec ?? this.rentSpec,
      draft: draft ?? this.draft,
      customOptions: customOptions ?? this.customOptions,
      submitting: submitting ?? this.submitting,
      saving: saving ?? this.saving,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    target,
    status,
    categorySpec,
    rentSpec,
    draft,
    customOptions,
    submitting,
    saving,
    errorMessage,
  ];
}

/// شاشة بيانات الإعلان (AD-BS / AS / AP / AR): بتجيب خانات القسم، بتمسك كل اللي بيعبّيه البائع،
/// وبتبعته للمراجعة أو بتحفظه كمسودة.
class AddAdFormCubit extends Cubit<AddAdFormState> {
  AddAdFormCubit(this._repository, AdTarget target, {DateTime Function()? clock})
    : _clock = clock ?? DateTime.now,
      super(AddAdFormState(target: target));

  final AddAdRepository _repository;
  final DateTime Function() _clock;

  AdDraft get _draft => state.draft!;

  Future<void> load() async {
    emit(state.copyWith(status: LoadStatus.loading));
    final target = state.target;
    if (target.rentType case final type?) {
      final result = await _repository.getRentSpec(type);
      if (isClosed) return;
      result.fold(
        (failure) => emit(state.copyWith(status: LoadStatus.failure, errorMessage: failure.message)),
        (spec) => emit(state.copyWith(status: LoadStatus.ready, rentSpec: spec, draft: _rentDraft(spec))),
      );
      return;
    }
    final result = await _repository.getCategorySpec(target.category!);
    if (isClosed) return;
    result.fold(
      (failure) => emit(state.copyWith(status: LoadStatus.failure, errorMessage: failure.message)),
      (spec) => emit(state.copyWith(status: LoadStatus.ready, categorySpec: spec, draft: _projectDraft(spec))),
    );
  }

  /// «القسم» بالمشروع الخاص: الأمثلة بتتغيّر، واللي انكتب بيضل.
  Future<void> changeCategory(ProjectCategory category) async {
    final target = state.target;
    if (target.category == category || target.rentType != null) return;
    final next = AdTarget.project(target.type, category);
    final result = await _repository.getCategorySpec(category);
    if (isClosed) return;
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (spec) => emit(
        state.copyWith(
          target: next,
          categorySpec: spec,
          draft: state.draft?.copyWith(target: next, includes: spec.defaultIncludes) ?? _projectDraft(spec),
        ),
      ),
    );
  }

  String? _city(Country country, String? city) => country.cities.contains(city) ? city : null;

  AdDraft _projectDraft(CategoryFormSpec spec) {
    final start = _roundedNow();
    return AdDraft(
      target: state.target,
      country: spec.country,
      city: _city(spec.country, spec.city),
      includes: spec.defaultIncludes,
      licenses: [
        for (final key in AdLicenseKey.all) AdLicense(key: key, active: key != AdLicenseKey.health),
      ],
      auctionStartsAt: start,
      auctionEndsAt: start.add(AuctionDuration.threeDays.duration),
    );
  }

  AdDraft _rentDraft(RentFormSpec spec) => AdDraft(
    target: state.target,
    country: spec.country,
    city: _city(spec.country, spec.city),
    includes: spec.defaultAmenities,
    periods: spec.defaultPeriods,
  );

  /// الساعة الجاية تماماً (9:00 م بدل 8:42 م).
  DateTime _roundedNow() {
    final now = _clock();
    return DateTime(now.year, now.month, now.day, now.hour + 1);
  }

  void _update(AdDraft Function(AdDraft draft) change) {
    if (state.draft == null) return;
    emit(state.copyWith(draft: change(_draft)));
  }

  void setText(String key, String value) => _update((draft) => draft.copyWith(texts: {...draft.texts, key: value}));

  void setCountry(Country country) {
    if (country == _draft.country) return;
    _update((draft) => draft.copyWith(country: country, city: () => null));
  }

  void setCity(String city) => _update((draft) => draft.copyWith(city: () => city));

  void addPhotos(List<String> paths, {required int max}) => _update(
    (draft) => draft.copyWith(photos: [...draft.photos, ...paths].take(max).toList()),
  );

  void removePhoto(String path) =>
      _update((draft) => draft.copyWith(photos: [...draft.photos]..remove(path)));

  /// سحب الصور لترتيبها: أول صورة هي الغلاف.
  void movePhoto(int from, int to) => _update((draft) {
    final photos = [...draft.photos];
    final photo = photos.removeAt(from);
    photos.insert(to.clamp(0, photos.length), photo);
    return draft.copyWith(photos: photos);
  });

  void setNegotiable({required bool value}) => _update((draft) => draft.copyWith(negotiable: value));

  void setShare(int percent) => _update((draft) => draft.copyWith(sharePercent: percent.clamp(1, 100)));

  void setStage(ProjectStage stage) => _update((draft) => draft.copyWith(stage: stage));

  void setOwnership(PropertyOwnership ownership) => _update((draft) => draft.copyWith(ownership: ownership));

  void setDeedAvailable({required bool value}) => _update((draft) => draft.copyWith(deedAvailable: value));

  void setLeaseEnd(DateTime date) => _update((draft) => draft.copyWith(leaseEndsAt: () => date));

  void toggleOption(String option) => _update((draft) {
    final includes = {...draft.includes};
    if (!includes.remove(option)) includes.add(option);
    return draft.copyWith(includes: includes);
  });

  /// «أضف عنصر»: بينزاد للشيبس ومختار.
  void addCustomOption(String option) {
    final value = option.trim();
    if (value.isEmpty || state.draft == null) return;
    if (!state.options.contains(value)) emit(state.copyWith(customOptions: [...state.customOptions, value]));
    _update((draft) => draft.copyWith(includes: {...draft.includes, value}));
  }

  void toggleLicense(String key, {required bool active}) => _update(
    (draft) => draft.copyWith(
      licenses: [
        for (final license in draft.licenses)
          if (license.key == key) AdLicense(key: key, active: active, expiresAt: license.expiresAt) else license,
      ],
    ),
  );

  void setLicenseExpiry(String key, DateTime date) => _update(
    (draft) => draft.copyWith(
      licenses: [
        for (final license in draft.licenses)
          if (license.key == key) AdLicense(key: key, expiresAt: date) else license,
      ],
    ),
  );

  void addDocument(String path) => _update((draft) => draft.copyWith(documents: [...draft.documents, path]));

  void removeDocument(String path) =>
      _update((draft) => draft.copyWith(documents: [...draft.documents]..remove(path)));

  /// «مدة السوم»: النهاية بتمشي مع البداية.
  void setAuctionDuration(AuctionDuration duration) => _update((draft) {
    final start = draft.auctionStartsAt ?? _roundedNow();
    return draft.copyWith(auctionDuration: duration, auctionEndsAt: () => start.add(duration.duration));
  });

  void setAuctionStart(DateTime start) => _update(
    (draft) => draft.copyWith(
      auctionStartsAt: () => start,
      auctionEndsAt: () => start.add(draft.auctionDuration.duration),
    ),
  );

  /// «بينتهي» من شيت «متى بينتهي السوم؟».
  void setAuctionEnd(DateTime end) => _update((draft) => draft.copyWith(auctionEndsAt: () => end));

  void setContactChat({required bool value}) => _update((draft) => draft.copyWith(contactChat: value));

  void setContactWhatsapp({required bool value}) => _update((draft) => draft.copyWith(contactWhatsapp: value));

  void setCover(String? path) => _update((draft) => draft.copyWith(coverPhoto: () => path));

  void setAvailableNow({required bool value}) => _update((draft) => draft.copyWith(availableNow: value));

  void setAvailableFrom(DateTime date) =>
      _update((draft) => draft.copyWith(availableNow: false, availableFrom: () => date));

  void togglePeriod(RentPeriod period) => _update((draft) {
    final periods = {...draft.periods};
    if (!periods.remove(period)) periods.add(period);
    return draft.copyWith(periods: periods);
  });

  /// «متابعة للمراجعة». بيرجع الإعلان أو null إذا فشل (الرسالة بـ errorMessage).
  Future<SubmittedAd?> submit() async {
    final draft = state.draft;
    if (draft == null || state.busy) return null;
    emit(state.copyWith(submitting: true));
    final result = await _repository.submit(draft);
    if (isClosed) return null;
    return result.fold<SubmittedAd?>(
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
    final draft = state.draft;
    if (draft == null || state.busy) return false;
    emit(state.copyWith(saving: true));
    final result = await _repository.saveDraft(draft);
    if (isClosed) return false;
    return result.fold<bool>(
      (failure) {
        emit(state.copyWith(saving: false, errorMessage: failure.message));
        return false;
      },
      (_) {
        emit(state.copyWith(saving: false));
        return true;
      },
    );
  }
}
