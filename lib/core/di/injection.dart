import 'package:dio/dio.dart';
import 'package:etmam/core/config/env.dart';
import 'package:etmam/core/network/api_endpoints.dart';
import 'package:etmam/core/network/dio_client.dart';
import 'package:etmam/core/services/external_launcher.dart';
import 'package:etmam/core/services/media_picker.dart';
import 'package:etmam/core/services/motivational_notifications.dart';
import 'package:etmam/core/session/session_manager.dart';
import 'package:etmam/core/storage/token_storage.dart';
import 'package:etmam/features/ads/data/datasources/add_ad_fake_data_source.dart';
import 'package:etmam/features/ads/data/datasources/add_ad_remote_data_source.dart';
import 'package:etmam/features/ads/data/datasources/business_ads_fake_data_source.dart';
import 'package:etmam/features/ads/data/datasources/business_ads_remote_data_source.dart';
import 'package:etmam/features/ads/data/datasources/my_ads_fake_data_source.dart';
import 'package:etmam/features/ads/data/datasources/my_ads_remote_data_source.dart';
import 'package:etmam/features/ads/data/repositories/add_ad_repository_impl.dart';
import 'package:etmam/features/ads/data/repositories/business_ads_repository_impl.dart';
import 'package:etmam/features/ads/data/repositories/my_ads_repository_impl.dart';
import 'package:etmam/features/ads/domain/entities/ad_draft.dart';
import 'package:etmam/features/ads/domain/entities/business_ad.dart';
import 'package:etmam/features/ads/domain/entities/my_ad.dart';
import 'package:etmam/features/ads/domain/repositories/add_ad_repository.dart';
import 'package:etmam/features/ads/domain/repositories/business_ads_repository.dart';
import 'package:etmam/features/ads/domain/repositories/my_ads_repository.dart';
import 'package:etmam/features/ads/presentation/cubit/add_ad_form_cubit.dart';
import 'package:etmam/features/ads/presentation/cubit/advertiser_name_cubit.dart';
import 'package:etmam/features/ads/presentation/cubit/business_ad_form_cubit.dart';
import 'package:etmam/features/ads/presentation/cubit/business_ads_cubits.dart';
import 'package:etmam/features/ads/presentation/cubit/my_ads_cubit.dart';
import 'package:etmam/features/agencies/data/datasources/agencies_fake_data_source.dart';
import 'package:etmam/features/agencies/data/datasources/agencies_remote_data_source.dart';
import 'package:etmam/features/agencies/data/repositories/agencies_repository_impl.dart';
import 'package:etmam/features/agencies/domain/entities/agency.dart';
import 'package:etmam/features/agencies/domain/entities/distributor.dart';
import 'package:etmam/features/agencies/domain/entities/wholesale_product.dart';
import 'package:etmam/features/agencies/domain/repositories/agencies_repository.dart';
import 'package:etmam/features/agencies/presentation/cubit/agencies_cubit.dart';
import 'package:etmam/features/agencies/presentation/cubit/trade_details_cubit.dart';
import 'package:etmam/features/auction/data/datasources/auctions_fake_data_source.dart';
import 'package:etmam/features/auction/data/datasources/auctions_remote_data_source.dart';
import 'package:etmam/features/auction/data/datasources/deals_fake_data_source.dart';
import 'package:etmam/features/auction/data/datasources/deals_remote_data_source.dart';
import 'package:etmam/features/auction/data/repositories/auctions_repository_impl.dart';
import 'package:etmam/features/auction/data/repositories/deals_repository_impl.dart';
import 'package:etmam/features/auction/domain/entities/auction.dart';
import 'package:etmam/features/auction/domain/repositories/auctions_repository.dart';
import 'package:etmam/features/auction/domain/repositories/deals_repository.dart';
import 'package:etmam/features/auction/presentation/cubit/auction_details_cubit.dart';
import 'package:etmam/features/auction/presentation/cubit/deals_cubits.dart';
import 'package:etmam/features/auction/presentation/cubit/place_bid_cubit.dart';
import 'package:etmam/features/auth/data/datasources/auth_fake_data_source.dart';
import 'package:etmam/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:etmam/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:etmam/features/auth/domain/entities/account_type.dart';
import 'package:etmam/features/auth/domain/entities/otp_challenge.dart';
import 'package:etmam/features/auth/domain/repositories/auth_repository.dart';
import 'package:etmam/features/auth/presentation/account_type_ui.dart';
import 'package:etmam/features/auth/presentation/cubit/login_cubit.dart';
import 'package:etmam/features/auth/presentation/cubit/register_cubit.dart';
import 'package:etmam/features/auth/presentation/forgot_password/cubit/forgot_password_cubit.dart';
import 'package:etmam/features/auth/presentation/otp/cubit/otp_cubit.dart';
import 'package:etmam/features/chat/data/datasources/chat_fake_data_source.dart';
import 'package:etmam/features/chat/data/datasources/chat_remote_data_source.dart';
import 'package:etmam/features/chat/data/repositories/chat_repository_impl.dart';
import 'package:etmam/features/chat/domain/entities/chat.dart';
import 'package:etmam/features/chat/domain/repositories/chat_repository.dart';
import 'package:etmam/features/chat/presentation/cubit/chat_media_cubit.dart';
import 'package:etmam/features/chat/presentation/cubit/chats_cubit.dart';
import 'package:etmam/features/chat/presentation/cubit/conversation_cubit.dart';
import 'package:etmam/features/financing/data/datasources/financing_fake_data_source.dart';
import 'package:etmam/features/financing/data/datasources/financing_remote_data_source.dart';
import 'package:etmam/features/financing/data/repositories/financing_repository_impl.dart';
import 'package:etmam/features/financing/domain/entities/financier.dart';
import 'package:etmam/features/financing/domain/repositories/financing_repository.dart';
import 'package:etmam/features/financing/presentation/cubit/financier_profile_cubit.dart';
import 'package:etmam/features/financing/presentation/cubit/financing_cubit.dart';
import 'package:etmam/features/home/data/datasources/home_fake_data_source.dart';
import 'package:etmam/features/home/data/datasources/home_remote_data_source.dart';
import 'package:etmam/features/home/data/repositories/home_repository_impl.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';
import 'package:etmam/features/home/domain/repositories/home_repository.dart';
import 'package:etmam/features/home/presentation/cubit/add_story_cubit.dart';
import 'package:etmam/features/home/presentation/cubit/all_listings_cubit.dart';
import 'package:etmam/features/home/presentation/cubit/home_cubit.dart';
import 'package:etmam/features/industries/data/datasources/industries_fake_data_source.dart';
import 'package:etmam/features/industries/data/datasources/industries_remote_data_source.dart';
import 'package:etmam/features/industries/data/repositories/industries_repository_impl.dart';
import 'package:etmam/features/industries/domain/entities/saudi_factory.dart';
import 'package:etmam/features/industries/domain/repositories/industries_repository.dart';
import 'package:etmam/features/industries/presentation/cubit/factories_cubit.dart';
import 'package:etmam/features/notifications/data/datasources/notifications_fake_data_source.dart';
import 'package:etmam/features/notifications/data/datasources/notifications_remote_data_source.dart';
import 'package:etmam/features/notifications/data/repositories/notifications_repository_impl.dart';
import 'package:etmam/features/notifications/domain/repositories/notifications_repository.dart';
import 'package:etmam/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:etmam/features/profile/data/datasources/account_fake_data_source.dart';
import 'package:etmam/features/profile/data/datasources/account_remote_data_source.dart';
import 'package:etmam/features/profile/data/datasources/seller_fake_data_source.dart';
import 'package:etmam/features/profile/data/datasources/seller_remote_data_source.dart';
import 'package:etmam/features/profile/data/datasources/support_fake_data_source.dart';
import 'package:etmam/features/profile/data/datasources/support_remote_data_source.dart';
import 'package:etmam/features/profile/data/repositories/account_repository_impl.dart';
import 'package:etmam/features/profile/data/repositories/seller_repository_impl.dart';
import 'package:etmam/features/profile/data/repositories/support_repository_impl.dart';
import 'package:etmam/features/profile/domain/entities/account.dart';
import 'package:etmam/features/profile/domain/entities/seller_profile.dart';
import 'package:etmam/features/profile/domain/entities/support.dart';
import 'package:etmam/features/profile/domain/repositories/account_repository.dart';
import 'package:etmam/features/profile/domain/repositories/seller_repository.dart';
import 'package:etmam/features/profile/domain/repositories/support_repository.dart';
import 'package:etmam/features/profile/presentation/business_profile/business_flow_config.dart';
import 'package:etmam/features/profile/presentation/business_profile/cubit/business_profile_cubit.dart';
import 'package:etmam/features/profile/presentation/cubit/account_cubit.dart';
import 'package:etmam/features/profile/presentation/cubit/account_forms_cubits.dart';
import 'package:etmam/features/profile/presentation/cubit/following_cubit.dart';
import 'package:etmam/features/profile/presentation/cubit/notification_settings_cubit.dart';
import 'package:etmam/features/profile/presentation/cubit/seller_feedback_cubits.dart';
import 'package:etmam/features/profile/presentation/cubit/seller_listings_cubit.dart';
import 'package:etmam/features/profile/presentation/cubit/seller_profile_cubit.dart';
import 'package:etmam/features/profile/presentation/cubit/support_cubits.dart';
import 'package:etmam/features/profile/presentation/cubit/verification_cubits.dart';
import 'package:etmam/features/projects/data/datasources/projects_fake_data_source.dart';
import 'package:etmam/features/projects/data/datasources/projects_remote_data_source.dart';
import 'package:etmam/features/projects/data/repositories/projects_repository_impl.dart';
import 'package:etmam/features/projects/domain/entities/sale_project.dart';
import 'package:etmam/features/projects/domain/repositories/projects_repository.dart';
import 'package:etmam/features/projects/presentation/cubit/project_details_cubit.dart';
import 'package:etmam/features/projects/presentation/cubit/projects_cubit.dart';
import 'package:etmam/features/projects/presentation/cubit/projects_filter_cubit.dart';
import 'package:etmam/features/projects/presentation/projects_market.dart';
import 'package:etmam/features/rent/data/datasources/rentals_fake_data_source.dart';
import 'package:etmam/features/rent/data/datasources/rentals_remote_data_source.dart';
import 'package:etmam/features/rent/data/repositories/rentals_repository_impl.dart';
import 'package:etmam/features/rent/domain/entities/rental.dart';
import 'package:etmam/features/rent/domain/repositories/rentals_repository.dart';
import 'package:etmam/features/rent/presentation/cubit/rental_details_cubit.dart';
import 'package:etmam/features/rent/presentation/cubit/rentals_cubit.dart';
import 'package:etmam/features/rent/presentation/cubit/rentals_filter_cubit.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

final GetIt getIt = GetIt.instance;

/// كل قسم جديد إله دالة _registerXxx خاصة فيه.
Future<void> configureDependencies() async {
  await _registerCore();
  _registerAuth();
  _registerHome();
  _registerFinancing();
  _registerAgencies();
  _registerIndustries();
  _registerProjects();
  _registerAuctions();
  _registerDeals();
  _registerMyAds();
  _registerAddAd();
  _registerBusinessAds();
  _registerRentals();
  _registerSellers();
  _registerChat();
  _registerNotifications();
  _registerAccount();
}

Future<void> _registerCore() async {
  final prefs = await SharedPreferencesWithCache.create(
    cacheOptions: const SharedPreferencesWithCacheOptions(),
  );

  getIt
    ..registerSingleton<SharedPreferencesWithCache>(prefs)
    ..registerLazySingleton<FlutterSecureStorage>(() => const FlutterSecureStorage())
    ..registerLazySingleton<TokenStorage>(() => TokenStorage(getIt()))
    ..registerLazySingleton<SessionManager>(() => SessionManager(getIt(), getIt()))
    ..registerLazySingleton<MediaPicker>(MediaPicker.new)
    ..registerLazySingleton<MotivationalNotifications>(MotivationalNotifications.new)
    ..registerLazySingleton<Dio>(
      () => DioClient.create(getIt(), onUnauthorized: () => getIt<SessionManager>().logout()),
    );

  // نعرف من أول ما يفتح التطبيق إذا المستخدم مسجّل دخول أو زائر
  await getIt<SessionManager>().init();
}

void _registerAuth() {
  getIt
    ..registerLazySingleton<AuthRemoteDataSource>(
      () => Env.useFakeData ? AuthFakeDataSource() : AuthRemoteDataSourceImpl(getIt()),
    )
    ..registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(getIt(), getIt()))
    // Cubit دايماً Factory: نسخة جديدة لكل شاشة
    ..registerFactory<LoginCubit>(() => LoginCubit(getIt()))
    // param2: BusinessKind للحسابات التجارية (null للفرد)
    ..registerFactoryParam<RegisterCubit, AccountType, BusinessKind?>(
      (type, kind) => RegisterCubit(
        getIt(),
        accountType: type,
        businessKind: kind,
        initialCountry: getIt<SessionManager>().country,
      ),
    )
    ..registerFactoryParam<OtpCubit, OtpChallenge, void>(
      (challenge, _) => OtpCubit(getIt(), challenge: challenge),
    )
    ..registerFactory<ForgotPasswordCubit>(
      () => ForgotPasswordCubit(getIt(), initialCountry: getIt<SessionManager>().country),
    );
}

void _registerHome() {
  getIt
    // لما يجهز الـ API: FAKE_DATA=false (شوف Env.useFakeData) وما في ولا سطر تاني بيتغيّر
    ..registerLazySingleton<HomeRemoteDataSource>(
      () => Env.useFakeData ? HomeFakeDataSource() : HomeRemoteDataSourceImpl(getIt()),
    )
    ..registerLazySingleton<HomeRepository>(() => HomeRepositoryImpl(getIt()))
    ..registerFactory<HomeCubit>(() => HomeCubit(getIt(), getIt()))
    ..registerFactoryParam<AllListingsCubit, ListingKind?, void>(
      (kind, _) => AllListingsCubit(getIt(), getIt(), initialKind: kind),
    )
    ..registerFactoryParam<AddStoryCubit, String, void>(
      (firstImage, _) => AddStoryCubit(getIt(), getIt(), firstImage: firstImage),
    );
}

void _registerFinancing() {
  getIt
    ..registerLazySingleton<ExternalLauncher>(ExternalLauncher.new)
    ..registerLazySingleton<FinancingRemoteDataSource>(
      () => Env.useFakeData ? FinancingFakeDataSource() : FinancingRemoteDataSourceImpl(getIt()),
    )
    ..registerLazySingleton<FinancingRepository>(() => FinancingRepositoryImpl(getIt()))
    ..registerFactory<FinancingCubit>(
      () => FinancingCubit(getIt(), initialCountry: getIt<SessionManager>().country),
    )
    ..registerFactoryParam<FinancierProfileCubit, String, Financier?>(
      (id, initial) => FinancierProfileCubit(getIt(), id: id, initial: initial),
    );
}

void _registerAgencies() {
  getIt
    ..registerLazySingleton<AgenciesRemoteDataSource>(
      () => Env.useFakeData ? AgenciesFakeDataSource() : AgenciesRemoteDataSourceImpl(getIt()),
    )
    ..registerLazySingleton<AgenciesRepository>(() => AgenciesRepositoryImpl(getIt()))
    ..registerFactory<AgenciesCubit>(() => AgenciesCubit(getIt()))
    // التفاصيل بتفتح فوراً بالكرت (initial) وبتتحدّث من السيرفر
    ..registerFactoryParam<TradeDetailsCubit<Agency>, String, Agency?>(
      (id, initial) => TradeDetailsCubit<Agency>(() => getIt<AgenciesRepository>().getAgency(id), initial: initial),
    )
    ..registerFactoryParam<TradeDetailsCubit<Distributor>, String, Distributor?>(
      (id, initial) =>
          TradeDetailsCubit<Distributor>(() => getIt<AgenciesRepository>().getDistributor(id), initial: initial),
    )
    ..registerFactoryParam<TradeDetailsCubit<WholesaleProduct>, String, WholesaleProduct?>(
      (id, initial) =>
          TradeDetailsCubit<WholesaleProduct>(() => getIt<AgenciesRepository>().getProduct(id), initial: initial),
    );
}

void _registerIndustries() {
  getIt
    ..registerLazySingleton<IndustriesRemoteDataSource>(
      () => Env.useFakeData ? IndustriesFakeDataSource() : IndustriesRemoteDataSourceImpl(getIt()),
    )
    ..registerLazySingleton<IndustriesRepository>(() => IndustriesRepositoryImpl(getIt()))
    ..registerFactory<FactoriesCubit>(() => FactoriesCubit(getIt()))
    ..registerFactoryParam<TradeDetailsCubit<SaudiFactory>, String, SaudiFactory?>(
      (id, initial) =>
          TradeDetailsCubit<SaudiFactory>(() => getIt<IndustriesRepository>().getFactory(id), initial: initial),
    );
}

void _registerProjects() {
  getIt
    // الـ Fake بيتسجّل مرة وحدة عشان السوم يبني على نفس المشاريع
    ..registerLazySingleton<ProjectsFakeDataSource>(ProjectsFakeDataSource.new)
    ..registerLazySingleton<ProjectsRemoteDataSource>(
      () => Env.useFakeData ? getIt<ProjectsFakeDataSource>() : ProjectsRemoteDataSourceImpl(getIt()),
    )
    ..registerLazySingleton<ProjectsRepository>(() => ProjectsRepositoryImpl(getIt()))
    ..registerFactory<ProjectsCubit<SaleProject>>(
      () => ProjectsCubit<SaleProject>(getIt<ProjectsRepository>().getProjects, sort: ProjectsMarket.sale.defaultSort),
    )
    ..registerFactoryParam<ProjectsFilterCubit, ProjectsFilterArgs, void>(
      (args, _) => ProjectsFilterCubit(
        switch (args.market) {
          ProjectsMarket.sale => getIt<ProjectsRepository>().countProjects,
          ProjectsMarket.auction => getIt<AuctionsRepository>().countAuctions,
          ProjectsMarket.privateDeal || ProjectsMarket.sold => getIt<ProjectsRepository>(
            instanceName: args.market.name,
          ).countProjects,
        },
        initial: args.filter,
        defaultCountry: getIt<SessionManager>().country,
      ),
    )
    ..registerFactoryParam<ProjectDetailsCubit, String, SaleProject?>(
      (id, preview) => ProjectDetailsCubit(getIt(), id: id, preview: preview),
    );

  // المشاريع الخاصة وتم البيع: نفس الشاشات والريبو، بس كل وحدة على رابطها
  for (final (market, path) in [
    (ProjectsMarket.privateDeal, ApiEndpoints.privateProjects),
    (ProjectsMarket.sold, ApiEndpoints.soldProjects),
  ]) {
    getIt
      ..registerLazySingleton<ProjectsRepository>(
        () => ProjectsRepositoryImpl(
          Env.useFakeData ? getIt<ProjectsFakeDataSource>() : ProjectsRemoteDataSourceImpl(getIt(), basePath: path),
        ),
        instanceName: market.name,
      )
      ..registerFactory<ProjectsCubit<SaleProject>>(
        () => ProjectsCubit<SaleProject>(
          getIt<ProjectsRepository>(instanceName: market.name).getProjects,
          sort: market.defaultSort,
        ),
        instanceName: market.name,
      )
      ..registerFactoryParam<ProjectDetailsCubit, String, SaleProject?>(
        (id, preview) => ProjectDetailsCubit(
          getIt<ProjectsRepository>(instanceName: market.name),
          id: id,
          preview: preview,
        ),
        instanceName: market.name,
      );
  }
}

void _registerAuctions() {
  getIt
    ..registerLazySingleton<AuctionsRemoteDataSource>(
      () => Env.useFakeData
          ? AuctionsFakeDataSource(getIt<ProjectsFakeDataSource>())
          : AuctionsRemoteDataSourceImpl(getIt()),
    )
    ..registerLazySingleton<AuctionsRepository>(() => AuctionsRepositoryImpl(getIt()))
    ..registerFactory<ProjectsCubit<AuctionListing>>(
      () => ProjectsCubit<AuctionListing>(
        getIt<AuctionsRepository>().getAuctions,
        sort: ProjectsMarket.auction.defaultSort,
      ),
    )
    ..registerFactoryParam<AuctionDetailsCubit, String, SaleProject?>(
      (id, preview) => AuctionDetailsCubit(getIt(), id: id, preview: preview),
    )
    ..registerFactoryParam<PlaceBidCubit, String, AuctionInfo>(
      (id, auction) => PlaceBidCubit(getIt(), id: id, auction: auction),
    );
}

/// صفقاتي: مساوماتي وطلبات المساومة (DL01 / DL02).
void _registerDeals() {
  getIt
    ..registerLazySingleton<DealsRemoteDataSource>(
      () => Env.useFakeData
          ? DealsFakeDataSource(market: getIt<AuctionsRemoteDataSource>())
          : DealsRemoteDataSourceImpl(getIt()),
    )
    ..registerLazySingleton<DealsRepository>(() => DealsRepositoryImpl(getIt()))
    ..registerFactory<DealsCubit>(
      () => DealsCubit(
        getIt(),
        initialTab: getIt<SessionManager>().businessAccount == null ? DealsTab.myBids : DealsTab.business,
      ),
    )
    ..registerFactory<MyBidsCubit>(() => MyBidsCubit(getIt()))
    ..registerFactory<MyAuctionsCubit>(() => MyAuctionsCubit(getIt()))
    ..registerFactoryParam<MyBidDetailsCubit, String, void>(
      (id, _) => MyBidDetailsCubit(getIt(), auctionId: id),
    )
    ..registerFactoryParam<AuctionBidsCubit, String, void>(
      (id, _) => AuctionBidsCubit(getIt(), auctionId: id),
    );
}

/// صفقاتي: إعلاناتي وإدارة الإعلان (DL03 / DL04).
void _registerAddAd() {
  getIt
    ..registerLazySingleton<AddAdRemoteDataSource>(
      () => Env.useFakeData ? AddAdFakeDataSource() : AddAdRemoteDataSourceImpl(getIt()),
    )
    ..registerLazySingleton<AddAdRepository>(() => AddAdRepositoryImpl(getIt()))
    ..registerFactoryParam<AddAdFormCubit, AdTarget, void>((target, _) => AddAdFormCubit(getIt(), target))
    ..registerFactory<AdvertiserNameCubit>(() => AdvertiserNameCubit(getIt()));
}

/// إعلانات الحسابات التجارية (DL00 / DL00-1 / AD-AG / AD-DS / AD-PR / AD-FC).
void _registerBusinessAds() {
  getIt
    ..registerLazySingleton<BusinessAdsRemoteDataSource>(
      () => Env.useFakeData
          ? BusinessAdsFakeDataSource(kind: () => getIt<SessionManager>().businessAccount ?? BusinessKind.agency)
          : BusinessAdsRemoteDataSourceImpl(getIt()),
    )
    ..registerLazySingleton<BusinessAdsRepository>(() => BusinessAdsRepositoryImpl(getIt()))
    ..registerFactory<MyBusinessAdsCubit>(() => MyBusinessAdsCubit(getIt()))
    ..registerFactoryParam<BusinessAdCubit, BusinessAd, void>((ad, _) => BusinessAdCubit(getIt(), ad: ad))
    ..registerFactoryParam<BusinessAdFormCubit, BusinessKind, void>((kind, _) {
      final session = getIt<SessionManager>();
      return BusinessAdFormCubit(getIt(), kind: kind, company: session.businessName ?? '', country: session.country);
    });
}

void _registerMyAds() {
  getIt
    ..registerLazySingleton<MyAdsRemoteDataSource>(
      () => Env.useFakeData ? MyAdsFakeDataSource() : MyAdsRemoteDataSourceImpl(getIt()),
    )
    ..registerLazySingleton<MyAdsRepository>(() => MyAdsRepositoryImpl(getIt()))
    ..registerFactory<MyAdsCubit>(() => MyAdsCubit(getIt()))
    ..registerFactoryParam<MyAdCubit, MyAd, void>((ad, _) => MyAdCubit(getIt(), ad: ad));
}

/// الإعدادات · حسابي (ST01–ST19).
void _registerAccount() {
  getIt
    ..registerLazySingleton<AccountRemoteDataSource>(
      () => Env.useFakeData ? AccountFakeDataSource() : AccountRemoteDataSourceImpl(getIt()),
    )
    ..registerLazySingleton<AccountRepository>(() => AccountRepositoryImpl(getIt()))
    ..registerLazySingleton<SupportRemoteDataSource>(
      () => Env.useFakeData ? SupportFakeDataSource() : SupportRemoteDataSourceImpl(getIt()),
    )
    ..registerLazySingleton<SupportRepository>(() => SupportRepositoryImpl(getIt()))
    ..registerFactory<AccountCubit>(() => AccountCubit(getIt(), getIt()))
    ..registerFactoryParam<EditProfileCubit, MyAccount, void>(
      (account, _) => EditProfileCubit(getIt(), getIt(), account: account),
    )
    ..registerFactory<PhoneChangeCubit>(() => PhoneChangeCubit(getIt()))
    ..registerFactory<SecurityCubit>(() => SecurityCubit(getIt()))
    ..registerFactory<LoadCubit<AccountVerification>>(
      () => LoadCubit<AccountVerification>(
        () => getIt<AccountRepository>().getAccount().then((result) => result.map((account) => account.verification)),
      ),
    )
    ..registerFactory<CompleteProfileCubit>(
      () => CompleteProfileCubit(
        getIt(),
        getIt(),
        initialCountry: getIt<SessionManager>().nationality ?? getIt<SessionManager>().country,
      ),
    )
    ..registerFactoryParam<BusinessProfileCubit, BusinessKind, void>(
      (kind, _) => BusinessProfileCubit(
        getIt(),
        config: BusinessFlowConfig(kind),
        initialCountry: getIt<SessionManager>().nationality ?? getIt<SessionManager>().country,
      ),
    )
    ..registerFactory<IdentityUploadCubit>(() => IdentityUploadCubit(getIt(), getIt()))
    ..registerFactory<SelfieCubit>(() => SelfieCubit(getIt(), getIt()))
    ..registerFactory<NotificationSettingsCubit>(() => NotificationSettingsCubit(getIt(), getIt()))
    ..registerFactory<HelpCenterCubit>(() => HelpCenterCubit(getIt()))
    ..registerFactory<LoadCubit<SupportContact>>(() => LoadCubit<SupportContact>(getIt<SupportRepository>().getContact))
    ..registerFactoryParam<LoadCubit<LegalDocument>, LegalDocumentType, void>(
      (type, _) => LoadCubit<LegalDocument>(() => getIt<SupportRepository>().getLegal(type)),
    )
    ..registerFactory<ReportsCubit>(() => ReportsCubit(getIt()))
    ..registerFactoryParam<ReportDetailsCubit, String, void>((id, _) => ReportDetailsCubit(getIt(), reportId: id));
}

void _registerRentals() {
  getIt
    ..registerLazySingleton<RentalsRemoteDataSource>(
      () => Env.useFakeData ? RentalsFakeDataSource() : RentalsRemoteDataSourceImpl(getIt()),
    )
    ..registerLazySingleton<RentalsRepository>(() => RentalsRepositoryImpl(getIt()))
    ..registerFactory<RentalsCubit>(() => RentalsCubit(getIt()))
    ..registerFactoryParam<RentalsFilterCubit, RentalsFilter, void>(
      (initial, _) => RentalsFilterCubit(getIt(), initial: initial, defaultCountry: getIt<SessionManager>().country),
    )
    ..registerFactoryParam<RentalDetailsCubit, String, RentListing?>(
      (id, preview) => RentalDetailsCubit(getIt(), id: id, preview: preview),
    );
}

/// بروفايل البائع (SP01–SP10).
void _registerSellers() {
  getIt
    ..registerLazySingleton<SellerRemoteDataSource>(
      () => Env.useFakeData ? SellerFakeDataSource() : SellerRemoteDataSourceImpl(getIt()),
    )
    ..registerLazySingleton<SellerRepository>(() => SellerRepositoryImpl(getIt()))
    ..registerFactoryParam<SellerProfileCubit, String, SellerProfile?>(
      (sellerId, initial) => SellerProfileCubit(getIt(), sellerId: sellerId, initial: initial),
    )
    // param2 = عدد الكروت بالصفحة (4 بالبروفايل، 12 بكل الإعلانات)
    ..registerFactoryParam<SellerListingsCubit, String, int>(
      (sellerId, perPage) => SellerListingsCubit(getIt(), sellerId: sellerId, perPage: perPage),
    )
    ..registerFactoryParam<SellerReviewsCubit, String, void>(
      (sellerId, _) => SellerReviewsCubit(getIt(), sellerId: sellerId),
    )
    ..registerFactory<FollowingCubit>(() => FollowingCubit(getIt()))
    ..registerFactoryParam<RateSellerCubit, String, String?>(
      (sellerId, dealId) => RateSellerCubit(getIt(), sellerId: sellerId, dealId: dealId),
    )
    ..registerFactoryParam<ReportSellerCubit, String, void>(
      (sellerId, _) => ReportSellerCubit(getIt(), sellerId: sellerId),
    );
}

/// الشات (CH01–CH16 و CHD01–CHD02).
void _registerChat() {
  getIt
    ..registerLazySingleton<ChatRemoteDataSource>(
      () => Env.useFakeData ? ChatFakeDataSource() : ChatRemoteDataSourceImpl(getIt()),
    )
    ..registerLazySingleton<ChatRepository>(() => ChatRepositoryImpl(getIt()))
    ..registerFactory<ChatsCubit>(() => ChatsCubit(getIt()))
    ..registerFactoryParam<ConversationCubit, String, ChatListingRef?>(
      (userId, listing) => ConversationCubit(getIt(), userId: userId, listing: listing),
    )
    ..registerFactoryParam<ChatMediaCubit, String, void>(
      (conversationId, _) => ChatMediaCubit(getIt(), conversationId: conversationId),
    );
}

/// الإشعارات (NT01–NT02).
void _registerNotifications() {
  getIt
    ..registerLazySingleton<NotificationsRemoteDataSource>(
      () => Env.useFakeData ? NotificationsFakeDataSource() : NotificationsRemoteDataSourceImpl(getIt()),
    )
    ..registerLazySingleton<NotificationsRepository>(() => NotificationsRepositoryImpl(getIt()))
    ..registerFactory<NotificationsCubit>(() => NotificationsCubit(getIt()));
}
