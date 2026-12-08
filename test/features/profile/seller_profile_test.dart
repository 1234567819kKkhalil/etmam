import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';
import 'package:etmam/features/profile/data/datasources/seller_fake_data_source.dart';
import 'package:etmam/features/profile/data/repositories/seller_repository_impl.dart';
import 'package:etmam/features/profile/domain/entities/seller_feedback.dart';
import 'package:etmam/features/profile/domain/entities/seller_listing.dart';
import 'package:etmam/features/profile/presentation/cubit/seller_feedback_cubits.dart';
import 'package:etmam/features/profile/presentation/cubit/seller_listings_cubit.dart';
import 'package:etmam/features/profile/presentation/cubit/seller_profile_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late SellerRepositoryImpl repository;
  const sellerId = SellerFakeDataSource.abuFaisalId;

  setUp(() => repository = SellerRepositoryImpl(SellerFakeDataSource(latency: Duration.zero)));

  test('SP01 shows أبو فيصل with the Figma numbers', () async {
    final cubit = SellerProfileCubit(repository, sellerId: sellerId);
    await cubit.load();
    final profile = cubit.state.profile!;
    expect(cubit.state.status, LoadStatus.ready);
    expect(profile.name, 'أبو فيصل');
    expect(profile.stats.activeListings, 14);
    expect(profile.stats.completedDeals, 7);
    expect(profile.trust.responseRate, 96);
    expect(profile.rating.average, 4.8);
    expect(profile.rating.count, 32);
    expect(profile.listingCounts.all, 14);
    expect(profile.listingCounts.of(ListingKind.sale), 9);
    expect(profile.listingCounts.of(ListingKind.auction), 2);
    expect(profile.listingCounts.of(ListingKind.private), 1);
    expect(profile.listingCounts.of(ListingKind.rent), 2);
    expect(profile.listingCounts.sold, 7);
    expect(profile.reviews.map((review) => review.authorName), ['سعود الحربي', 'سارة القحطاني']);
    await cubit.close();
  });

  test('follow toggles and stays when the profile is reopened', () async {
    // سعود الحربي مش بقائمة المتابَعين (أبو فيصل متابَع من أول، FO01)
    const notFollowed = 'u-506';
    final cubit = SellerProfileCubit(repository, sellerId: notFollowed);
    await cubit.load();
    expect(cubit.state.isFollowing, isFalse);
    expect(await cubit.toggleFollow(), isTrue);
    expect(cubit.state.isFollowing, isTrue);

    final reopened = SellerProfileCubit(repository, sellerId: notFollowed);
    await reopened.load();
    expect(reopened.state.isFollowing, isTrue);
    await cubit.close();
    await reopened.close();
  });

  test('the profile grid shows 4, and the chips filter by kind', () async {
    final cubit = SellerListingsCubit(repository, sellerId: sellerId, perPage: 4);
    await cubit.load();
    expect(cubit.state.items, hasLength(4));
    expect(cubit.state.total, 14);
    expect(cubit.state.hasMore, isTrue);

    await cubit.selectKind(ListingKind.rent);
    expect(cubit.state.items.map((listing) => listing.kind).toSet(), {ListingKind.rent});
    expect(cubit.state.total, 2);

    await cubit.selectKind(ListingKind.sold);
    expect(cubit.state.isSoldTab, isTrue);
    expect(cubit.state.total, 7);
    await cubit.close();
  });

  test('SP02 pages through all listings and sorts by price', () async {
    final cubit = SellerListingsCubit(repository, sellerId: sellerId);
    await cubit.load();
    expect(cubit.state.items, hasLength(12));
    await cubit.loadMore();
    expect(cubit.state.items, hasLength(14));
    expect(cubit.state.hasMore, isFalse);

    await cubit.changeSort(SellerListingsSort.priceHigh);
    final prices = cubit.state.items.map((listing) => listing.price ?? 0).toList();
    expect(prices, [...prices]..sort((a, b) => b.compareTo(a)));
    await cubit.close();
  });

  test('SP03 needs a star before sending, and the review shows on the profile', () async {
    final rate = RateSellerCubit(repository, sellerId: sellerId, dealId: 'p-5732');
    expect(rate.state.canSubmit, isFalse);
    expect(await rate.submit(), isFalse);

    rate
      ..setStars(4)
      ..toggleTag(RatingTag.fastReply)
      ..toggleTag(RatingTag.completePapers)
      ..toggleTag(RatingTag.completePapers)
      ..setComment('تعامل محترم ووضوح بالأوراق');
    expect(rate.state.tags, {RatingTag.fastReply});
    expect(await rate.submit(), isTrue);
    expect(rate.state.status, SubmitStatus.success);

    final profile = SellerProfileCubit(repository, sellerId: sellerId);
    await profile.load();
    expect(profile.state.profile!.rating.count, 33);
    expect(profile.state.profile!.reviews.first.stars, 4);
    await rate.close();
    await profile.close();
  });

  test('SP06 sends the report and returns its number', () async {
    final cubit = ReportSellerCubit(repository, sellerId: sellerId);
    expect(await cubit.submit(), isNull);
    cubit
      ..selectReason(ReportReason.prepayment)
      ..setDetails('طلب مني أحوّل عربون قبل ما أشوف المطعم');
    expect(await cubit.submit(), 'R-20841');
    expect(cubit.state.reference, 'R-20841');
    await cubit.close();
  });

  test('all reviews page in tens', () async {
    final cubit = SellerReviewsCubit(repository, sellerId: sellerId);
    await cubit.load();
    expect(cubit.state.status, LoadStatus.ready);
    expect(cubit.state.items, hasLength(5));
    expect(cubit.state.hasMore, isFalse);
    await cubit.close();
  });
}
