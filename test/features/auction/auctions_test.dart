import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/auction/data/datasources/auctions_fake_data_source.dart';
import 'package:etmam/features/auction/data/repositories/auctions_repository_impl.dart';
import 'package:etmam/features/auction/domain/entities/auction.dart';
import 'package:etmam/features/auction/presentation/cubit/auction_details_cubit.dart';
import 'package:etmam/features/auction/presentation/cubit/place_bid_cubit.dart';
import 'package:etmam/features/projects/data/datasources/projects_fake_data_source.dart';
import 'package:etmam/features/projects/domain/entities/project_category.dart';
import 'package:etmam/features/projects/domain/entities/projects_query.dart';
import 'package:etmam/features/projects/presentation/cubit/projects_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final now = DateTime(2026, 12, 7, 12);
  late AuctionsFakeDataSource source;
  late AuctionsRepositoryImpl repository;

  setUp(() {
    source = AuctionsFakeDataSource(
      ProjectsFakeDataSource(now: () => now, latency: Duration.zero),
      now: () => now,
      latency: Duration.zero,
    );
    repository = AuctionsRepositoryImpl(source);
  });

  group('AuctionsFakeDataSource (SM01 / SD01–SD31)', () {
    test('starts with the SM01 cards in Figma order', () async {
      final page = await source.getAuctions(const ProjectsQuery(filter: ProjectsFilter(), perPage: 8));
      expect(page.items.map((a) => a.id), [
        'p-5732',
        'p-5740',
        'p-5750',
        'p-5751',
        'p-5688',
        'p-5702',
        'p-5611',
        'p-5755',
      ]);
      expect(page.items[1].category, ProjectCategory.cars);
      expect(page.total, 41);
    });

    test('SD01 has the Figma numbers', () async {
      final details = await source.getAuction('p-5732');
      final auction = details.auction;
      expect(details.project.title, 'مطعم مشويات جاهز للبيع');
      expect(auction.currentBid, 450000);
      expect(auction.openingPrice, 324000);
      expect(auction.increase, 126000);
      expect(auction.minIncrement, 2500);
      expect(auction.minNextBid, 452500);
      expect(auction.bidsCount, 6);
      expect(auction.biddersCount, 3);
      expect(auction.bids.take(3).map((b) => b.amount), [450000, 445000, 440000]);
      expect(auction.endsAt.difference(now), const Duration(hours: 2, minutes: 14, seconds: 33));
    });

    test('SD02 is priced in Kuwaiti dinar', () async {
      final details = await source.getAuction('p-5745');
      expect(details.project.country, Country.kuwait);
      expect(details.auction.openingPrice, 16600);
      expect(details.auction.minIncrement, 100);
    });

    test('ending soon filter and sort', () async {
      final soon = await source.getAuctions(
        const ProjectsQuery(filter: ProjectsFilter(endingSoon: true), sort: ProjectSort.endingSoon),
      );
      expect(soon.items.map((a) => a.id), ['p-5732', 'p-5740', 'p-5751', 'p-5755']);
    });

    test('home cards open the matching auction', () async {
      expect((await source.getAuction('a1')).project.id, 'p-5732');
    });
  });

  group('PlaceBidCubit (SB01–SB04)', () {
    Future<PlaceBidCubit> build() async {
      final details = await source.getAuction('p-5732');
      return PlaceBidCubit(repository, id: 'p-5732', auction: details.auction);
    }

    test('starts at the lowest allowed bid with quick steps of 1×, 2× and 4×', () async {
      final cubit = await build();
      expect(cubit.state.amount, 452500);
      expect(cubit.state.validity, BidValidity.untouched);
      expect(cubit.quickSteps, [2500, 5000, 10000]);
      await cubit.close();
    });

    test('rejects a bid below the minimum (SB02) and accepts a higher one (SB03)', () async {
      final cubit = await build()..setAmount(445000);
      expect(cubit.state.validity, BidValidity.tooLow);
      expect(cubit.state.canSubmit, isFalse);

      cubit.setAmount(460000);
      expect(cubit.state.validity, BidValidity.valid);
      expect(cubit.state.canSubmit, isTrue);
      await cubit.close();
    });

    test('submits and returns the updated auction (SB04)', () async {
      final cubit = await build()..setAmount(460000);
      await cubit.submit();
      final placed = cubit.state.placed;
      expect(placed?.currentBid, 460000);
      expect(placed?.bids.first.isMine, isTrue);
      expect(placed?.bidsCount, 7);

      final details = AuctionDetailsCubit(repository, id: 'p-5732');
      await details.load();
      expect(details.state.details?.auction.currentBid, 460000);
      await cubit.close();
      await details.close();
    });
  });

  test('the list cubit loads auctions sorted by ending soon', () async {
    final cubit = ProjectsCubit<AuctionListing>(repository.getAuctions, sort: ProjectSort.endingSoon);
    await cubit.load();
    expect(cubit.state.items.first.id, 'p-5732');
    expect(cubit.state.items.first.isEndingSoon(now), isTrue);
    await cubit.close();
  });
}
