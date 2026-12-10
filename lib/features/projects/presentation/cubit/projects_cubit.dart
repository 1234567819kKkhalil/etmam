import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/core/network/paginated.dart';
import 'package:etmam/features/projects/domain/entities/projects_query.dart';
import 'package:etmam/features/projects/domain/entities/sale_project.dart';
import 'package:etmam/features/projects/presentation/cubit/projects_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// بيجيب صفحة من القائمة (من الريبو المناسب: البيع، السوم...).
typedef ProjectsLoader<T extends SaleProject> = ResultFuture<Paginated<T>> Function(ProjectsQuery query);

/// SP01 / SM01 / PV01 / SO01 · قائمة مشاريع: بحث، فلتر، ترتيب، وصفحات.
class ProjectsCubit<T extends SaleProject> extends Cubit<ProjectsState<T>> {
  ProjectsCubit(this._load, {ProjectSort sort = ProjectSort.newest}) : super(ProjectsState<T>(sort: sort));

  final ProjectsLoader<T> _load;

  /// رقم آخر طلب: ردّ قديم (بحث قبل) ما بيغطّي على الجديد.
  int _request = 0;

  Future<void> load() async {
    final request = ++_request;
    emit(state.copyWith(status: LoadStatus.loading));
    final result = await _load(_query());
    if (isClosed || request != _request) return;
    result.fold(
      (failure) => emit(state.copyWith(status: LoadStatus.failure, errorMessage: failure.message)),
      (page) => emit(
        ProjectsState<T>(
          filter: state.filter,
          search: state.search,
          sort: state.sort,
          status: LoadStatus.ready,
          items: page.items,
          page: page.page,
          hasMore: page.hasMore,
          total: page.total,
        ),
      ),
    );
  }

  /// أول تحميل بفلتر وبحث جاهزين (جاي من شاشة البحث بالرئيسية).
  Future<void> start({required ProjectsFilter filter, String search = ''}) {
    emit(state.copyWith(filter: filter, search: search.trim()));
    return load();
  }

  Future<void> search(String term) {
    final value = term.trim();
    if (value == state.search) return Future.value();
    emit(state.copyWith(search: value));
    return load();
  }

  Future<void> applyFilter(ProjectsFilter filter) {
    if (filter == state.filter) return Future.value();
    emit(state.copyWith(filter: filter));
    return load();
  }

  Future<void> sortBy(ProjectSort sort) {
    if (sort == state.sort) return Future.value();
    emit(state.copyWith(sort: sort));
    return load();
  }

  /// «مسح الفلتر» لما ما يطلع ولا مشروع.
  Future<void> reset() {
    emit(state.copyWith(filter: const ProjectsFilter(), search: ''));
    return load();
  }

  Future<void> loadMore() async {
    if (!state.hasMore || state.loadingMore || state.status != LoadStatus.ready) return;
    final request = _request;
    emit(state.copyWith(loadingMore: true));
    final result = await _load(_query().copyWith(page: state.page + 1));
    if (isClosed || request != _request) return;
    result.fold(
      (failure) => emit(state.copyWith(loadingMore: false, errorMessage: failure.message)),
      (page) => emit(
        state.copyWith(
          items: [...state.items, ...page.items],
          page: page.page,
          hasMore: page.hasMore,
          total: page.total,
          loadingMore: false,
        ),
      ),
    );
  }

  ProjectsQuery _query() => ProjectsQuery(filter: state.filter, search: state.search, sort: state.sort);
}
