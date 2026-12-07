import 'package:equatable/equatable.dart';
import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/features/projects/domain/entities/project_details.dart';
import 'package:etmam/features/projects/domain/entities/sale_project.dart';
import 'package:etmam/features/projects/domain/repositories/projects_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

final class ProjectDetailsState extends Equatable {
  const ProjectDetailsState({
    this.status = LoadStatus.loading,
    this.preview,
    this.details,
    this.favorite = false,
    this.errorMessage,
  });

  final LoadStatus status;

  /// الكرت اللي انضغط (الصورة والعنوان بيطلعوا فوراً لحد ما توصل التفاصيل).
  final SaleProject? preview;
  final ProjectDetails? details;
  final bool favorite;
  final String? errorMessage;

  ProjectDetailsState copyWith({
    LoadStatus? status,
    ProjectDetails? details,
    bool? favorite,
    String? errorMessage,
  }) {
    return ProjectDetailsState(
      status: status ?? this.status,
      preview: preview,
      details: details ?? this.details,
      favorite: favorite ?? this.favorite,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, preview, details, favorite, errorMessage];
}

/// D01–D31 · تفاصيل الإعلان (نفس الصفحة لكل الأقسام، الداتا هي اللي بتختلف).
class ProjectDetailsCubit extends Cubit<ProjectDetailsState> {
  ProjectDetailsCubit(this._repository, {required this.id, SaleProject? preview})
    : super(ProjectDetailsState(preview: preview));

  final ProjectsRepository _repository;
  final String id;

  Future<void> load() async {
    emit(state.copyWith(status: LoadStatus.loading));
    final result = await _repository.getProject(id);
    if (isClosed) return;
    result.fold(
      (failure) => emit(state.copyWith(status: LoadStatus.failure, errorMessage: failure.message)),
      (details) => emit(state.copyWith(status: LoadStatus.ready, details: details, favorite: details.favorite)),
    );
  }

  /// القلب بيتغيّر فوراً، وإذا فشل الطلب بيرجع زي ما كان. بترجع false إذا فشل.
  Future<bool> toggleFavorite() async {
    final favorite = !state.favorite;
    emit(state.copyWith(favorite: favorite));
    final result = await _repository.setFavorite(id, favorite: favorite);
    final failure = result.fold((failure) => failure, (_) => null);
    if (failure == null || isClosed) return failure == null;
    emit(state.copyWith(favorite: !favorite, errorMessage: failure.message));
    return false;
  }

  Future<bool> report(String reason) async {
    final result = await _repository.reportProject(id, reason: reason);
    return result.isRight();
  }
}
