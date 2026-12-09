import 'package:equatable/equatable.dart';
import 'package:etmam/features/auction/domain/entities/auction.dart';
import 'package:etmam/features/auction/domain/repositories/auctions_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// حالة حقل المبلغ: SB01 (لسا ما عدّل) / SB02 (أقل من المسموح) / SB03 (مبلغ صحيح).
enum BidValidity { untouched, tooLow, valid }

final class PlaceBidState extends Equatable {
  const PlaceBidState({
    required this.auction,
    required this.amount,
    this.validity = BidValidity.untouched,
    this.submitting = false,
    this.placed,
    this.errorMessage,
  });

  final AuctionInfo auction;

  /// null = الحقل فاضي.
  final num? amount;
  final BidValidity validity;
  final bool submitting;

  /// SB04: السوم بعد ما انضاف سومك.
  final AuctionInfo? placed;
  final String? errorMessage;

  bool get canSubmit => !submitting && amount != null && validity != BidValidity.tooLow;

  PlaceBidState copyWith({
    num? Function()? amount,
    BidValidity? validity,
    bool? submitting,
    AuctionInfo? placed,
    String? errorMessage,
  }) {
    return PlaceBidState(
      auction: auction,
      amount: amount != null ? amount() : this.amount,
      validity: validity ?? this.validity,
      submitting: submitting ?? this.submitting,
      placed: placed ?? this.placed,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [auction, amount, validity, submitting, placed, errorMessage];
}

/// SB01–SB04 · «قدّم سومك»: بيبدأ بأقل مبلغ مسموح، والأزرار السريعة بتزيد عليه.
class PlaceBidCubit extends Cubit<PlaceBidState> {
  PlaceBidCubit(this._repository, {required this.id, required AuctionInfo auction})
    : super(PlaceBidState(auction: auction, amount: auction.minNextBid));

  final AuctionsRepository _repository;
  final String id;

  /// الأزرار السريعة: أقل زيادة، ضعفها، و4 أضعافها (+2,500 / +5,000 / +10,000).
  List<num> get quickSteps => [
    for (final times in const [1, 2, 4]) state.auction.minIncrement * times,
  ];

  void setAmount(num? amount) {
    final validity = amount == null
        ? BidValidity.untouched
        : amount < state.auction.minNextBid
        ? BidValidity.tooLow
        : BidValidity.valid;
    emit(state.copyWith(amount: () => amount, validity: validity));
  }

  void add(num step) => setAmount((state.amount ?? state.auction.currentBid) + step);

  Future<void> submit() async {
    final amount = state.amount;
    if (!state.canSubmit || amount == null) return;
    emit(state.copyWith(submitting: true));
    final result = await _repository.placeBid(id, amount: amount);
    if (isClosed) return;
    result.fold(
      (failure) => emit(state.copyWith(submitting: false, errorMessage: failure.message)),
      (auction) => emit(state.copyWith(submitting: false, placed: auction)),
    );
  }
}
