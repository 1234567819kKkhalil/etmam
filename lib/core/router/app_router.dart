import 'dart:async';

import 'package:etmam/core/di/injection.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/l10n/generated/app_localizations.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/session/session_manager.dart';
import 'package:etmam/core/widgets/placeholder_page.dart';
import 'package:etmam/features/auction/domain/entities/auction.dart';
import 'package:etmam/features/auction/presentation/cubit/auction_details_cubit.dart';
import 'package:etmam/features/auction/presentation/pages/auction_details_page.dart';
import 'package:etmam/features/auction/presentation/widgets/auction_card_extras.dart';
import 'package:etmam/features/auth/domain/entities/account_type.dart';
import 'package:etmam/features/auth/presentation/business/cubit/business_register_cubit.dart';
import 'package:etmam/features/auth/presentation/business/cubit/otp_cubit.dart';
import 'package:etmam/features/auth/presentation/business/pages/business_register_page.dart';
import 'package:etmam/features/auth/presentation/business/pages/otp_page.dart';
import 'package:etmam/features/auth/presentation/cubit/login_cubit.dart';
import 'package:etmam/features/auth/presentation/cubit/register_cubit.dart';
import 'package:etmam/features/auth/presentation/forgot_password/cubit/forgot_password_cubit.dart';
import 'package:etmam/features/auth/presentation/forgot_password/pages/forgot_password_page.dart';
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
import 'package:etmam/features/home/presentation/cubit/home_cubit.dart';
import 'package:etmam/features/home/presentation/pages/add_story_page.dart';
import 'package:etmam/features/home/presentation/pages/home_page.dart';
import 'package:etmam/features/home/presentation/pages/story_viewer_page.dart';
import 'package:etmam/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:etmam/features/notifications/presentation/pages/notifications_page.dart';
import 'package:etmam/features/onboarding/presentation/pages/splash_page.dart';
import 'package:etmam/features/onboarding/presentation/pages/welcome_page.dart';
import 'package:etmam/features/profile/domain/entities/seller_profile.dart';
import 'package:etmam/features/profile/presentation/cubit/seller_listings_cubit.dart';
import 'package:etmam/features/profile/presentation/cubit/seller_profile_cubit.dart';
import 'package:etmam/features/profile/presentation/pages/seller_listings_page.dart';
import 'package:etmam/features/profile/presentation/pages/seller_profile_page.dart';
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
      GoRoute(
        path: AppRoutes.accountType,
        builder: (context, state) => const AccountTypePage(),
      ),
      GoRoute(
        path: AppRoutes.register,
        pageBuilder: (context, state) {
          final type = AccountType.fromApi(state.uri.queryParameters['type']);
          return _dissolve(
            state,
            BlocProvider(create: (_) => getIt<RegisterCubit>(param1: type), child: const RegisterPage()),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.registerBusiness,
        pageBuilder: (context, state) {
          final kind = BusinessKind.fromApi(state.uri.queryParameters['kind']);
          return _dissolve(
            state,
            BlocProvider(
              create: (_) => getIt<BusinessRegisterCubit>(param1: kind),
              child: const BusinessRegisterPage(),
            ),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.verifyOtp,
        // الصفحة بتحتاج بيانات من الخطوات، فبترجع لاختيار النوع إذا انفتحت بدونها
        redirect: (context, state) => state.extra is OtpArgs ? null : AppRoutes.accountType,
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
            routes: [_placeholder(AppRoutes.deals, (l10n) => l10n.myDeals)],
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
            routes: [_placeholder(AppRoutes.profile, (l10n) => l10n.profile)],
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

      // ---------- مشاريع البيع والتقبيل والسوم المباشر (نفس الشاشات) ----------
      GoRoute(
        path: AppRoutes.projects,
        pageBuilder: (context, state) => _dissolve(
          state,
          BlocProvider(
            create: (_) {
              final cubit = getIt<ProjectsCubit<SaleProject>>();
              unawaited(cubit.load());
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

      // ---------- شاشات لسا ما انبنت (بتنبني بالتاسكات الجاية) ----------
      _placeholder(AppRoutes.search, (l10n) => l10n.search),
      _placeholder(AppRoutes.addListing, (l10n) => l10n.addYourListing),
      _placeholder(
        AppRoutes.listings,
        (l10n) => l10n.allProjects,
        routes: [_placeholder(':id', (l10n) => l10n.listingDetails)],
      ),
    ],
  );

  static GoRoute _placeholder(
    String path,
    String Function(AppLocalizations l10n) title, {
    List<RouteBase> routes = const [],
  }) {
    return GoRoute(
      path: path,
      routes: routes,
      pageBuilder: (context, state) => _dissolve(state, PlaceholderPage(title: title(context.l10n))),
    );
  }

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
