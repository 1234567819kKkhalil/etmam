import 'package:equatable/equatable.dart';
import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/features/profile/domain/entities/seller_feedback.dart';
import 'package:etmam/features/profile/domain/entities/seller_profile.dart';
import 'package:etmam/features/profile/domain/repositories/seller_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// حالة إرسال الشيت (تقييم أو بلاغ).
enum SubmitStatus { idle, submitting, success, failure }

// ---------------------------------------------------------------------------
// SP03 · قيّم البائع
// ---------------------------------------------------------------------------

final class RateSellerState extends Equatable {
  const RateSellerState({
    this.stars = 0,
    this.tags = const {},
    this.comment = '',
    this.status = SubmitStatus.idle,
    this.errorMessage,
  });

  static const int maxComment = 300;

  final int stars;
  final Set<RatingTag> tags;
  final String comment;
  final SubmitStatus status;
  final String? errorMessage;

  /// لازم يختار نجمة على الأقل.
  bool get canSubmit => stars > 0 && status != SubmitStatus.submitting;

  RateSellerState copyWith({
    int? stars,
    Set<RatingTag>? tags,
    String? comment,
    SubmitStatus? status,
    String? errorMessage,
  }) {
    return RateSellerState(
      stars: stars ?? this.stars,
      tags: tags ?? this.tags,
      comment: comment ?? this.comment,
      status: status ?? this.status,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [stars, tags, comment, status, errorMessage];
}

class RateSellerCubit extends Cubit<RateSellerState> {
  RateSellerCubit(this._repository, {required this.sellerId, this.dealId}) : super(const RateSellerState());

  final SellerRepository _repository;
  final String sellerId;
  final String? dealId;

  void setStars(int stars) => emit(state.copyWith(stars: stars.clamp(1, 5)));

  void toggleTag(RatingTag tag) {
    final tags = {...state.tags};
    if (!tags.remove(tag)) tags.add(tag);
    emit(state.copyWith(tags: tags));
  }

  void setComment(String comment) => emit(state.copyWith(comment: comment));

  /// بترجع true إذا انبعت التقييم.
  Future<bool> submit() async {
    if (!state.canSubmit) return false;
    emit(state.copyWith(status: SubmitStatus.submitting));
    final result = await _repository.rate(
      RateSellerParams(
        sellerId: sellerId,
        stars: state.stars,
        tags: state.tags,
        comment: state.comment,
        dealId: dealId,
      ),
    );
    if (isClosed) return result.isRight();
    return result.fold<bool>(
      (failure) {
        emit(state.copyWith(status: SubmitStatus.failure, errorMessage: failure.message));
        return false;
      },
      (_) {
        emit(state.copyWith(status: SubmitStatus.success));
        return true;
      },
    );
  }
}

// ---------------------------------------------------------------------------
// SP06 · الإبلاغ عن البائع
// ---------------------------------------------------------------------------

final class ReportSellerState extends Equatable {
  const ReportSellerState({
    this.reason,
    this.details = '',
    this.status = SubmitStatus.idle,
    this.reference,
    this.errorMessage,
  });

  static const int maxDetails = 300;

  final ReportReason? reason;
  final String details;
  final SubmitStatus status;

  /// رقم البلاغ بعد الإرسال («R-20841»).
  final String? reference;
  final String? errorMessage;

  bool get canSubmit => reason != null && status != SubmitStatus.submitting;

  ReportSellerState copyWith({
    ReportReason? reason,
    String? details,
    SubmitStatus? status,
    String? reference,
    String? errorMessage,
  }) {
    return ReportSellerState(
      reason: reason ?? this.reason,
      details: details ?? this.details,
      status: status ?? this.status,
      reference: reference ?? this.reference,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [reason, details, status, reference, errorMessage];
}

class ReportSellerCubit extends Cubit<ReportSellerState> {
  ReportSellerCubit(this._repository, {required this.sellerId}) : super(const ReportSellerState());

  final SellerRepository _repository;
  final String sellerId;

  void selectReason(ReportReason reason) => emit(state.copyWith(reason: reason));

  void setDetails(String details) => emit(state.copyWith(details: details));

  /// بترجع رقم البلاغ، أو null إذا فشل.
  Future<String?> submit() async {
    final reason = state.reason;
    if (reason == null || !state.canSubmit) return null;
    emit(state.copyWith(status: SubmitStatus.submitting));
    final result = await _repository.report(
      ReportSellerParams(sellerId: sellerId, reason: reason, details: state.details),
    );
    return result.fold<String?>(
      (failure) {
        if (!isClosed) emit(state.copyWith(status: SubmitStatus.failure, errorMessage: failure.message));
        return null;
      },
      (reference) {
        if (!isClosed) emit(state.copyWith(status: SubmitStatus.success, reference: reference));
        return reference;
      },
    );
  }
}

// ---------------------------------------------------------------------------
// «عرض الكل» · كل التقييمات
// ---------------------------------------------------------------------------

final class SellerReviewsState extends Equatable {
  const SellerReviewsState({
    this.status = LoadStatus.loading,
    this.items = const [],
    this.page = 0,
    this.hasMore = false,
    this.loadingMore = false,
    this.errorMessage,
  });

  final LoadStatus status;
  final List<SellerReview> items;
  final int page;
  final bool hasMore;
  final bool loadingMore;
  final String? errorMessage;

  SellerReviewsState copyWith({
    LoadStatus? status,
    List<SellerReview>? items,
    int? page,
    bool? hasMore,
    bool? loadingMore,
    String? errorMessage,
  }) {
    return SellerReviewsState(
      status: status ?? this.status,
      items: items ?? this.items,
      page: page ?? this.page,
      hasMore: hasMore ?? this.hasMore,
      loadingMore: loadingMore ?? this.loadingMore,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, items, page, hasMore, loadingMore, errorMessage];
}

class SellerReviewsCubit extends Cubit<SellerReviewsState> {
  SellerReviewsCubit(this._repository, {required this.sellerId}) : super(const SellerReviewsState());

  final SellerRepository _repository;
  final String sellerId;

  Future<void> load() async {
    emit(const SellerReviewsState());
    final result = await _repository.getReviews(sellerId);
    if (isClosed) return;
    result.fold(
      (failure) => emit(state.copyWith(status: LoadStatus.failure, errorMessage: failure.message)),
      (page) => emit(
        state.copyWith(status: LoadStatus.ready, items: page.items, page: page.page, hasMore: page.hasMore),
      ),
    );
  }

  Future<void> loadMore() async {
    if (!state.hasMore || state.loadingMore || state.status != LoadStatus.ready) return;
    emit(state.copyWith(loadingMore: true));
    final result = await _repository.getReviews(sellerId, page: state.page + 1);
    if (isClosed) return;
    result.fold(
      (failure) => emit(state.copyWith(loadingMore: false, errorMessage: failure.message)),
      (page) => emit(
        state.copyWith(
          items: [...state.items, ...page.items],
          page: page.page,
          hasMore: page.hasMore,
          loadingMore: false,
        ),
      ),
    );
  }
}
