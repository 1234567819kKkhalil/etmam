import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/core/network/paginated.dart';
import 'package:etmam/features/projects/domain/entities/project_details.dart';
import 'package:etmam/features/projects/domain/entities/projects_query.dart';
import 'package:etmam/features/projects/domain/entities/sale_project.dart';

abstract interface class ProjectsRepository {
  ResultFuture<Paginated<SaleProject>> getProjects(ProjectsQuery query);

  /// عدد النتائج قبل ما يطبّق الفلتر («عرض 248 مشروع»).
  ResultFuture<int> countProjects(ProjectsFilter filter);

  ResultFuture<ProjectDetails> getProject(String id);

  ResultFuture<void> setFavorite(String id, {required bool favorite});

  ResultFuture<void> reportProject(String id, {required String reason});
}
