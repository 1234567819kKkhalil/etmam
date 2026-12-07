import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/core/network/paginated.dart';
import 'package:etmam/features/projects/data/datasources/projects_remote_data_source.dart';
import 'package:etmam/features/projects/domain/entities/project_details.dart';
import 'package:etmam/features/projects/domain/entities/projects_query.dart';
import 'package:etmam/features/projects/domain/entities/sale_project.dart';
import 'package:etmam/features/projects/domain/repositories/projects_repository.dart';

class ProjectsRepositoryImpl implements ProjectsRepository {
  ProjectsRepositoryImpl(this._remote);

  final ProjectsRemoteDataSource _remote;

  @override
  ResultFuture<Paginated<SaleProject>> getProjects(ProjectsQuery query) => safeCall(() => _remote.getProjects(query));

  @override
  ResultFuture<int> countProjects(ProjectsFilter filter) => safeCall(() => _remote.countProjects(filter));

  @override
  ResultFuture<ProjectDetails> getProject(String id) => safeCall(() => _remote.getProject(id));

  @override
  ResultFuture<void> setFavorite(String id, {required bool favorite}) =>
      safeCall(() => _remote.setFavorite(id, favorite: favorite));

  @override
  ResultFuture<void> reportProject(String id, {required String reason}) =>
      safeCall(() => _remote.reportProject(id, reason: reason));
}
