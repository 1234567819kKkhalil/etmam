import 'dart:async';

import 'package:etmam/core/di/injection.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/session/session_manager.dart';
import 'package:etmam/core/theme/app_theme.dart';
import 'package:etmam/features/ads/domain/entities/ad_draft.dart';
import 'package:etmam/features/ads/domain/entities/business_ad.dart';
import 'package:etmam/features/ads/domain/entities/my_ad.dart';
import 'package:etmam/features/ads/presentation/cubit/add_ad_form_cubit.dart';
import 'package:etmam/features/ads/presentation/cubit/advertiser_name_cubit.dart';
import 'package:etmam/features/ads/presentation/cubit/business_ad_form_cubit.dart';
import 'package:etmam/features/ads/presentation/cubit/business_ads_cubits.dart';
import 'package:etmam/features/ads/presentation/cubit/my_ads_cubit.dart';
import 'package:etmam/features/ads/presentation/pages/add_ad_category_page.dart';
import 'package:etmam/features/ads/presentation/pages/add_ad_form_page.dart';
import 'package:etmam/features/ads/presentation/pages/add_ad_rent_type_page.dart';
import 'package:etmam/features/ads/presentation/pages/add_ad_type_page.dart';
import 'package:etmam/features/ads/presentation/pages/business_ad_form_page.dart';
import 'package:etmam/features/ads/presentation/pages/my_ad_details_page.dart';
import 'package:etmam/features/ads/presentation/pages/my_business_ad_page.dart';
import 'package:etmam/features/agencies/domain/entities/agency.dart';
import 'package:etmam/features/agencies/domain/entities/distributor.dart';
import 'package:etmam/features/agencies/domain/entities/wholesale_product.dart';
import 'package:etmam/features/agencies/presentation/cubit/agencies_cubit.dart';
import 'package:etmam/features/agencies/presentation/cubit/trade_details_cubit.dart';
import 'package:etmam/features/agencies/presentation/pages/agencies_page.dart';
import 'package:etmam/features/agencies/presentation/pages/agency_details_page.dart';
import 'package:etmam/features/agencies/presentation/pages/distributor_details_page.dart';
import 'package:etmam/features/agencies/presentation/pages/product_details_page.dart';
import 'package:etmam/features/auction/domain/entities/auction.dart';
import 'package:etmam/features/auction/domain/entities/deals.dart';
import 'package:etmam/features/auction/presentation/cubit/auction_details_cubit.dart';
import 'package:etmam/features/auction/presentation/cubit/deals_cubits.dart';
import 'package:etmam/features/auction/presentation/pages/accepted_bid_page.dart';
import 'package:etmam/features/auction/presentation/pages/auction_bids_page.dart';
import 'package:etmam/features/auction/presentation/pages/auction_details_page.dart';
import 'package:etmam/features/auction/presentation/pages/deals_page.dart';
import 'package:etmam/features/auction/presentation/pages/my_bid_details_page.dart';
import 'package:etmam/features/auction/presentation/widgets/auction_card_extras.dart';
import 'package:etmam/features/auction/presentation/widgets/my_auction_owner.dart';
import 'package:etmam/features/auth/domain/entities/account_type.dart';
import 'package:etmam/features/auth/presentation/account_type_ui.dart';
import 'package:etmam/features/auth/presentation/cubit/login_cubit.dart';
import 'package:etmam/features/auth/presentation/cubit/register_cubit.dart';
import 'package:etmam/features/auth/presentation/forgot_password/cubit/forgot_password_cubit.dart';
import 'package:etmam/features/auth/presentation/forgot_password/pages/forgot_password_page.dart';
import 'package:etmam/features/auth/presentation/otp/cubit/otp_cubit.dart';
import 'package:etmam/features/auth/presentation/otp/pages/otp_page.dart';
import 'package:etmam/features/auth/presentation/pages/account_ready_page.dart';
import 'package:etmam/features/auth/presentation/pages/account_type_page.dart';
import 'package:etmam/features/auth/presentation/pages/login_page.dart';
import 'package:etmam/features/auth/presentation/pages/register_page.dart';
import 'package:etmam/features/chat/domain/entities/chat.dart';
import 'package:etmam/features/chat/presentation/chat_actions.dart';
import 'package:etmam/features/chat/presentation/cubit/chat_media_cubit.dart';
import 'package:etmam/features/chat/presentation/cubit/chats_cubit.dart';
import 'package:etmam/features/chat/presentation/cubit/conversation_cubit.dart';
import 'package:etmam/features/chat/presentation/pages/chat_media_page.dart';
import 'package:etmam/features/chat/presentation/pages/chats_page.dart';
import 'package:etmam/features/chat/presentation/pages/conversation_page.dart';
import 'package:etmam/features/financing/domain/entities/financier.dart';
import 'package:etmam/features/financing/presentation/cubit/financier_profile_cubit.dart';
import 'package:etmam/features/financing/presentation/cubit/financing_cubit.dart';
import 'package:etmam/features/financing/presentation/pages/financier_profile_page.dart';
import 'package:etmam/features/financing/presentation/pages/financing_page.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';
import 'package:etmam/features/home/presentation/cubit/add_story_cubit.dart';
import 'package:etmam/features/home/presentation/cubit/all_listings_cubit.dart';
import 'package:etmam/features/home/presentation/cubit/home_cubit.dart';
import 'package:etmam/features/home/presentation/pages/add_story_page.dart';
import 'package:etmam/features/home/presentation/pages/all_listings_page.dart';
import 'package:etmam/features/home/presentation/pages/home_page.dart';
import 'package:etmam/features/home/presentation/pages/story_viewer_page.dart';
import 'package:etmam/features/industries/domain/entities/saudi_factory.dart';
import 'package:etmam/features/industries/presentation/cubit/factories_cubit.dart';
import 'package:etmam/features/industries/presentation/pages/factory_details_page.dart';
import 'package:etmam/features/industries/presentation/pages/industries_page.dart';
import 'package:etmam/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:etmam/features/notifications/presentation/pages/notifications_page.dart';
import 'package:etmam/features/onboarding/presentation/pages/splash_page.dart';
import 'package:etmam/features/onboarding/presentation/pages/welcome_page.dart';
import 'package:etmam/features/profile/domain/entities/account.dart';
import 'package:etmam/features/profile/domain/entities/seller_profile.dart';
import 'package:etmam/features/profile/domain/entities/support.dart';
import 'package:etmam/features/profile/presentation/business_profile/cubit/business_profile_cubit.dart';
import 'package:etmam/features/profile/presentation/business_profile/pages/business_profile_page.dart';
import 'package:etmam/features/profile/presentation/cubit/account_cubit.dart';
import 'package:etmam/features/profile/presentation/cubit/account_forms_cubits.dart';
import 'package:etmam/features/profile/presentation/cubit/following_cubit.dart';
import 'package:etmam/features/profile/presentation/cubit/notification_settings_cubit.dart';
import 'package:etmam/features/profile/presentation/cubit/seller_listings_cubit.dart';
import 'package:etmam/features/profile/presentation/cubit/seller_profile_cubit.dart';
import 'package:etmam/features/profile/presentation/cubit/support_cubits.dart';
import 'package:etmam/features/profile/presentation/cubit/verification_cubits.dart';
import 'package:etmam/features/profile/presentation/pages/account_page.dart';
import 'package:etmam/features/profile/presentation/pages/change_phone_page.dart';
import 'package:etmam/features/profile/presentation/pages/complete_profile_page.dart';
import 'package:etmam/features/profile/presentation/pages/contact_legal_pages.dart';
import 'package:etmam/features/profile/presentation/pages/edit_profile_page.dart';
import 'package:etmam/features/profile/presentation/pages/following_page.dart';
import 'package:etmam/features/profile/presentation/pages/help_center_page.dart';
import 'package:etmam/features/profile/presentation/pages/identity_upload_page.dart';
import 'package:etmam/features/profile/presentation/pages/muted_sellers_page.dart';
import 'package:etmam/features/profile/presentation/pages/my_reports_page.dart';
import 'package:etmam/features/profile/presentation/pages/notification_settings_page.dart';
import 'package:etmam/features/profile/presentation/pages/preferences_pages.dart';
import 'package:etmam/features/profile/presentation/pages/report_details_page.dart';
import 'package:etmam/features/profile/presentation/pages/security_page.dart';
import 'package:etmam/features/profile/presentation/pages/selfie_page.dart';
import 'package:etmam/features/profile/presentation/pages/seller_listings_page.dart';
import 'package:etmam/features/profile/presentation/pages/seller_profile_page.dart';
import 'package:etmam/features/profile/presentation/pages/verification_page.dart';
import 'package:etmam/features/profile/presentation/pages/verification_sent_page.dart';
import 'package:etmam/features/projects/domain/entities/projects_query.dart';
import 'package:etmam/features/projects/domain/entities/sale_project.dart';
import 'package:etmam/features/projects/presentation/cubit/project_details_cubit.dart';
import 'package:etmam/features/projects/presentation/cubit/projects_cubit.dart';
import 'package:etmam/features/projects/presentation/cubit/projects_filter_cubit.dart';
import 'package:etmam/features/projects/presentation/pages/private_project_details_page.dart';
import 'package:etmam/features/projects/presentation/pages/project_details_page.dart';
import 'package:etmam/features/projects/presentation/pages/projects_filter_page.dart';
import 'package:etmam/features/projects/presentation/pages/projects_page.dart';
import 'package:etmam/features/projects/presentation/projects_market.dart';
import 'package:etmam/features/projects/presentation/widgets/market_card_extras.dart';
import 'package:etmam/features/rent/domain/entities/rental.dart';
import 'package:etmam/features/rent/presentation/cubit/rental_details_cubit.dart';
import 'package:etmam/features/rent/presentation/cubit/rentals_cubit.dart';
import 'package:etmam/features/rent/presentation/cubit/rentals_filter_cubit.dart';
import 'package:etmam/features/rent/presentation/pages/rental_details_page.dart';
import 'package:etmam/features/rent/presentation/pages/rentals_filter_page.dart';
import 'package:etmam/features/rent/presentation/pages/rentals_page.dart';
import 'package:etmam/features/shell/presentation/main_shell.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

abstract final class AppRouter {
  static final GlobalKey<NavigatorState> _rootKey = GlobalKey<NavigatorState>(debugLabel: 'root');

  static final GoRouter router = GoRouter(
    navigatorKey: _rootKey,
    initialLocation: AppRoutes.splash,
    // أي تغيير بالجلسة (دخول / خروج / 401) بيعيد فحص الـ Guard
    refreshListenable: getIt<SessionManager>(),
    redirect: (context, state) {
      final session = getIt<SessionManager>();
      if (AppRoutes.isProtected(state.matchedLocation) && session.isGuest) {
        // بنرجّعه لنفس الشاشة بعد ما يسجّل دخول
        return Uri(path: AppRoutes.login, queryParameters: {'from': state.uri.toString()}).toString();
      }
      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: AppRoutes.welcome,
        pageBuilder: (context, state) => _dissolve(state, const WelcomePage(), milliseconds: 400),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => BlocProvider(
          create: (_) => getIt<LoginCubit>(),
          child: LoginPage(redirectTo: state.uri.queryParameters['from']),
        ),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        pageBuilder: (context, state) => _dissolve(
          state,
          BlocProvider(create: (_) => getIt<ForgotPasswordCubit>(), child: const ForgotPasswordPage()),
        ),
      ),
      GoRoute(path: AppRoutes.accountType, builder: (context, state) => const AccountTypePage()),
      GoRoute(
        path: AppRoutes.register,
        pageBuilder: (context, state) {
          final type = AccountType.fromApi(state.uri.queryParameters['type']);
          final kindValue = state.uri.queryParameters['kind'];
          final kind = type.isBusiness ? BusinessKind.fromApi(kindValue) : null;
          return _dissolve(
            state,
            BlocProvider(
              create: (_) => getIt<RegisterCubit>(param1: type, param2: kind),
              child: const SignUpFieldsTheme(child: RegisterPage()),
            ),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.verifyOtp,
        // الصفحة بتحتاج بيانات من الخطوات، فبترجع لاختيار النوع إذا انفتحت بدونها
        // (وإذا خلص التحقق وسجّل دخوله، للرئيسية)
        redirect: (context, state) {
          if (state.extra is OtpArgs) return null;
          return getIt<SessionManager>().isLoggedIn ? AppRoutes.home : AppRoutes.accountType;
        },
        pageBuilder: (context, state) {
          final args = state.extra! as OtpArgs;
          return _dissolve(
            state,
            BlocProvider(
              create: (_) => getIt<OtpCubit>(param1: args.challenge),
              child: OtpPage(args: args),
            ),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.accountReady,
        redirect: (context, state) => state.extra is AccountReadyArgs ? null : AppRoutes.home,
        pageBuilder: (context, state) =>
            _dissolve(state, AccountReadyPage(args: state.extra! as AccountReadyArgs), milliseconds: 300),
      ),
      // ---------- التابات (البوتم نفيجيشن) ----------
      StatefulShellRoute.indexedStack(
        // الـ HomeCubit فوق التابات عشان عدّاد الرسائل بالبوتم نفيجيشن
        builder: (context, state, shell) => BlocProvider(
          create: (_) {
            final cubit = getIt<HomeCubit>();
            unawaited(cubit.load());
            return cubit;
          },
          child: MainShell(shell: shell),
        ),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.home,
                pageBuilder: (context, state) => _dissolve(state, const HomePage(), milliseconds: 300),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.deals,
                pageBuilder: (context, state) => _dissolve(
                  state,
                  MultiBlocProvider(
                    providers: [
                      BlocProvider(
                        create: (_) {
                          final cubit = getIt<DealsCubit>();
                          unawaited(cubit.loadSummary());
                          return cubit;
                        },
                      ),
                      BlocProvider(
                        create: (_) {
                          final cubit = getIt<MyBidsCubit>();
                          unawaited(cubit.load());
                          return cubit;
                        },
                      ),
                      BlocProvider(
                        create: (_) {
                          final cubit = getIt<MyAuctionsCubit>();
                          unawaited(cubit.load());
                          return cubit;
                        },
                      ),
                      BlocProvider(
                        create: (_) {
                          final cubit = getIt<MyAdsCubit>();
                          unawaited(cubit.load());
                          return cubit;
                        },
                      ),
                      // الحسابات التجارية بس (تاب DL00)
                      if (getIt<SessionManager>().businessAccount != null)
                        BlocProvider(
                          create: (_) {
                            final cubit = getIt<MyBusinessAdsCubit>();
                            unawaited(cubit.load());
                            return cubit;
                          },
                        ),
                    ],
                    child: const DealsPage(),
                  ),
                  milliseconds: 300,
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.messages,
                pageBuilder: (context, state) => _dissolve(
                  state,
                  BlocProvider(
                    create: (_) {
                      final cubit = getIt<ChatsCubit>();
                      unawaited(cubit.load());
                      return cubit;
                    },
                    child: const ChatsPage(),
                  ),
                  milliseconds: 300,
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.profile,
                pageBuilder: (context, state) => _dissolve(
                  state,
                  BlocProvider(
                    create: (_) {
                      final cubit = getIt<AccountCubit>();
                      unawaited(cubit.load());
                      return cubit;
                    },
                    child: const AccountPage(),
                  ),
                  milliseconds: 300,
                ),
              ),
            ],
          ),
        ],
      ),

      // ---------- القصص ----------
      GoRoute(
        path: AppRoutes.stories,
        redirect: (context, state) => state.extra is StoryViewerArgs ? null : AppRoutes.home,
        pageBuilder: (context, state) => _zoom(state, StoryViewerPage(args: state.extra! as StoryViewerArgs)),
      ),
      GoRoute(
        path: AppRoutes.addStory,
        redirect: (context, state) => state.extra is String ? null : AppRoutes.home,
        pageBuilder: (context, state) => _zoom(
          state,
          BlocProvider(
            create: (_) => getIt<AddStoryCubit>(param1: state.extra! as String),
            child: const AddStoryPage(),
          ),
        ),
      ),

      // ---------- أضف إعلانك (AD01 ← AD03 / AR01 ← البيانات) ----------
      GoRoute(
        path: AppRoutes.addListing,
        pageBuilder: (context, state) => _dissolve(
          state,
          BlocProvider(
            create: (_) {
              final cubit = getIt<AdvertiserNameCubit>();
              unawaited(cubit.check());
              return cubit;
            },
            child: const AddAdTypePage(),
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.addListingCategory,
        redirect: (context, state) => state.extra is AdType ? null : AppRoutes.addListing,
        pageBuilder: (context, state) => _dissolve(state, AddAdCategoryPage(type: state.extra! as AdType)),
      ),
      GoRoute(
        path: AppRoutes.addListingRentType,
        pageBuilder: (context, state) => _dissolve(state, const AddAdRentTypePage()),
      ),
      GoRoute(
        path: AppRoutes.addBusinessListing,
        redirect: (context, state) => state.extra is BusinessKind ? null : AppRoutes.addListing,
        pageBuilder: (context, state) => _dissolve(
          state,
          BlocProvider(
            create: (_) => getIt<BusinessAdFormCubit>(param1: state.extra! as BusinessKind),
            child: const BusinessAdFormPage(),
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.addListingForm,
        redirect: (context, state) => state.extra is AdTarget ? null : AppRoutes.addListing,
        pageBuilder: (context, state) => _dissolve(
          state,
          BlocProvider(
            create: (_) {
              final cubit = getIt<AddAdFormCubit>(param1: state.extra! as AdTarget);
              unawaited(cubit.load());
              return cubit;
            },
            child: const AddAdFormPage(),
          ),
        ),
      ),

      // ---------- التمويل والحلول المالية ----------
      GoRoute(
        path: AppRoutes.financing,
        pageBuilder: (context, state) => _dissolve(
          state,
          BlocProvider(
            create: (_) {
              final cubit = getIt<FinancingCubit>();
              unawaited(cubit.load());
              return cubit;
            },
            child: const FinancingPage(),
          ),
        ),
      ),
      GoRoute(
        path: '${AppRoutes.financier}/:id',
        pageBuilder: (context, state) => _dissolve(
          state,
          BlocProvider(
            create: (_) {
              // الكرت بيبعت الممول كـ extra عشان الملف يفتح فوراً، وبعدين بيتحدّث من السيرفر
              final initial = state.extra is Financier ? state.extra! as Financier : null;
              final cubit = getIt<FinancierProfileCubit>(param1: state.pathParameters['id'], param2: initial);
              unawaited(cubit.load());
              return cubit;
            },
            child: const FinancierProfilePage(),
          ),
        ),
      ),

      // ---------- الوكالات والتوزيع ----------
      GoRoute(
        path: AppRoutes.agencies,
        pageBuilder: (context, state) => _dissolve(
          state,
          BlocProvider(
            create: (_) {
              final cubit = getIt<AgenciesCubit>();
              unawaited(cubit.load());
              return cubit;
            },
            child: const AgenciesPage(),
          ),
        ),
      ),
      GoRoute(
        path: '${AppRoutes.agency}/:id',
        pageBuilder: (context, state) => _dissolve(
          state,
          _tradeDetails<Agency>(state, const AgencyDetailsPage()),
        ),
      ),
      GoRoute(
        path: '${AppRoutes.distributor}/:id',
        pageBuilder: (context, state) => _dissolve(
          state,
          _tradeDetails<Distributor>(state, const DistributorDetailsPage()),
        ),
      ),
      GoRoute(
        path: '${AppRoutes.wholesaleProduct}/:id',
        pageBuilder: (context, state) => _dissolve(
          state,
          _tradeDetails<WholesaleProduct>(state, const ProductDetailsPage()),
        ),
      ),

      // ---------- الصناعات والمنتجات السعودية ----------
      GoRoute(
        path: AppRoutes.saudiIndustries,
        pageBuilder: (context, state) => _dissolve(
          state,
          BlocProvider(
            create: (_) {
              final cubit = getIt<FactoriesCubit>();
              unawaited(cubit.load());
              return cubit;
            },
            child: const IndustriesPage(),
          ),
        ),
      ),
      GoRoute(
        path: '${AppRoutes.saudiFactory}/:id',
        pageBuilder: (context, state) => _dissolve(
          state,
          _tradeDetails<SaudiFactory>(state, const FactoryDetailsPage()),
        ),
      ),

      // ---------- مشاريع البيع والتقبيل والسوم المباشر (نفس الشاشات) ----------
      GoRoute(
        path: AppRoutes.projects,
        pageBuilder: (context, state) => _dissolve(
          state,
          BlocProvider(
            create: (_) {
              final cubit = getIt<ProjectsCubit<SaleProject>>();
              // من شاشة البحث بالرئيسية بييجي الفلتر وكلمة البحث جاهزين
              final search = state.extra is ProjectsSearchArgs ? state.extra! as ProjectsSearchArgs : null;
              unawaited(search == null ? cubit.load() : cubit.start(filter: search.filter, search: search.search));
              return cubit;
            },
            child: const ProjectsPage<SaleProject>(market: ProjectsMarket.sale),
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.auctions,
        pageBuilder: (context, state) => _dissolve(
          state,
          BlocProvider(
            create: (_) {
              final cubit = getIt<ProjectsCubit<AuctionListing>>();
              unawaited(cubit.load());
              return cubit;
            },
            child: const ProjectsPage<AuctionListing>(market: ProjectsMarket.auction, cardExtras: auctionCardExtras),
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.projectsFilter,
        redirect: (context, state) => state.extra is ProjectsFilterArgs ? null : AppRoutes.projects,
        pageBuilder: (context, state) {
          // السوق والفلتر الحالي بييجوا من القائمة، وبيرجع الجديد بـ pop
          final args = state.extra! as ProjectsFilterArgs;
          return _slideUp(
            state,
            BlocProvider(
              create: (_) {
                final cubit = getIt<ProjectsFilterCubit>(param1: args);
                unawaited(cubit.refreshCount());
                return cubit;
              },
              child: ProjectsFilterPage(market: args.market),
            ),
          );
        },
      ),
      // ---------- المشاريع الخاصة وتم البيع (نفس شاشات المشاريع) ----------
      for (final (market, path, extras) in [
        (ProjectsMarket.privateDeal, AppRoutes.privateProjects, privateCardExtras),
        (ProjectsMarket.sold, AppRoutes.soldProjects, soldCardExtras),
      ])
        GoRoute(
          path: path,
          pageBuilder: (context, state) => _dissolve(
            state,
            BlocProvider(
              create: (_) {
                final cubit = getIt<ProjectsCubit<SaleProject>>(instanceName: market.name);
                unawaited(cubit.load());
                return cubit;
              },
              child: ProjectsPage<SaleProject>(market: market, cardExtras: extras),
            ),
          ),
        ),
      for (final (market, path) in [
        (ProjectsMarket.privateDeal, AppRoutes.privateProject),
        (ProjectsMarket.sold, AppRoutes.soldProject),
      ])
        GoRoute(
          path: '$path/:id',
          pageBuilder: (context, state) => _dissolve(
            state,
            BlocProvider(
              create: (_) {
                final preview = state.extra is SaleProject ? state.extra! as SaleProject : null;
                final cubit = getIt<ProjectDetailsCubit>(
                  instanceName: market.name,
                  param1: state.pathParameters['id'],
                  param2: preview,
                );
                unawaited(cubit.load());
                return cubit;
              },
              child: market == ProjectsMarket.sold
                  ? const ProjectDetailsPage(sold: true)
                  : const PrivateProjectDetailsPage(),
            ),
            milliseconds: 300,
          ),
        ),

      // ---------- الإيجار ----------
      GoRoute(
        path: AppRoutes.rentals,
        pageBuilder: (context, state) => _dissolve(
          state,
          BlocProvider(
            create: (_) {
              final cubit = getIt<RentalsCubit>();
              unawaited(cubit.load());
              return cubit;
            },
            child: const RentalsPage(),
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.rentalsFilter,
        pageBuilder: (context, state) => _slideUp(
          state,
          BlocProvider(
            create: (_) {
              final initial = state.extra is RentalsFilter ? state.extra! as RentalsFilter : const RentalsFilter();
              final cubit = getIt<RentalsFilterCubit>(param1: initial);
              unawaited(cubit.refreshCount());
              return cubit;
            },
            child: const RentalsFilterPage(),
          ),
        ),
      ),
      GoRoute(
        path: '${AppRoutes.rental}/:id',
        pageBuilder: (context, state) => _dissolve(
          state,
          BlocProvider(
            create: (_) {
              final preview = state.extra is RentListing ? state.extra! as RentListing : null;
              final cubit = getIt<RentalDetailsCubit>(param1: state.pathParameters['id'], param2: preview);
              unawaited(cubit.load());
              return cubit;
            },
            child: const RentalDetailsPage(),
          ),
          milliseconds: 300,
        ),
      ),
      GoRoute(
        path: '${AppRoutes.auctions}/:id',
        pageBuilder: (context, state) => _dissolve(
          state,
          BlocProvider(
            create: (_) {
              final preview = state.extra is SaleProject ? state.extra! as SaleProject : null;
              final cubit = getIt<AuctionDetailsCubit>(param1: state.pathParameters['id'], param2: preview);
              unawaited(cubit.load());
              return cubit;
            },
            child: const AuctionDetailsPage(),
          ),
          milliseconds: 300,
        ),
      ),
      GoRoute(
        path: '${AppRoutes.project}/:id',
        pageBuilder: (context, state) => _dissolve(
          state,
          BlocProvider(
            create: (_) {
              // الكرت بيبعت المشروع كـ extra عشان الصورة تطير فوراً لحد ما توصل التفاصيل
              final preview = state.extra is SaleProject ? state.extra! as SaleProject : null;
              final cubit = getIt<ProjectDetailsCubit>(param1: state.pathParameters['id'], param2: preview);
              unawaited(cubit.load());
              return cubit;
            },
            child: const ProjectDetailsPage(),
          ),
          milliseconds: 300,
        ),
      ),

      // ---------- بروفايل البائع (SP01) وكل إعلاناته (SP02) ----------
      GoRoute(
        path: '${AppRoutes.seller}/:id',
        pageBuilder: (context, state) {
          final sellerId = state.pathParameters['id']!;
          return _dissolve(
            state,
            MultiBlocProvider(
              providers: [
                BlocProvider(
                  create: (_) {
                    final cubit = getIt<SellerProfileCubit>(param1: sellerId);
                    unawaited(cubit.load());
                    return cubit;
                  },
                ),
                BlocProvider(
                  create: (_) {
                    // البروفايل بيعرض أول 4 إعلانات بس، والباقي بـ«عرض كل الإعلانات»
                    final cubit = getIt<SellerListingsCubit>(param1: sellerId, param2: 4);
                    unawaited(cubit.load());
                    return cubit;
                  },
                ),
              ],
              child: const SellerProfilePage(),
            ),
            milliseconds: 300,
          );
        },
        routes: [
          GoRoute(
            path: 'listings',
            pageBuilder: (context, state) {
              final sellerId = state.pathParameters['id']!;
              final kind = state.uri.queryParameters['kind'];
              final initial = state.extra is SellerProfile ? state.extra! as SellerProfile : null;
              return _dissolve(
                state,
                MultiBlocProvider(
                  providers: [
                    BlocProvider(
                      create: (_) {
                        final cubit = getIt<SellerProfileCubit>(param1: sellerId, param2: initial);
                        if (initial == null) unawaited(cubit.load());
                        return cubit;
                      },
                    ),
                    BlocProvider(
                      create: (_) {
                        final cubit = getIt<SellerListingsCubit>(param1: sellerId, param2: 12);
                        // جاي من تاب «تم البيع» أو شيب نوع معيّن؟ بنفتح عليه مباشرة
                        unawaited(kind == null ? cubit.load() : cubit.selectKind(ListingKind.fromApi(kind)));
                        return cubit;
                      },
                    ),
                  ],
                  child: const SellerListingsPage(),
                ),
              );
            },
          ),
        ],
      ),

      // ---------- المحادثة (CH02–CH16 و CHD01–CHD02) ----------
      GoRoute(
        path: '${AppRoutes.chat}/:id',
        pageBuilder: (context, state) {
          final userId = state.pathParameters['id']!;
          // جاي من صفحة إعلان؟ المحادثة بتبدأ بكرته (CHD01)
          final listing = state.extra is ChatListingRef ? state.extra! as ChatListingRef : null;
          return _dissolve(
            state,
            BlocProvider(
              create: (_) {
                final cubit = getIt<ConversationCubit>(param1: userId, param2: listing);
                unawaited(cubit.load());
                return cubit;
              },
              child: const ConversationPage(),
            ),
            milliseconds: 300,
          );
        },
        routes: [
          GoRoute(
            path: 'media',
            redirect: (context, state) =>
                state.extra is ChatMediaArgs ? null : AppRoutes.chatWith(state.pathParameters['id']!),
            pageBuilder: (context, state) {
              final args = state.extra! as ChatMediaArgs;
              return _dissolve(
                state,
                BlocProvider(
                  create: (_) {
                    final cubit = getIt<ChatMediaCubit>(param1: args.conversationId);
                    unawaited(cubit.load());
                    return cubit;
                  },
                  child: ChatMediaPage(userName: args.userName),
                ),
              );
            },
          ),
        ],
      ),

      // ---------- المتابَعين (FO01–FO04) ----------
      GoRoute(
        path: AppRoutes.following,
        pageBuilder: (context, state) => _dissolve(
          state,
          BlocProvider(
            create: (_) {
              final cubit = getIt<FollowingCubit>();
              unawaited(cubit.load());
              return cubit;
            },
            child: const FollowingPage(),
          ),
          milliseconds: 300,
        ),
      ),

      // ---------- صفقاتي (DL01-5، DL02C، DL02E، DL03-6 ← DL03-13) ----------
      GoRoute(
        path: '${AppRoutes.myBid}/:id',
        pageBuilder: (context, state) => _dissolve(
          state,
          BlocProvider(
            create: (_) {
              final cubit = getIt<MyBidDetailsCubit>(param1: state.pathParameters['id']);
              unawaited(cubit.load());
              return cubit;
            },
            child: const MyBidDetailsPage(),
          ),
          milliseconds: 300,
        ),
      ),
      GoRoute(
        path: '${AppRoutes.auctionBidsBase}/:id',
        pageBuilder: (context, state) => _dissolve(
          state,
          BlocProvider(
            create: (_) {
              final cubit = getIt<AuctionBidsCubit>(param1: state.pathParameters['id']);
              unawaited(cubit.load());
              return cubit;
            },
            child: const AuctionBidsPage(),
          ),
          milliseconds: 300,
        ),
      ),
      GoRoute(
        path: AppRoutes.acceptedBid,
        redirect: (context, state) => state.extra is AcceptedBid ? null : AppRoutes.deals,
        pageBuilder: (context, state) =>
            _dissolve(state, AcceptedBidPage(accepted: state.extra! as AcceptedBid), milliseconds: 300),
      ),
      GoRoute(
        path: '${AppRoutes.myAuctionBase}/:id',
        pageBuilder: (context, state) {
          final id = state.pathParameters['id']!;
          return _dissolve(
            state,
            BlocProvider(
              create: (_) {
                final cubit = getIt<AuctionDetailsCubit>(param1: id);
                unawaited(cubit.load());
                return cubit;
              },
              child: Builder(builder: (context) => AuctionDetailsPage(owner: myAuctionOwnerView(context, id))),
            ),
            milliseconds: 300,
          );
        },
      ),
      GoRoute(
        path: '${AppRoutes.myBusinessAdBase}/:id',
        redirect: (context, state) => state.extra is BusinessAd ? null : AppRoutes.deals,
        pageBuilder: (context, state) => _dissolve(
          state,
          BlocProvider(
            create: (_) => getIt<BusinessAdCubit>(param1: state.extra! as BusinessAd),
            child: MyBusinessAdPage(kind: getIt<SessionManager>().businessAccount ?? BusinessKind.agency),
          ),
          milliseconds: 300,
        ),
      ),
      GoRoute(
        path: '${AppRoutes.myAdBase}/:id',
        redirect: (context, state) => state.extra is MyAd ? null : AppRoutes.deals,
        pageBuilder: (context, state) {
          final ad = state.extra! as MyAd;
          return _dissolve(
            state,
            MultiBlocProvider(
              providers: [
                BlocProvider(create: (_) => getIt<MyAdCubit>(param1: ad)),
                if (ad.isRent)
                  BlocProvider(
                    create: (_) {
                      final cubit = getIt<RentalDetailsCubit>(param1: ad.id);
                      unawaited(cubit.load());
                      return cubit;
                    },
                  )
                else
                  BlocProvider(
                    create: (_) {
                      final cubit = getIt<ProjectDetailsCubit>(param1: ad.id);
                      unawaited(cubit.load());
                      return cubit;
                    },
                  ),
              ],
              child: const MyAdDetailsPage(),
            ),
            milliseconds: 300,
          );
        },
      ),

      // ---------- الإعدادات · حسابي (ST02–ST19) ----------
      // ST02
      GoRoute(
        path: AppRoutes.personalInfo,
        redirect: (context, state) => state.extra is MyAccount ? null : AppRoutes.profile,
        pageBuilder: (context, state) => _dissolve(
          state,
          BlocProvider(
            create: (_) => getIt<EditProfileCubit>(param1: state.extra! as MyAccount),
            child: const EditProfilePage(),
          ),
          milliseconds: 300,
        ),
      ),
      // ST03 / ST17
      GoRoute(
        path: AppRoutes.changePhone,
        redirect: (context, state) => state.extra is MyAccount ? null : AppRoutes.profile,
        pageBuilder: (context, state) => _dissolve(
          state,
          BlocProvider(
            create: (_) => getIt<PhoneChangeCubit>(),
            child: ChangePhonePage(account: state.extra! as MyAccount),
          ),
          milliseconds: 300,
        ),
      ),
      // ST04 / ST16
      GoRoute(
        path: AppRoutes.security,
        pageBuilder: (context, state) => _dissolve(
          state,
          BlocProvider(
            create: (_) {
              final cubit = getIt<SecurityCubit>();
              unawaited(cubit.load());
              return cubit;
            },
            child: const SecurityPage(),
          ),
          milliseconds: 300,
        ),
      ),
      // ST05 ← ST05-3
      GoRoute(
        path: AppRoutes.verification,
        pageBuilder: (context, state) => _dissolve(
          state,
          BlocProvider(
            create: (_) {
              final cubit = getIt<LoadCubit<AccountVerification>>();
              unawaited(cubit.load());
              return cubit;
            },
            child: VerificationPage(
              initial: state.extra is AccountVerification
                  ? state.extra! as AccountVerification
                  : const AccountVerification(),
            ),
          ),
          milliseconds: 300,
        ),
      ),
      // ST05-0 · بيانات الحساب (كانت بالتسجيل)
      GoRoute(
        path: AppRoutes.verificationProfile,
        pageBuilder: (context, state) => _dissolve(
          state,
          BlocProvider(
            create: (_) => getIt<CompleteProfileCubit>(),
            child: const SignUpFieldsTheme(child: CompleteProfilePage()),
          ),
          milliseconds: 300,
        ),
      ),
      GoRoute(
        path: AppRoutes.verificationBusiness,
        pageBuilder: (context, state) {
          final kind = BusinessKind.fromApi(state.uri.queryParameters['kind']);
          return _dissolve(
            state,
            BlocProvider(
              create: (_) => getIt<BusinessProfileCubit>(param1: kind),
              child: const SignUpFieldsTheme(child: BusinessProfilePage()),
            ),
            milliseconds: 300,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.identityUpload,
        pageBuilder: (context, state) => _dissolve(
          state,
          BlocProvider(create: (_) => getIt<IdentityUploadCubit>(), child: const IdentityUploadPage()),
          milliseconds: 300,
        ),
      ),
      GoRoute(
        path: AppRoutes.selfie,
        pageBuilder: (context, state) => _slideUp(
          state,
          BlocProvider(create: (_) => getIt<SelfieCubit>(), child: const SelfiePage()),
        ),
      ),
      GoRoute(
        path: AppRoutes.verificationSent,
        redirect: (context, state) => state.extra is AccountVerification ? null : AppRoutes.verification,
        pageBuilder: (context, state) => _dissolve(state, VerificationSentPage(verification: state.extra! as AccountVerification)),
      ),
      // ST06 / ST06B
      GoRoute(
        path: AppRoutes.notificationSettings,
        pageBuilder: (context, state) => _dissolve(
          state,
          BlocProvider(
            create: (_) {
              final cubit = getIt<NotificationSettingsCubit>();
              unawaited(cubit.load());
              return cubit;
            },
            child: const NotificationSettingsPage(),
          ),
          milliseconds: 300,
        ),
      ),
      GoRoute(
        path: AppRoutes.mutedSellers,
        pageBuilder: (context, state) => _dissolve(
          state,
          BlocProvider(
            create: (_) {
              final cubit = getIt<FollowingCubit>();
              unawaited(cubit.load());
              return cubit;
            },
            child: const MutedSellersPage(),
          ),
          milliseconds: 300,
        ),
      ),
      // ST07 ← ST09
      GoRoute(
        path: AppRoutes.languageSettings,
        pageBuilder: (context, state) => _dissolve(state, const LanguagePage(), milliseconds: 300),
      ),
      GoRoute(
        path: AppRoutes.countrySettings,
        pageBuilder: (context, state) => _dissolve(state, const CountrySettingsPage(), milliseconds: 300),
      ),
      GoRoute(
        path: AppRoutes.appearanceSettings,
        pageBuilder: (context, state) => _dissolve(state, const AppearancePage(), milliseconds: 300),
      ),
      // ST10 ← ST12
      GoRoute(
        path: AppRoutes.helpCenter,
        pageBuilder: (context, state) => _dissolve(
          state,
          BlocProvider(
            create: (_) {
              final cubit = getIt<HelpCenterCubit>();
              unawaited(cubit.load());
              return cubit;
            },
            child: const HelpCenterPage(),
          ),
          milliseconds: 300,
        ),
      ),
      GoRoute(
        path: AppRoutes.contactUs,
        pageBuilder: (context, state) => _dissolve(
          state,
          BlocProvider(
            create: (_) {
              final cubit = getIt<LoadCubit<SupportContact>>();
              unawaited(cubit.load());
              return cubit;
            },
            child: const ContactUsPage(),
          ),
          milliseconds: 300,
        ),
      ),
      GoRoute(
        path: AppRoutes.legalTerms,
        pageBuilder: (context, state) => _dissolve(
          state,
          BlocProvider(
            create: (_) {
              final cubit = getIt<LoadCubit<LegalDocument>>(param1: LegalDocumentType.terms);
              unawaited(cubit.load());
              return cubit;
            },
            child: const LegalPage(type: LegalDocumentType.terms),
          ),
          milliseconds: 300,
        ),
      ),
      GoRoute(
        path: AppRoutes.legalPrivacy,
        pageBuilder: (context, state) => _dissolve(
          state,
          BlocProvider(
            create: (_) {
              final cubit = getIt<LoadCubit<LegalDocument>>(param1: LegalDocumentType.privacy);
              unawaited(cubit.load());
              return cubit;
            },
            child: const LegalPage(type: LegalDocumentType.privacy),
          ),
          milliseconds: 300,
        ),
      ),
      // ST18 / ST19
      GoRoute(
        path: AppRoutes.myReports,
        pageBuilder: (context, state) => _dissolve(
          state,
          BlocProvider(
            create: (_) {
              final cubit = getIt<ReportsCubit>();
              unawaited(cubit.load());
              return cubit;
            },
            child: const MyReportsPage(),
          ),
          milliseconds: 300,
        ),
      ),
      GoRoute(
        path: '${AppRoutes.myReports}/:id',
        pageBuilder: (context, state) => _dissolve(
          state,
          BlocProvider(
            create: (_) {
              final cubit = getIt<ReportDetailsCubit>(param1: state.pathParameters['id']);
              unawaited(cubit.load());
              return cubit;
            },
            child: const ReportDetailsPage(),
          ),
          milliseconds: 300,
        ),
      ),

      // ---------- الإشعارات (NT01–NT02) ----------
      GoRoute(
        path: AppRoutes.notifications,
        pageBuilder: (context, state) => _dissolve(
          state,
          BlocProvider(
            create: (_) {
              final cubit = getIt<NotificationsCubit>();
              unawaited(cubit.load());
              return cubit;
            },
            child: const NotificationsPage(),
          ),
          milliseconds: 300,
        ),
      ),

      // ---------- البحث من الرئيسية: البحث والفلتر الكامل بشاشة وحدة ----------
      GoRoute(
        path: AppRoutes.search,
        pageBuilder: (context, state) => _slideUp(
          state,
          BlocProvider(
            create: (_) {
              final cubit = getIt<ProjectsFilterCubit>(
                param1: (market: ProjectsMarket.sale, filter: const ProjectsFilter()),
              );
              unawaited(cubit.refreshCount());
              return cubit;
            },
            child: const ProjectsFilterPage(market: ProjectsMarket.sale, withSearch: true),
          ),
        ),
      ),

      // ---------- «عرض كل المشاريع» (مع فلتر النوع: /listings?kind=rent) ----------
      GoRoute(
        path: AppRoutes.listings,
        pageBuilder: (context, state) {
          final kind = state.uri.queryParameters['kind'];
          return _dissolve(
            state,
            BlocProvider(
              create: (_) {
                final cubit = getIt<AllListingsCubit>(param1: kind == null ? null : ListingKind.fromApi(kind));
                unawaited(cubit.load());
                return cubit;
              },
              child: const AllListingsPage(),
            ),
          );
        },
      ),
    ],
  );

  /// فتح القصة: بتكبر من النص مع fade (مثل إنستغرام).
  static CustomTransitionPage<T> _zoom<T>(GoRouterState state, Widget child) {
    return CustomTransitionPage<T>(
      key: state.pageKey,
      child: child,
      opaque: false,
      transitionDuration: const Duration(milliseconds: 320),
      reverseTransitionDuration: const Duration(milliseconds: 260),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(parent: animation, curve: Curves.easeOutCubic, reverseCurve: Curves.easeInCubic);
        return FadeTransition(
          opacity: curved,
          child: ScaleTransition(scale: Tween<double>(begin: 0.88, end: 1).animate(curved), child: child),
        );
      },
    );
  }

  /// الفلتر بيطلع من تحت لفوق (شاشة كاملة مثل نافذة).
  static CustomTransitionPage<T> _slideUp<T>(GoRouterState state, Widget child) {
    return CustomTransitionPage<T>(
      key: state.pageKey,
      child: child,
      transitionDuration: const Duration(milliseconds: 340),
      reverseTransitionDuration: const Duration(milliseconds: 260),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(parent: animation, curve: Curves.easeOutCubic, reverseCurve: Curves.easeInCubic);
        return SlideTransition(
          position: Tween(begin: const Offset(0, 1), end: Offset.zero).animate(curved),
          child: child,
        );
      },
    );
  }

  /// تفاصيل وكالة / موزّع / منتج / مصنع: الكرت بيبعت الإعلان كـ extra عشان يفتح فوراً، وبعدين بيتحدّث من السيرفر.
  static Widget _tradeDetails<T>(GoRouterState state, Widget page) {
    return BlocProvider(
      create: (_) {
        final initial = state.extra is T ? state.extra as T? : null;
        final cubit = getIt<TradeDetailsCubit<T>>(param1: state.pathParameters['id'], param2: initial);
        unawaited(cubit.load());
        return cubit;
      },
      child: page,
    );
  }

  /// انتقال Dissolve (ظهور تدريجي) ease-out مثل البروتوتايب بفيجما (0.25 – 0.3 ثانية).
  static CustomTransitionPage<void> _dissolve(GoRouterState state, Widget child, {int milliseconds = 250}) {
    return CustomTransitionPage<void>(
      key: state.pageKey,
      child: child,
      transitionDuration: Duration(milliseconds: milliseconds),
      reverseTransitionDuration: Duration(milliseconds: milliseconds),
      transitionsBuilder: (context, animation, secondaryAnimation, child) => FadeTransition(
        opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
        child: child,
      ),
    );
  }
}
