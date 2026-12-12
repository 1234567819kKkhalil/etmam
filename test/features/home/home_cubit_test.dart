import 'package:bloc_test/bloc_test.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/error/failures.dart';
import 'package:etmam/core/network/paginated.dart';
import 'package:etmam/core/session/session_manager.dart';
import 'package:etmam/features/home/data/datasources/home_fake_data_source.dart';
import 'package:etmam/features/home/domain/entities/home_feed.dart';
import 'package:etmam/features/home/domain/entities/listing.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';
import 'package:etmam/features/home/domain/entities/listings_query.dart';
import 'package:etmam/features/home/domain/entities/story.dart';
import 'package:etmam/features/home/domain/repositories/home_repository.dart';
import 'package:etmam/features/home/presentation/cubit/home_cubit.dart';
import 'package:etmam/features/home/presentation/cubit/home_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockHomeRepository extends Mock implements HomeRepository;

class _MockSession extends Mock implements SessionManager;

void main() {
  late _MockHomeRepository repository;
  late _MockSession session;

  final feed = HomeFeed(
    userName: 'خالد',
    promos: const [],
    auctions: const [],
    stories: [
      for (final id in ['a', 'b', 'c'])
        StoryGroup(
          id: id,
          ownerName: id,
          items: [StoryItem(id: '$id-1', imageUrl: 'x', createdAt: DateTime(2026))],
        ),
    ],
  );
  const listing = Listing(id: '1', number: 5800, title: 'مطعم', kind: ListingKind.sale, country: Country.saudi);
  const page = Paginated<Listing>(items: [listing], page: 1, hasMore: false);

  setUpAll(() {
    registerFallbackValue(Country.saudi);
    registerFallbackValue(const ListingsQuery(country: Country.saudi));
  });

  setUp(() {
    repository = _MockHomeRepository();
    session = _MockSession();
    when(() => session.country).thenReturn(Country.saudi);
    when(() => session.nationality).thenReturn(null);
    when(() => session.setCountry(any())).thenAnswer((_) async {});
    when(() => repository.getFeed(country: any(named: 'country'), nationality: any(named: 'nationality'))).thenAnswer((_) async => Right<Failure, HomeFeed>(feed));
    when(() => repository.getListings(any())).thenAnswer((_) async => const Right<Failure, Paginated<Listing>>(page));
  });

  HomeCubit build() => HomeCubit(repository, session);

  group('HomeCubit', () {
    blocTest<HomeCubit, HomeState>(
      'loads the feed and the listings in the session country',
      build: build,
      act: (cubit) => cubit.load(),
      verify: (cubit) {
        expect(cubit.state.feedStatus, LoadStatus.ready);
        expect(cubit.state.feed?.userName, 'خالد');
        expect(cubit.state.listings, [listing]);
        verify(() => repository.getFeed(country: Country.saudi)).called(1);
      },
    );

    blocTest<HomeCubit, HomeState>(
      'a Kuwaiti user browsing Saudi gets the banners of their nationality',
      setUp: () => when(() => session.nationality).thenReturn(Country.kuwait),
      build: build,
      act: (cubit) => cubit.load(),
      verify: (_) => verify(() => repository.getFeed(country: Country.saudi, nationality: Country.kuwait)).called(1),
    );

    blocTest<HomeCubit, HomeState>(
      'tapping the selected chip again goes back to «الكل»',
      build: build,
      act: (cubit) async {
        await cubit.selectKind(ListingKind.rent);
        expect(cubit.state.kind, ListingKind.rent);
        await cubit.selectKind(ListingKind.rent);
      },
      verify: (cubit) => expect(cubit.state.kind, isNull),
    );

    blocTest<HomeCubit, HomeState>(
      'changing the country saves it and drops the old price cap',
      build: build,
      seed: () => const HomeState(
        country: Country.saudi,
        priceCap: PriceCap(amount: 10000, country: Country.saudi),
      ),
      act: (cubit) => cubit.changeCountry(Country.kuwait),
      verify: (cubit) {
        expect(cubit.state.country, Country.kuwait);
        expect(cubit.state.priceCap, isNull);
        verify(() => session.setCountry(Country.kuwait)).called(1);
        verify(() => repository.getFeed(country: Country.kuwait)).called(1);
      },
    );

    blocTest<HomeCubit, HomeState>(
      'seen stories turn grey and move to the end',
      build: build,
      seed: () => HomeState(country: Country.saudi, feedStatus: LoadStatus.ready, feed: feed),
      act: (cubit) => cubit.markStoriesSeen({'a'}),
      verify: (cubit) {
        final stories = cubit.state.feed!.stories;
        expect(stories.map((s) => s.id), ['b', 'c', 'a']);
        expect(stories.last.seen, isTrue);
      },
    );

    blocTest<HomeCubit, HomeState>(
      'keeps the old feed visible when a refresh fails',
      build: build,
      seed: () => HomeState(country: Country.saudi, feedStatus: LoadStatus.ready, feed: feed),
      setUp: () => when(
        () => repository.getFeed(country: any(named: 'country'), nationality: any(named: 'nationality')),
      ).thenAnswer((_) async => const Left(NetworkFailure())),
      act: (cubit) => cubit.refresh(),
      verify: (cubit) {
        expect(cubit.state.feed, feed);
        expect(cubit.state.feedStatus, LoadStatus.ready);
      },
    );
  });

  group('HomeFakeDataSource', () {
    final source = HomeFakeDataSource(clock: () => DateTime(2026, 12, 6, 20));

    test('filters by kind and price cap across currencies', () async {
      final rents = await source.getListings(const ListingsQuery(country: Country.saudi, kind: ListingKind.rent));
      expect(rents.items.every((l) => l.kind == ListingKind.rent), isTrue);

      // 10,000 ر.س ≈ 820 د.ك: لازم تطلع الشقة (4,500) وما تطلع الفيلا (120,000)
      final cheap = await source.getListings(
        const ListingsQuery(country: Country.saudi, maxPrice: PriceCap(amount: 820, country: Country.kuwait)),
      );
      expect(cheap.items.map((l) => l.number), contains(5802));
      expect(cheap.items.map((l) => l.number), isNot(contains(5805)));
    });

    test('pages 6 listings at a time', () async {
      final first = await source.getListings(const ListingsQuery(country: Country.saudi));
      expect(first.items, hasLength(6));
      expect(first.hasMore, isTrue);
    });
  });
}
