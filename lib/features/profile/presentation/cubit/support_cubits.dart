import 'package:equatable/equatable.dart';
import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/features/profile/domain/entities/support.dart';
import 'package:etmam/features/profile/domain/repositories/support_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

final class LoadState<T> extends Equatable {
  const LoadState({this.status = LoadStatus.loading, this.data, this.errorMessage});

  final LoadStatus status;
  final T? data;
  final String? errorMessage;

  LoadState<T> copyWith({LoadStatus? status, T? data, String? errorMessage}) =>
      LoadState<T>(status: status ?? this.status, data: data ?? this.data, errorMessage: errorMessage);

  @override
  List<Object?> get props => [status, data, errorMessage];
}

/// صفحة بتجيب شي واحد وبتعرضه (تواصل معنا ST11، الشروط ST12).
class LoadCubit<T> extends Cubit<LoadState<T>> {
  LoadCubit(this._fetch) : super(LoadState<T>());

  final ResultFuture<T> Function() _fetch;

  Future<void> load() async {
    emit(state.copyWith(status: LoadStatus.loading));
    final result = await _fetch();
    if (isClosed) return;
    result.fold(
      (failure) => emit(state.copyWith(status: LoadStatus.failure, errorMessage: failure.message)),
      (data) => emit(state.copyWith(status: LoadStatus.ready, data: data)),
    );
  }
}

final class HelpCenterState extends Equatable {
  const HelpCenterState({
    this.status = LoadStatus.loading,
    this.items = const [],
    this.topic,
    this.query = '',
    this.expandedId,
    this.errorMessage,
  });

  final LoadStatus status;
  final List<FaqItem> items;

  /// null = كل التصنيفات.
  final FaqTopic? topic;
  final String query;

  /// السؤال المفتوح (واحد بس بنفس الوقت).
  final String? expandedId;
  final String? errorMessage;

  List<FaqItem> get visible {
    final term = query.trim();
    return [
      for (final item in items)
        if ((topic == null || item.topic == topic) &&
            (term.isEmpty || item.question.contains(term) || item.answer.contains(term)))
          item,
    ];
  }

  HelpCenterState copyWith({
    LoadStatus? status,
    List<FaqItem>? items,
    FaqTopic? Function()? topic,
    String? query,
    String? Function()? expandedId,
    String? errorMessage,
  }) {
    return HelpCenterState(
      status: status ?? this.status,
      items: items ?? this.items,
      topic: topic == null ? this.topic : topic(),
      query: query ?? this.query,
      expandedId: expandedId == null ? this.expandedId : expandedId(),
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, items, topic, query, expandedId, errorMessage];
}

/// ST10 · مركز المساعدة.
class HelpCenterCubit extends Cubit<HelpCenterState> {
  HelpCenterCubit(this._repository) : super(const HelpCenterState());

  final SupportRepository _repository;

  Future<void> load() async {
    emit(state.copyWith(status: LoadStatus.loading));
    final result = await _repository.getFaq();
    if (isClosed) return;
    result.fold(
      (failure) => emit(state.copyWith(status: LoadStatus.failure, errorMessage: failure.message)),
      // أول سؤال مفتوح مثل فيجما
      (items) => emit(
        state.copyWith(status: LoadStatus.ready, items: items, expandedId: () => items.firstOrNull?.id),
      ),
    );
  }

  /// نفس التصنيف مرة ثانية بيلغيه.
  void selectTopic(FaqTopic topic) => emit(state.copyWith(topic: () => state.topic == topic ? null : topic));

  void search(String query) => emit(state.copyWith(query: query));

  void toggle(FaqItem item) => emit(state.copyWith(expandedId: () => state.expandedId == item.id ? null : item.id));
}

final class ReportsState extends Equatable {
  const ReportsState({
    this.status = LoadStatus.loading,
    this.reports = const [],
    this.filter = ReportsFilter.all,
    this.errorMessage,
  });

  final LoadStatus status;
  final List<MyReport> reports;
  final ReportsFilter filter;
  final String? errorMessage;

  List<MyReport> get visible => [
    for (final report in reports)
      if (filter.matches(report.status)) report,
  ];

  int count(ReportsFilter filter) => reports.where((report) => filter.matches(report.status)).length;

  ReportsState copyWith({
    LoadStatus? status,
    List<MyReport>? reports,
    ReportsFilter? filter,
    String? errorMessage,
  }) {
    return ReportsState(
      status: status ?? this.status,
      reports: reports ?? this.reports,
      filter: filter ?? this.filter,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, reports, filter, errorMessage];
}

/// ST18 · بلاغاتي.
class ReportsCubit extends Cubit<ReportsState> {
  ReportsCubit(this._repository) : super(const ReportsState());

  final SupportRepository _repository;

  Future<void> load({bool silent = false}) async {
    if (!silent || state.reports.isEmpty) emit(state.copyWith(status: LoadStatus.loading));
    final result = await _repository.getReports();
    if (isClosed) return;
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: state.reports.isEmpty ? LoadStatus.failure : LoadStatus.ready,
          errorMessage: failure.message,
        ),
      ),
      (reports) => emit(state.copyWith(status: LoadStatus.ready, reports: reports)),
    );
  }

  void selectFilter(ReportsFilter filter) => emit(state.copyWith(filter: filter));
}

/// ST19 · تفاصيل البلاغ و«كان الرد مفيد؟».
class ReportDetailsCubit extends Cubit<LoadState<MyReportDetails>> {
  ReportDetailsCubit(this._repository, {required this.reportId}) : super(const LoadState());

  final SupportRepository _repository;
  final String reportId;

  Future<void> load() async {
    emit(state.copyWith(status: LoadStatus.loading));
    final result = await _repository.getReport(reportId);
    if (isClosed) return;
    result.fold(
      (failure) => emit(state.copyWith(status: LoadStatus.failure, errorMessage: failure.message)),
      (details) => emit(state.copyWith(status: LoadStatus.ready, data: details)),
    );
  }

  /// بيتعلّم فوراً، وإذا فشل بيرجع.
  Future<bool> rate({required bool helpful}) async {
    final before = state.data;
    if (before == null) return false;
    emit(state.copyWith(data: before.withHelpful(helpful: helpful)));
    final result = await _repository.rateReply(reportId, helpful: helpful);
    if (isClosed) return result.isRight();
    return result.fold(
      (failure) {
        emit(LoadState(status: state.status, data: before, errorMessage: failure.message));
        return false;
      },
      (_) => true,
    );
  }
}
