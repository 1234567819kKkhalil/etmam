import 'package:equatable/equatable.dart';
import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/features/profile/domain/entities/seller_profile.dart';
import 'package:etmam/features/profile/domain/repositories/seller_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

final class SellerProfileState extends Equatable {
  const SellerProfileState({this.status = LoadStatus.loading, this.profile, this.errorMessage});

  final LoadStatus status;
  final SellerProfile? profile;
  final String? errorMessage;

  bool get isFollowing => profile?.isFollowing ?? false;

  SellerProfileState copyWith({LoadStatus? status, SellerProfile? profile, String? errorMessage}) {
    return SellerProfileState(
      status: status ?? this.status,
      profile: profile ?? this.profile,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, profile, errorMessage];
}

/// SP01 · بروفايل البائع: التحميل، المتابعة (SP10)، وتحديث التقييمات بعد ما يقيّم (SP04).
class SellerProfileCubit extends Cubit<SellerProfileState> {
  /// [initial]: البروفايل لو كان محمّل (من SP01 لـ SP02) عشان يطلع فوراً.
  SellerProfileCubit(this._repository, {required this.sellerId, SellerProfile? initial})
    : super(
        initial == null ? const SellerProfileState() : SellerProfileState(status: LoadStatus.ready, profile: initial),
      );

  final SellerRepository _repository;
  final String sellerId;

  Future<void> load() async {
    if (state.profile == null) emit(state.copyWith(status: LoadStatus.loading));
    final result = await _repository.getSeller(sellerId);
    if (isClosed) return;
    result.fold(
      // إذا البروفايل معروض قبل (تحديث بعد التقييم) بنضل نعرضه
      (failure) => emit(
        state.copyWith(
          status: state.profile == null ? LoadStatus.failure : LoadStatus.ready,
          errorMessage: failure.message,
        ),
      ),
      (profile) => emit(state.copyWith(status: LoadStatus.ready, profile: profile)),
    );
  }

  /// الزر بيتغيّر فوراً، وإذا فشل الطلب بيرجع زي ما كان. بترجع false إذا فشل.
  Future<bool> toggleFollow() async {
    final profile = state.profile;
    if (profile == null) return false;
    final following = !profile.isFollowing;
    emit(state.copyWith(profile: profile.copyWith(isFollowing: following)));
    final result = await _repository.setFollowing(sellerId, following: following);
    final failure = result.fold((failure) => failure, (_) => null);
    if (failure == null || isClosed) return failure == null;
    emit(
      state.copyWith(
        profile: profile.copyWith(isFollowing: !following),
        errorMessage: failure.message,
      ),
    );
    return false;
  }
}
