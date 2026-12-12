import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/features/home/domain/entities/listings_query.dart';
import 'package:etmam/features/projects/domain/entities/project_category.dart';
import 'package:etmam/features/projects/domain/entities/projects_query.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

final class ProjectsFilterState extends Equatable {
  const ProjectsFilterState({required this.filter, this.count, this.counting = true});

  /// الفلتر اللي عم يتعدّل (ما بيتطبّق إلا بـ «عرض النتائج»).
  final ProjectsFilter filter;

  /// «عرض 248 مشروع». null = لسا ما وصل الرقم.
  final int? count;
  final bool counting;

  ProjectsFilterState copyWith({ProjectsFilter? filter, int? Function()? count, bool? counting}) =>
      ProjectsFilterState(
        filter: filter ?? this.filter,
        count: count != null ? count() : this.count,
        counting: counting ?? this.counting,
      );

  @override
  List<Object?> get props => [filter, count, counting];
}

/// بيعدّ نتائج الفلتر قبل ما يتطبّق (من الريبو المناسب: البيع، السوم...).
typedef ProjectsCounter = ResultFuture<int> Function(ProjectsFilter filter);

/// SP02 / SM02 · الفلتر: كل تغيير بيحدّث عدد النتائج (بعد 300ms من آخر لمسة).
class ProjectsFilterCubit extends Cubit<ProjectsFilterState> {
  ProjectsFilterCubit(this._count, {required ProjectsFilter initial, required this.defaultCountry})
    : super(ProjectsFilterState(filter: initial));

  final ProjectsCounter _count;

  /// دولة المستخدم: عملة سقف السعر إذا ما اختار دولة.
  final Country defaultCountry;

  Timer? _debounce;
  int _request = 0;

  static const Duration _debounceDelay = Duration(milliseconds: 300);

  /// عملة سقف السعر = الدولة المختارة، وإلا دولة المستخدم.
  Country get currency => state.filter.country ?? defaultCountry;

  Future<void> refreshCount() async {
    final request = ++_request;
    emit(state.copyWith(counting: true));
    final result = await _count(state.filter);
    if (isClosed || request != _request) return;
    result.fold(
      (_) => emit(state.copyWith(counting: false)),
      (count) => emit(state.copyWith(count: () => count, counting: false)),
    );
  }

  /// «الكل» بيمسح الاختيار، وأي قسم تاني بينضاف أو بينشال.
  /// القسم الرئيسي والفرعي ما بيجتمعوا: الفرعي بيضيّق («اللوحات المميزة» بس)، والرئيسي بيرجّع كل القسم،
  /// وشيل الرئيسي بيشيل الفرعي تبعه كمان.
  void toggleCategory(ProjectCategory? category) {
    final current = state.filter.categories;
    final Set<ProjectCategory> next;
    if (category == null) {
      next = {};
    } else if (current.contains(category)) {
      next = {...current}
        ..remove(category)
        ..removeAll(category.subcategories);
    } else {
      next = {...current, category}
        ..removeAll(category.subcategories)
        ..remove(category.parent);
    }
    _update(state.filter.copyWith(categories: next));
  }

  void selectCountry(Country country) {
    final filter = state.filter;
    final selected = filter.country == country ? null : country;
    final cap = filter.maxPrice;
    final newCurrency = selected ?? defaultCountry;
    _update(
      filter.copyWith(
        country: () => selected,
        // مدن الدولة القديمة ما إلها معنى
        city: () => null,
        // الأرقام بتختلف بين الريال والدينار، فبنرجع لأقرب اقتراح بالعملة الجديدة
        maxPrice: () => cap == null || cap.country == newCurrency
            ? cap
            : PriceCap(amount: PriceCap.quickPicksFor(newCurrency)[1], country: newCurrency),
      ),
    );
  }

  void selectCity(String? city) => _update(state.filter.copyWith(city: () => city));

  /// تشغيل/إطفاء سقف السعر. أول مرة بيبدأ بـ «أقل من 10 آلاف».
  void togglePriceCap({required bool enabled}) => _update(
    state.filter.copyWith(
      maxPrice: () => enabled ? PriceCap(amount: PriceCap.quickPicksFor(currency)[1], country: currency) : null,
    ),
  );

  void setPriceCap(PriceCap? cap) => _update(state.filter.copyWith(maxPrice: () => cap));

  void setVerifiedOnly({required bool value}) => _update(state.filter.copyWith(verifiedOnly: value));

  void setEndingSoon({required bool value}) => _update(state.filter.copyWith(endingSoon: value));

  /// «مسح الكل».
  void clear() => _update(const ProjectsFilter());

  void _update(ProjectsFilter filter) {
    if (filter == state.filter) return;
    emit(state.copyWith(filter: filter, counting: true));
    _debounce?.cancel();
    _debounce = Timer(_debounceDelay, () => unawaited(refreshCount()));
  }

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }
}
