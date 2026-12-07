@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo.
echo ===== [1/5] Creating android + ios folders =====
call flutter create . --project-name etmam --org com.etmam --platforms android,ios
if errorlevel 1 goto :error

echo.
echo ===== [2/5] Adding packages =====
call flutter pub add flutter_bloc equatable get_it go_router dio fpdart flutter_secure_storage shared_preferences google_fonts intl cached_network_image flutter_svg freezed_annotation json_annotation
if errorlevel 1 goto :error

echo.
echo ===== [3/5] Adding dev packages =====
call flutter pub add dev:build_runner dev:freezed dev:json_serializable dev:very_good_analysis dev:bloc_test dev:mocktail
if errorlevel 1 goto :error

echo.
echo ===== [4/5] Generating translations =====
call flutter gen-l10n
if errorlevel 1 goto :error

echo.
echo ===== [5/5] Analyze + test =====
call flutter analyze
call flutter test

echo.
echo ===== Done. Run: flutter run =====
pause
exit /b 0

:error
echo.
echo !!!!! Setup stopped because of an error above !!!!!
pause
exit /b 1
