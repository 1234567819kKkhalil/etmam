import 'package:dio/dio.dart';
import 'package:etmam/core/network/api_endpoints.dart';
import 'package:etmam/core/network/paginated.dart';
import 'package:etmam/features/projects/data/models/project_models.dart';
import 'package:etmam/features/projects/domain/entities/project_details.dart';
import 'package:etmam/features/projects/domain/entities/projects_query.dart';
import 'package:etmam/features/projects/domain/entities/sale_project.dart';

abstract interface class ProjectsRemoteDataSource {
  Future<Paginated<SaleProject>> getProjects(ProjectsQuery query);

  Future<int> countProjects(ProjectsFilter filter);

  Future<ProjectDetails> getProject(String id);

  Future<void> setFavorite(String id, {required bool favorite});

  Future<void> reportProject(String id, {required String reason});
}

class ProjectsRemoteDataSourceImpl implements ProjectsRemoteDataSource {
  /// [basePath]: `/projects` للبيع، `/private-projects` للخاصة، `/sold-projects` للمباعة (نفس شكل الردّ).
  ProjectsRemoteDataSourceImpl(this._dio, {this.basePath = ApiEndpoints.projects});

  final Dio _dio;
  final String basePath;

  @override
  Future<Paginated<SaleProject>> getProjects(ProjectsQuery query) async {
    final response = await _dio.get<Map<String, dynamic>>(
      basePath,
      queryParameters: {
        ...filterParams(query.filter),
        'sort': query.sort.apiValue,
        'page': query.page,
        'per_page': query.perPage,
        if (query.search.trim().isNotEmpty) 'q': query.search.trim(),
      },
    );
    return Paginated.fromJson(response.data ?? const {}, SaleProjectModel.fromJson);
  }

  /// نفس القائمة بصفحة من عنصر واحد، وبناخد `meta.total`.
  @override
  Future<int> countProjects(ProjectsFilter filter) async {
    final page = await getProjects(ProjectsQuery(filter: filter, perPage: 1));
    return page.total ?? page.items.length;
  }

  @override
  Future<ProjectDetails> getProject(String id) async {
    final response = await _dio.get<Map<String, dynamic>>('$basePath/$id');
    final data = response.data ?? const <String, dynamic>{};
    return ProjectDetailsModel.fromJson(data['data'] as Map<String, dynamic>? ?? data);
  }

  @override
  Future<void> setFavorite(String id, {required bool favorite}) async {
    final path = '$basePath/$id/favorite';
    await (favorite ? _dio.post<void>(path) : _dio.delete<void>(path));
  }

  @override
  Future<void> reportProject(String id, {required String reason}) async {
    await _dio.post<void>('$basePath/$id/report', data: {'reason': reason});
  }

  /// باراميترات الفلتر (بيستعملها السوم والخاصة والمباعة كمان).
  static Map<String, dynamic> filterParams(ProjectsFilter filter) => {
    'country': ?filter.country?.code,
    if (!filter.allCategories) 'categories': filter.categories.map((category) => category.apiValue).join(','),
    'city': ?filter.city,
    'max_price': ?filter.maxPrice?.amount,
    'currency': ?filter.maxPrice?.country.currencyCode,
    if (filter.verifiedOnly) 'verified': 1,
    if (filter.endingSoon) 'ending_soon': 1,
  };
}
