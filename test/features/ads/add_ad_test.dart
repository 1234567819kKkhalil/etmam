import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/constants/cities.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/ads/data/datasources/add_ad_fake_data_source.dart';
import 'package:etmam/features/ads/data/models/ad_draft_model.dart';
import 'package:etmam/features/ads/data/models/ad_form_spec_model.dart';
import 'package:etmam/features/ads/data/repositories/add_ad_repository_impl.dart';
import 'package:etmam/features/ads/domain/entities/ad_draft.dart';
import 'package:etmam/features/ads/domain/entities/ad_form_spec.dart';
import 'package:etmam/features/ads/presentation/cubit/add_ad_form_cubit.dart';
import 'package:etmam/features/projects/domain/entities/project_category.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AddAdFakeDataSource source;
  late AddAdRepositoryImpl repository;
  final now = DateTime(2026, 12, 8, 20, 42);

  setUp(() {
    source = AddAdFakeDataSource(latency: Duration.zero);
    repository = AddAdRepositoryImpl(source);
  });

  AddAdFormCubit cubitFor(AdTarget target) => AddAdFormCubit(repository, target, clock: () => now);

  test('every sale category (31) has its own card, 8 includes and examples', () async {
    for (final category in ProjectCategory.saleFilter) {
      final spec = await source.getCategorySpec(category);
      expect(spec.cardTitle, isNotEmpty, reason: category.name);
      expect(spec.fields, isNotEmpty, reason: category.name);
      expect(spec.includes.toSet(), hasLength(spec.includes.length), reason: '${category.name} has duplicates');
      expect(spec.titleHint, isNotEmpty, reason: category.name);
      expect(spec.privateSummaryHint, isNotEmpty, reason: category.name);
      expect(spec.city == null || spec.country.cities.contains(spec.city), isTrue, reason: category.name);
    }
    final restaurant = await source.getCategorySpec(ProjectCategory.restaurant);
    expect(restaurant.cardTitle, 'أرقام المطعم');
    expect(restaurant.fields.map((field) => field.label), ['المساحة', 'فاتح منذ', 'الدخل الشهري', 'نوع النشاط']);
    expect((await source.getCategorySpec(ProjectCategory.license)).hasOwnership, isFalse);
    expect((await source.getCategorySpec(ProjectCategory.other)).fields, hasLength(2));
    expect((await source.getCategorySpec(ProjectCategory.cafe)).country, Country.kuwait);
  });

  test('AD-BS opens with the Figma defaults: 3 includes, 3 valid licenses, Riyadh', () async {
    final cubit = cubitFor(const AdTarget.project(AdType.sale, ProjectCategory.restaurant));
    await cubit.load();
    final draft = cubit.state.draft!;
    expect(cubit.state.status, LoadStatus.ready);
    expect(draft.city, 'الرياض');
    expect(draft.includes, hasLength(3));
    expect(draft.licenses.where((license) => license.active), hasLength(3));
    expect(draft.sharePercent, 100);
    await cubit.close();
  });

  test('changing the country clears the city; partial share and custom include', () async {
    final cubit = cubitFor(const AdTarget.project(AdType.sale, ProjectCategory.restaurant));
    await cubit.load();
    cubit
      ..setCountry(Country.kuwait)
      ..setShare(40)
      ..addCustomOption('  مولّد كهرباء ')
      ..toggleOption('الأثاث والديكور');
    final draft = cubit.state.draft!;
    expect(draft.city, isNull);
    expect(draft.sharePercent, 40);
    expect(cubit.state.options, contains('مولّد كهرباء'));
    expect(draft.includes, contains('مولّد كهرباء'));
    expect(draft.includes, isNot(contains('الأثاث والديكور')));
    await cubit.close();
  });

  test('AS: the end follows the start and the chosen duration', () async {
    final cubit = cubitFor(const AdTarget.project(AdType.auction, ProjectCategory.restaurant));
    await cubit.load();
    expect(cubit.state.draft!.auctionStartsAt, DateTime(2026, 12, 8, 21));
    expect(cubit.state.draft!.auctionEndsAt, DateTime(2026, 12, 11, 21));
    cubit.setAuctionDuration(AuctionDuration.week);
    expect(cubit.state.draft!.auctionEndsAt, DateTime(2026, 12, 15, 21));
    cubit.setAuctionStart(DateTime(2026, 12, 9, 10));
    expect(cubit.state.draft!.auctionEndsAt, DateTime(2026, 12, 16, 10));
    await cubit.close();
  });

  test('license expiry and toggling', () async {
    final cubit = cubitFor(const AdTarget.project(AdType.sale, ProjectCategory.cafe));
    await cubit.load();
    cubit
      ..setLicenseExpiry(AdLicenseKey.municipality, DateTime(2027, 11, 28))
      ..toggleLicense(AdLicenseKey.health, active: true);
    final licenses = {for (final license in cubit.state.draft!.licenses) license.key: license};
    expect(licenses[AdLicenseKey.municipality]!.expiresAt, DateTime(2027, 11, 28));
    expect(licenses[AdLicenseKey.health]!.active, isTrue);
    await cubit.close();
  });

  test('AP: changing the category keeps what was typed', () async {
    final cubit = cubitFor(const AdTarget.project(AdType.privateProject, ProjectCategory.restaurant));
    await cubit.load();
    cubit.setText(AdFieldKey.title, 'مطعم الحي');
    await cubit.changeCategory(ProjectCategory.bakery);
    expect(cubit.state.target.category, ProjectCategory.bakery);
    expect(cubit.state.categorySpec!.cardTitle, 'أرقام المخبز');
    expect(cubit.state.draft!.text(AdFieldKey.title), 'مطعم الحي');
    await cubit.close();
  });

  test('AR: every property type has 8 details, 4 terms and default periods', () async {
    for (final type in RentPropertyType.values) {
      final spec = await source.getRentSpec(type);
      expect(spec.details, hasLength(8), reason: type.name);
      expect(spec.terms, hasLength(4), reason: type.name);
      expect(spec.defaultPeriods, isNotEmpty, reason: type.name);
    }
    final cubit = cubitFor(const AdTarget.rent(RentPropertyType.apartment));
    await cubit.load();
    expect(cubit.state.draft!.periods, {RentPeriod.monthly, RentPeriod.yearly});
    cubit.togglePeriod(RentPeriod.daily);
    expect(cubit.state.draft!.periods, contains(RentPeriod.daily));
    await cubit.close();
  });

  test('submit sends the ad for review, saving a draft keeps it', () async {
    final cubit = cubitFor(const AdTarget.project(AdType.sale, ProjectCategory.restaurant));
    await cubit.load();
    expect(await cubit.saveDraft(), isTrue);
    expect(source.drafts, hasLength(1));
    cubit
      ..setText(AdFieldKey.title, 'مطعم مشويات جاهز للبيع')
      ..setText(AdFieldKey.price, '450,000');
    final ad = await cubit.submit();
    expect(ad, isNotNull);
    expect(source.submitted.single.text(AdFieldKey.title), 'مطعم مشويات جاهز للبيع');
    expect(source.drafts, isEmpty);
    await cubit.close();
  });

  test('a failed submit keeps the server message', () async {
    final cubit = cubitFor(const AdTarget.project(AdType.sale, ProjectCategory.restaurant));
    await cubit.load();
    expect(await cubit.submit(), isNull);
    expect(cubit.state.errorMessage, 'عنوان الإعلان مطلوب');
    expect(cubit.state.submitting, isFalse);
    await cubit.close();
  });

  test('the request body has numbers without commas and only active licenses', () {
    final draft = AdDraft(
      target: const AdTarget.project(AdType.auction, ProjectCategory.cafe),
      country: Country.kuwait,
      city: 'حولي',
      texts: const {AdFieldKey.openingPrice: '23,000', AdFieldKey.minIncrement: '250', AdFieldKey.title: ' مقهى '},
      licenses: const [
        AdLicense(key: AdLicenseKey.commercialRegister),
        AdLicense(key: AdLicenseKey.health, active: false),
      ],
      auctionStartsAt: DateTime.utc(2026, 12, 8, 18),
      auctionEndsAt: DateTime.utc(2026, 12, 11, 18),
    );
    final json = AdDraftModel.toJson(draft);
    expect(json['type'], 'auction');
    expect(json['category'], 'cafe');
    expect(json['country'], 'KW');
    expect(json['opening_price'], 23000);
    expect(json['min_increment'], 250);
    expect(json.containsKey('reserve_price'), isFalse);
    expect((json['fields'] as Map)[AdFieldKey.title], 'مقهى');
    expect(json['licenses'], hasLength(1));
  });

  test('specs parse from the API', () {
    final spec = RentFormSpecModel.fromJson(const {
      'details_title': 'تفاصيل الشقة',
      'details': [
        {'key': 'area', 'label': 'المساحة', 'hint': '160 م²'},
      ],
      'amenities': ['مصعد'],
      'terms': <Object>[],
      'period_hints': {'monthly': '4,500'},
      'default_periods': ['monthly'],
      'country': 'SA',
      'city': 'الرياض',
    });
    expect(spec.details.single.key, 'area');
    expect(spec.periodHints[RentPeriod.monthly], '4,500');
    expect(spec.defaultPeriods, {RentPeriod.monthly});
    final category = CategoryFormSpecModel.fromJson(const {'card_title': 'أرقام المطعم', 'has_ownership': false});
    expect(category.hasOwnership, isFalse);
    expect(category.fields, isEmpty);
  });
}
