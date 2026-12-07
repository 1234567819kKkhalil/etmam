# إتمام | ETMAM — تطبيق الموبايل (Flutter)

## أول تشغيل
1. افتح المجلد `D:\flutter_projects\etmam`
2. دبل كليك على **`setup.bat`** (أو شغّله من التيرمنال). السكربت:
   - بيعمل `flutter create` لمجلدات android و ios
   - بينزّل كل الباكجات بآخر نسخة متوافقة
   - بيولّد ملفات الترجمة، وبيعمل analyze و test
3. بعدها: `flutter run`

## الـ Stack
| الطبقة | الأداة |
|---|---|
| الهيكلة | Clean Architecture، Feature-first |
| الحالة | flutter_bloc (Cubit للبسيط، Bloc للسوم والشات والدفع) |
| DI | get_it |
| التنقل | go_router + Guard للزائر |
| الشبكة | dio + AuthInterceptor |
| الأخطاء | fpdart (Either) + Failure |
| الموديلز | freezed + json_serializable (جاهزين للاستخدام) |
| اللنت | very_good_analysis |

## الهيكلة
```
lib/
├── core/
│   ├── bloc/        AppBlocObserver (طباعة حالات الـ Bloc والأخطاء)
│   ├── config/      Env: dev / prod ورابط الـ API (--dart-define)
│   ├── constants/   الدول (العملة، العلم، مفتاح الاتصال)
│   ├── di/          تسجيل الاعتماديات
│   ├── error/       Failure + safeCall
│   ├── extensions/  context.l10n، context.showSnack
│   ├── l10n/        ملفات arb (عربي/إنجليزي) + generated
│   ├── network/     Dio + الروابط + Paginated
│   ├── router/      الراوتر والمسارات والشاشات المحمية
│   ├── session/     SessionManager: مسجّل أو زائر، والدولة المختارة
│   ├── storage/     التوكن
│   ├── theme/       الألوان والخط والمسافات من فيجما
│   ├── utils/       تنسيق العملة، الفالديشن
│   └── widgets/     EtmamButton، EtmamTextField، PriceText، CountryFlagBadge
└── features/
    ├── onboarding/     السبلاش والواجهة الافتتاحية
    ├── auth/           ← مثال كامل للطبقات الثلاث، انسخ نفس النمط
    ├── home/           الرئيسية
    ├── stories/        الستوري
    ├── projects/       مشاريع البيع والتقبيل + المشاريع الخاصة + التفاصيل + الفلتر
    ├── rent/           إيجار وتنازل
    ├── auction/        السوم المباشر ومزادي
    ├── financing/      التمويل والحلول المالية
    ├── ads/            إضافة إعلان وإدارته
    ├── requests/       طلباتي
    ├── favorites/      المفضلة
    ├── chat/           الدردشات
    ├── verification/   توثيق المعلن
    ├── notifications/  الإشعارات
    └── profile/        حسابي والإعدادات
test/                   نفس ترتيب lib بالزبط (test/core/...، test/features/...)
```
كل قسم فيه: `data/` (datasources + models + repositories)، `domain/` (entities + repositories)، `presentation/` (cubit + pages + widgets).

## المسميات (Naming)
| الشي | القاعدة | مثال |
|---|---|---|
| الملفات والمجلدات | snake_case بالإنجليزي | `project_details_page.dart` |
| الكلاسات | PascalCase | `ProjectDetailsPage` |
| المتغيرات والدوال | camelCase | `selectedCountry` |
| الشاشة | `XxxPage` بملف `xxx_page.dart` | `LoginPage` |
| ويدجت خاص بقسم | بمجلد `presentation/widgets/` | `project_card.dart` |
| ويدجت مشترك | `core/widgets/` وبيبدأ بـ `Etmam` إذا كان بديل لعنصر Flutter | `EtmamButton` |
| الكيوبت والحالة | `XxxCubit` + `XxxState` + `XxxStatus` | `LoginCubit`، `LoginState` |
| Entity | اسم الشي نفسه | `Project` |
| Model | `XxxModel extends Xxx` | `ProjectModel` |
| Repository | واجهة `XxxRepository` + تنفيذ `XxxRepositoryImpl` | `ProjectsRepository` |
| DataSource | `XxxRemoteDataSource` + `...Impl` | `ProjectsRemoteDataSource` |
| الفشل | `XxxFailure` | `NetworkFailure` |
| مفاتيح الترجمة | camelCase بالإنجليزي | `createAccount` |
| المسارات | `AppRoutes.xxx` = `'/xxx'` | `AppRoutes.projectDetails` |
| التست | `xxx_test.dart` بنفس مكان الملف بـ lib | `test/core/utils/validators_test.dart` |

## قواعد ثابتة
1. ممنوع لون أو حجم خط مكتوب مباشرة بالشاشة. استعمل `AppColors` و`AppTextStyles` و`AppSizes`.
2. السعر دايماً بـ `PriceText` أو `CurrencyFormatter`، والعملة بتمشي مع الدولة.
3. RTL: استعمل `EdgeInsetsDirectional` و`AlignmentDirectional` بدل left و right.
4. أي نص بيظهر للمستخدم بيروح على `app_ar.arb`.
5. أي نداء API بيتلف بـ `safeCall` وبيرجّع `Either<Failure, T>`.
6. الـ Cubit بيتسجّل `registerFactory`، والـ Repository `registerLazySingleton`.
7. شاشة محمية للزائر؟ ضيفها على `AppRoutes.protected`.

## إضافة قسم جديد (مثال: projects)
1. `domain/entities/project.dart` و `domain/repositories/projects_repository.dart`
2. `data/models/project_model.dart` و `data/datasources/...` و `data/repositories/..._impl.dart`
3. `presentation/cubit/...` و `presentation/pages/...`
4. سجّلهم بـ `core/di/injection.dart` بدالة `_registerProjects()`
5. ضيف المسار بـ `app_routes.dart` و `app_router.dart`

## أوامر مفيدة
```
flutter gen-l10n                                            # بعد تعديل ملفات arb
dart run build_runner build --delete-conflicting-outputs    # بعد freezed / json
flutter analyze
flutter test
```

## ملاحظات
- الخط حالياً من google_fonts (بدها إنترنت أول مرة). لاحقاً منحط ملفات Tajawal بـ `assets/fonts`.
- رابط الـ API مؤقت بـ `core/network/api_endpoints.dart`.
- تصميم فيجما: https://www.figma.com/design/L63cB3GMKzZwpC6Mr4dzni
