import 'package:equatable/equatable.dart';
import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/features/projects/domain/entities/projects_query.dart';
import 'package:etmam/features/projects/domain/entities/sale_project.dart';

/// حالة قائمة مشاريع (بيع، سوم، خاصة، مباعة): نفس الفلتر والبحث والصفحات.
final class ProjectsState<T extends SaleProject> extends Equatable {
  const ProjectsState({
    this.filter = const ProjectsFilter(),
    this.search = '',
    this.sort = ProjectSort.newest,
    this.status = LoadStatus.loading,
    this.items = const [],
    this.page = 0,
    this.hasMore = false,
    this.total,
    this.loadingMore = false,
    this.errorMessage,
  });

  final ProjectsFilter filter;
  final String search;
  final ProjectSort sort;

  final LoadStatus status;
  final List<T> items;
  final int page;
  final bool hasMore;
  final int? total;
  final bool loadingMore;
  final String? errorMessage;

  /// «1,248 مشروع»: من السيرفر، أو عدد اللي وصل.
  int get count => total ?? items.length;

  bool get isFirstLoad => status == LoadStatus.loading && items.isEmpty;

  ProjectsState<T> copyWith({
    ProjectsFilter? filter,
    String? search,
    ProjectSort? sort,
    LoadStatus? status,
    List<T>? items,
    int? page,
    bool? hasMore,
    int? total,
    bool? loadingMore,
    String? errorMessage,
  }) {
    return ProjectsState<T>(
      filter: filter ?? this.filter,
      search: search ?? this.search,
      sort: sort ?? this.sort,
      status: status ?? this.status,
      items: items ?? this.items,
      page: page ?? this.page,
      hasMore: hasMore ?? this.hasMore,
      total: total ?? this.total,
      loadingMore: loadingMore ?? this.loadingMore,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [filter, search, sort, status, items, page, hasMore, total, loadingMore, errorMessage];
}
