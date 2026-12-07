# Etmam Flutter app — notes for Claude

- Developer: Eng. Khalil. Reply in Levantine Arabic, short and clear.
- Architecture: Clean Architecture, feature-first (`lib/features/<name>/{data,domain,presentation}`). Follow `features/auth` as the reference pattern. Naming rules are in README.md ("المسميات").
- State: flutter_bloc (Cubit by default, Bloc for auctions/chat/payments). DI: get_it (`core/di/injection.dart`, one `_registerXxx()` per feature; Cubits as factories). Routing: go_router (`core/router`), guest guard via `AppRoutes.protected` + `SessionManager` (refreshListenable).
- Session: `core/session/SessionManager` holds logged-in/guest and the selected `Country`. A 401 from the API logs out automatically.
- Env: `core/config/Env` (`--dart-define=FLAVOR=prod --dart-define=API_BASE_URL=...`).
- Errors: wrap API calls with `safeCall` → `Either<Failure, T>` (fpdart). Lists use `Paginated<T>`.
- Design tokens must come from `core/theme` (primary `#4B0F8C`, secondary `#FF6A39`, font Tajawal; headings 22, body 13–15). Never hardcode colors/sizes in pages.
- Prices only via `PriceText` / `CurrencyFormatter` with `Country`.
- RTL-safe widgets only (`EdgeInsetsDirectional`, `AlignmentDirectional`).
- All user-facing strings go to `lib/core/l10n/arb/app_ar.arb` (+ `app_en.arb`), then `flutter gen-l10n`.
- Tests mirror `lib/` under `test/`. Widget tests must avoid `AppTextStyles` (google_fonts fetches at runtime) until Tajawal is bundled in assets.
- Before handing work back: `flutter analyze` must be clean and `flutter test` green.
- Colors = Figma variables (🎨 الأساسيات page) in `AppColors`. Icons = SVGs exported from Figma in `assets/icons`, referenced via `AppIcons`, drawn with `AppIcon` (tinted). Never use Material `Icons.*` for designed UI.
- Motion follows Figma prototype: route/step changes Dissolve 250–300ms ease-out (`AppRouter._dissolve`, AnimatedSwitcher), sheets Move-in 300ms ease-out.
- Sign-up flows (features/auth): AccountTypePage → seller/buyer & financier → RegisterPage → AccountReadyPage; visitor → home; business (agency/distributor/products) & saudi factory → BusinessRegisterPage (steps driven by `BusinessFlowConfig`) → OtpPage → AccountReadyPage. Add per-kind differences to `BusinessFlowConfig`, not to the widgets.
- Image/file picking only through `MediaPicker` (core/services).
- Figma source of truth: https://www.figma.com/design/L63cB3GMKzZwpC6Mr4dzni
