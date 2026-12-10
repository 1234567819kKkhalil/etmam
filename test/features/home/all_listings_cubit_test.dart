import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/error/failures.dart';
import 'package:etmam/core/network/paginated.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/session/session_manager.dart';
import 'package:etmam/features/home/data/datasources/home_fake_data_source.dart';
import 'package:etmam/features/home/domain/entities/listing.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';
import 'package:etmam/features/home/domain/entities/listings_query.dart';
import 'package:etmam/features/home/domain/repositories/home_repository.dart';
import 'package:etmam/features/home/presentation/cubit/all_listings_cubit.dart';
import 'package:etmam/features/home/presentation/cubit/all_listings_state.dart';
import 'package:etmam/features/home/presentation/widgets/listing_kind_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockHomeRepository extends Mock implements HomeRepository;

class _MockSession extends Mock implements SessionManager;

Listing _listing(int number, ListingKind kind) =>
    Listing(id: '$number', number: number, title: '$number', kind: kind, country: Country.saudi);

void main() {
  late _MockHomeRepository repository;
  late _MockSession session;

  setUpAll(() => registerFallbackValue(const ListingsQuery(country: Country.saudi)));

  setUp(() {
    repository = _MockHomeRepository();
    session = _MockSession();
    when(() => session.country).thenReturn(Country.saudi);
    // صفحتين: الأولى فيها 10 والتانية 2
    when(() => repository.getListings(any())).thenAnswer((invocation) async {
      final query = invocation.positionalArguments.first as ListingsQuery;
      final items = [
        for (var i = 0; i < (query.page == 1 ? 10 : 2); i++)
          _listing(query.page * 100 + i, query.kind ?? ListingKind.sale),
      ];
      return Right<Failure, Paginated<Listing>>(Paginated(items: items, page: query.page, hasMore: query.page == 1));
    });
  });

  group('AllListingsCubit («عرض كل المشاريع»)', () {
    test('starts on the kind picked on the home and loads the first page', () async {
      final cubit = AllListingsCubit(repository, session, initialKind: ListingKind.rent);
      await cubit.load();
      expect(cubit.state.kind, ListingKind.rent);
      expect(cubit.state.status, LoadStatus.ready);
      expect(cubit.state.items, hasLength(10));
      expect(cubit.state.hasMore, isTrue);
      final query = verify(() => repository.getListings(captureAny())).captured.single as ListingsQuery;
      expect(query.kind, ListingKind.rent);
      await cubit.close();
    });

    test('loads the next page on scroll and stops at the last one', () async {
      final cubit = AllListingsCubit(repository, session);
      await cubit.load();
      await cubit.loadMore();
      expect(cubit.state.items, hasLength(12));
      expect(cubit.state.hasMore, isFalse);
      await cubit.loadMore();
      verify(() => repository.getListings(any())).called(2);
      await cubit.close();
    });

    test('tapping the same chip twice goes back to «الكل»', () async {
      final cubit = AllListingsCubit(repository, session);
      await cubit.selectKind(ListingKind.auction);
      expect(cubit.state.kind, ListingKind.auction);
      await cubit.selectKind(ListingKind.auction);
      expect(cubit.state.kind, isNull);
      await cubit.close();
    });
  });

  group('ListingKind routes', () {
    test('every kind opens its real list and details screens (no placeholder)', () {
      for (final kind in ListingKind.values) {
        expect(kind.listRoute, isNot(startsWith(AppRoutes.listings)));
        expect(kind.detailsRoute('x'), isNot(startsWith(AppRoutes.listings)));
        expect(kind.detailsRoute('x'), endsWith('/x'));
      }
    });

    test('fake home listings point to ids the details sources know', () async {
      final source = HomeFakeDataSource();
      final page = await source.getListings(const ListingsQuery(country: Country.saudi, perPage: 50));
      for (final listing in page.items) {
        expect(listing.id, isNot('${listing.number}'), reason: 'listing #${listing.number} has no details id');
      }
    });
  });
}
