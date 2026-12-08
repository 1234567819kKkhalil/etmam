import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/l10n/generated/app_localizations_ar.dart';
import 'package:etmam/features/auction/data/datasources/deals_fake_data_source.dart';
import 'package:etmam/features/auction/data/repositories/deals_repository_impl.dart';
import 'package:etmam/features/auction/domain/entities/deals.dart';
import 'package:etmam/features/auction/presentation/cubit/deals_cubits.dart';
import 'package:etmam/features/auction/presentation/deals_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late DealsRepositoryImpl repository;

  setUp(() => repository = DealsRepositoryImpl(DealsFakeDataSource(latency: Duration.zero)));

  test('DL01 my bids: 4 live and 2 ended, the restaurant is outbid', () async {
    final cubit = MyBidsCubit(repository);
    await cubit.load();
    expect(cubit.state.status, LoadStatus.ready);
    expect(cubit.state.live, hasLength(4));
    expect(cubit.state.ended, hasLength(2));
    expect(cubit.state.items.first.status, MyBidStatus.outbid);
    cubit.selectPhase(DealsPhase.ended);
    expect(cubit.state.items.map((bid) => bid.status), containsAll([MyBidStatus.won, MyBidStatus.lost]));
    await cubit.close();
  });

  test('DL01-5 the minimum raise is the top bid plus the increment', () async {
    final cubit = MyBidDetailsCubit(repository, auctionId: 'p-5732');
    await cubit.load();
    final details = cubit.state.data!;
    expect(details.highestAmount, 455000);
    expect(details.minNextBid, 457500);
    expect(details.history.first.isMine, isFalse);
    await cubit.close();
  });

  test('DL02C accepting the top bid ends the auction with that buyer', () async {
    final cubit = AuctionBidsCubit(repository, auctionId: 'p-5902');
    await cubit.load();
    final top = cubit.state.data!.top!;
    expect(top.bidderName, 'سعود القحطاني');
    final accepted = await cubit.accept(top);
    expect(accepted?.bid.amount, 186000);

    final auctions = MyAuctionsCubit(repository);
    await auctions.load();
    expect(auctions.state.live.map((auction) => auction.id), isNot(contains('p-5902')));
    final sold = auctions.state.ended.firstWhere((auction) => auction.id == 'p-5902');
    expect(sold.sold, isTrue);
    expect(sold.buyerName, 'سعود القحطاني');
    await cubit.close();
    await auctions.close();
  });

  test('DL02C-3 extending moves the end time', () async {
    final cubit = AuctionBidsCubit(repository, auctionId: 'p-5896');
    await cubit.load();
    final later = cubit.state.data!.auction.endsAt.add(const Duration(days: 2));
    expect(await cubit.extend(later), isTrue);
    expect(cubit.state.data!.auction.endsAt, later);
    await cubit.close();
  });

  test('DL02C-5 ending without a sale moves it to ended', () async {
    final cubit = AuctionBidsCubit(repository, auctionId: 'p-5896');
    await cubit.load();
    expect(await cubit.end(), isTrue);
    final auctions = MyAuctionsCubit(repository);
    await auctions.load();
    final ended = auctions.state.ended.firstWhere((auction) => auction.id == 'p-5896');
    expect(ended.sold, isFalse);
    await cubit.close();
    await auctions.close();
  });

  test('time left labels', () {
    final l10n = AppLocalizationsAr();
    final now = DateTime(2026, 12, 8, 12);
    expect(DealsLabels.timeLeft(l10n, now.add(const Duration(hours: 2, minutes: 14, seconds: 33)), now: now), 'باقي 02:14:33');
    expect(DealsLabels.isUrgent(now.add(const Duration(hours: 2)), now: now), isTrue);
    expect(DealsLabels.isUrgent(now.add(const Duration(hours: 18)), now: now), isFalse);
    expect(DealsLabels.duration(l10n, const Duration(days: 2, hours: 3)), 'يومين و3 ساعات');
  });
}
