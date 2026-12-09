import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/financing/domain/entities/financier.dart';
import 'package:etmam/features/financing/domain/entities/financiers_query.dart';
import 'package:etmam/features/financing/domain/repositories/financing_repository.dart';
import 'package:etmam/features/financing/presentation/cubit/financing_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// F01/F02 · التمويل والحلول المالية: تبويبين، بحث، فلترة بالدولة والمدينة، وصفحات.
class FinancingCubit extends Cubit<FinancingState> {
  FinancingCubit(this._repository, {required Country initialCountry})
    : super(FinancingState(country: initialCountry));

  final FinancingRepository _repository;

  /// رقم آخر طلب لكل تبويب: ردّ قديم (بحث قبل) ما بيغطّي على الجديد.
  final Map<FinancierSegment, int> _requests = {};

  /// بيحمّل التبويبين مع بعض (عشان التبديل بينهم يكون فوري).
  Future<void> load() => Future.wait([for (final segment in FinancierSegment.values) _reload(segment)]);

  void selectSegment(FinancierSegment segment) {
    if (segment == state.segment) return;
    emit(state.copyWith(segment: segment));
  }

  Future<void> search(String term) {
    final value = term.trim();
    if (value == state.search) return Future.value();
    emit(state.copyWith(search: value));
    return load();
  }

  /// «عرض المعلنين» بنافذة الفلترة.
  Future<void> applyFilter({required Country country, String? city}) {
    if (country == state.country && city == state.city) return Future.value();
    emit(state.copyWith(country: country, city: () => city));
    return load();
  }

  /// «مسح الفلتر» لما ما يطلع ولا معلن: بيمسح البحث وبيرجع لدولة المستخدم.
  Future<void> reset(Country country) {
    emit(state.copyWith(search: '', country: country, city: () => null));
    return load();
  }

  Future<void> loadMore() async {
    final segment = state.segment;
    final list = state.listOf(segment);
    if (!list.hasMore || list.loadingMore || list.status != LoadStatus.ready) return;
    final request = _next(segment);
    emit(state.withList(segment, list.copyWith(loadingMore: true)));
    final result = await _repository.getFinanciers(_query(segment).copyWith(page: list.page + 1));
    if (isClosed || request != _requests[segment]) return;
    final current = state.listOf(segment);
    result.fold(
      (failure) => emit(state.withList(segment, current.copyWith(loadingMore: false, errorMessage: failure.message))),
      (page) => emit(
        state.withList(
          segment,
          current.copyWith(
            items: [...current.items, ...page.items],
            page: page.page,
            hasMore: page.hasMore,
            total: page.total,
            loadingMore: false,
          ),
        ),
      ),
    );
  }

  Future<void> _reload(FinancierSegment segment) async {
    final request = _next(segment);
    final previous = state.listOf(segment);
    emit(state.withList(segment, previous.copyWith(status: LoadStatus.loading)));
    final result = await _repository.getFinanciers(_query(segment));
    if (isClosed || request != _requests[segment]) return;
    result.fold(
      (failure) => emit(
        state.withList(
          segment,
          FinancierList(status: LoadStatus.failure, items: previous.items, errorMessage: failure.message),
        ),
      ),
      (page) => emit(
        state.withList(
          segment,
          FinancierList(
            status: LoadStatus.ready,
            items: page.items,
            page: page.page,
            hasMore: page.hasMore,
            total: page.total,
          ),
        ),
      ),
    );
  }

  int _next(FinancierSegment segment) => _requests[segment] = (_requests[segment] ?? 0) + 1;

  FinanciersQuery _query(FinancierSegment segment) =>
      FinanciersQuery(segment: segment, country: state.country, city: state.city, search: state.search);
}
