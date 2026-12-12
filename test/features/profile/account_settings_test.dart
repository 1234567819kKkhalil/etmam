import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/services/media_picker.dart';
import 'package:etmam/features/ads/presentation/cubit/advertiser_name_cubit.dart';
import 'package:etmam/features/profile/data/datasources/account_fake_data_source.dart';
import 'package:etmam/features/profile/data/datasources/seller_fake_data_source.dart';
import 'package:etmam/features/profile/data/datasources/support_fake_data_source.dart';
import 'package:etmam/features/profile/data/models/account_models.dart';
import 'package:etmam/features/profile/data/repositories/account_repository_impl.dart';
import 'package:etmam/features/profile/data/repositories/seller_repository_impl.dart';
import 'package:etmam/features/profile/data/repositories/support_repository_impl.dart';
import 'package:etmam/features/profile/domain/entities/account.dart';
import 'package:etmam/features/profile/domain/entities/support.dart';
import 'package:etmam/features/profile/presentation/cubit/account_forms_cubits.dart';
import 'package:etmam/features/profile/presentation/cubit/notification_settings_cubit.dart';
import 'package:etmam/features/profile/presentation/cubit/support_cubits.dart';
import 'package:etmam/features/profile/presentation/cubit/verification_cubits.dart';
import 'package:etmam/features/profile/presentation/settings_ui.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakePicker extends MediaPicker {
  @override
  Future<PickedFile?> pickImage({bool fromCamera = false}) async =>
      PickedFile(path: fromCamera ? '/tmp/camera.jpg' : '/tmp/gallery.jpg', name: 'photo.jpg', sizeBytes: 2048);
}

void main() {
  late AccountRepositoryImpl accounts;
  late SupportRepositoryImpl support;

  setUp(() {
    accounts = AccountRepositoryImpl(AccountFakeDataSource(latency: Duration.zero));
    support = SupportRepositoryImpl(SupportFakeDataSource(latency: Duration.zero));
  });

  Future<MyAccount> account() async => (await accounts.getAccount()).getOrElse((_) => throw StateError('no account'));

  test('ST01 the account has Figma numbers and only the phone and account details are verified', () async {
    final me = await account();
    expect(me.name, 'خالد العنزي');
    expect(me.favoritesCount, 8);
    expect(me.verification.steps, hasLength(4));
    expect(me.verification.doneCount, 2);
    expect(me.verification.profile, VerificationState.verified);
    expect(SettingsLabels.phoneShort(me.phone), '+966 55…');
  });

  test('ST02 saving the profile keeps the changes', () async {
    final cubit = EditProfileCubit(accounts, _FakePicker(), account: await account());
    expect(cubit.hasChanges(name: 'خالد العنزي', city: 'الرياض', bio: cubit.account.bio), isFalse);
    await cubit.pickAvatar();
    cubit.setCountry(Country.kuwait);
    final updated = await cubit.save(name: 'خالد', city: 'الكويت', bio: 'نبذة');
    expect(updated?.name, 'خالد');
    expect(updated?.country, Country.kuwait);
    expect(updated?.avatarUrl, '/tmp/gallery.jpg');
    expect((await account()).city, 'الكويت');
    await cubit.close();
  });

  test('ST03 the phone changes only with the right code', () async {
    final cubit = PhoneChangeCubit(accounts);
    expect(await cubit.send('+966551234567'), isFalse);
    expect(await cubit.send('+966500000001'), isTrue);
    expect(cubit.state.step, PhoneChangeStep.codeSent);
    expect(await cubit.confirm('0000'), isNull);
    expect(cubit.state.errorMessage, isNotNull);
    final updated = await cubit.confirm(AccountFakeDataSource.demoCode);
    expect(updated?.phone, '+966500000001');
    await cubit.close();
  });

  test('ST04 toggles and signing out another device', () async {
    final cubit = SecurityCubit(accounts);
    await cubit.load();
    expect(cubit.state.settings.devices, hasLength(2));
    expect(await cubit.setTwoFactor(enabled: false), isTrue);
    expect(cubit.state.settings.twoFactor, isFalse);
    final other = cubit.state.settings.devices.firstWhere((device) => !device.isCurrent);
    expect(await cubit.signOutDevice(other), isTrue);
    expect(cubit.state.settings.devices, hasLength(1));
    expect(await cubit.changePassword(current: 'short', password: 'Etmam2026'), isFalse);
    expect(await cubit.changePassword(current: 'OldPass99', password: 'Etmam2026'), isTrue);
    await cubit.close();
  });

  test('ST04b registration details now live in the «account details» verification step', () async {
    final profile = CompleteProfileCubit(accounts, _FakePicker(), initialCountry: Country.saudi);
    expect(await profile.submit(fullName: 'خالد العنزي'), isNull, reason: 'the city is required');
    profile.selectCity('جدة');
    final verification = await profile.submit(fullName: ' سعد الشمري ', bio: 'مستثمر');
    expect(verification?.profile, VerificationState.verified);
    final me = await account();
    expect(me.name, 'سعد الشمري');
    expect(me.city, 'جدة');
    await profile.close();
  });

  test('ST04c the advertiser name is the only thing asked before the first ad', () async {
    final gate = AdvertiserNameCubit(accounts);
    await gate.check();
    expect(gate.state.status, AdvertiserNameStatus.ready, reason: 'the demo account already has a name');
    expect(await gate.save('  '), isFalse);
    expect(await gate.save(' نورة '), isTrue);
    expect((await account()).name, 'نورة');
    await gate.close();
  });

  test('ST05 identity and selfie end up in review', () async {
    final identity = IdentityUploadCubit(accounts, _FakePicker());
    expect(await identity.submit('1084000002'), isFalse);
    await identity.pick(front: true, fromCamera: true);
    await identity.pick(front: false, fromCamera: false);
    expect(identity.state.bothSides, isTrue);
    expect(await identity.submit('1084000002'), isTrue);

    final selfie = SelfieCubit(accounts, _FakePicker());
    await selfie.capture();
    final verification = await selfie.submit();
    expect(verification?.identity, VerificationState.pending);
    expect(verification?.selfie, VerificationState.pending);
    expect(verification?.isPending, isTrue);
    await identity.close();
    await selfie.close();
  });

  test('ST06 muted count comes from the followed sellers', () async {
    final sellers = SellerRepositoryImpl(SellerFakeDataSource(latency: Duration.zero));
    final cubit = NotificationSettingsCubit(accounts, sellers);
    await cubit.load();
    expect(cubit.state.status, LoadStatus.ready);
    expect(cubit.state.settings.mutedSellers, 2);
    expect(cubit.state.settings.followingCount, 6);
    expect(await cubit.toggle(NotificationSetting.priceAlerts, enabled: true), isTrue);
    expect(cubit.state.settings.isOn(NotificationSetting.priceAlerts), isTrue);
    expect(cubit.state.settings.mutedSellers, 2);
    await cubit.close();
  });

  test('ST10 topics and search filter the FAQ', () async {
    final cubit = HelpCenterCubit(support);
    await cubit.load();
    expect(cubit.state.expandedId, 'f-1');
    cubit.selectTopic(FaqTopic.auction);
    expect(cubit.state.visible.every((item) => item.topic == FaqTopic.auction), isTrue);
    cubit
      ..selectTopic(FaqTopic.auction)
      ..search('رسوم');
    expect(cubit.state.visible.single.id, 'f-5');
    await cubit.close();
  });

  test('ST18 / ST19 report counts, filter, and rating the reply', () async {
    final reports = ReportsCubit(support);
    await reports.load();
    expect(reports.state.count(ReportsFilter.all), 4);
    expect(reports.state.count(ReportsFilter.review), 1);
    expect(reports.state.count(ReportsFilter.resolved), 2);
    reports.selectFilter(ReportsFilter.rejected);
    expect(reports.state.visible.single.code, 'R-20302');

    final details = ReportDetailsCubit(support, reportId: 'r-2');
    await details.load();
    expect(details.state.data?.stages, hasLength(4));
    expect(await details.rate(helpful: true), isTrue);
    final reopened = ReportDetailsCubit(support, reportId: 'r-2');
    await reopened.load();
    expect(reopened.state.data?.helpful, isTrue);
    await reports.close();
    await details.close();
    await reopened.close();
  });

  test('the API json maps to MyAccount', () {
    final account = AccountModels.account({
      'id': 100,
      'name': 'خالد العنزي',
      'phone': '+966551234567',
      'country': 'SA',
      'city': 'الرياض',
      'verification': {'phone': 'verified', 'identity': 'pending', 'selfie': 'none'},
      'stats': {'favorites': 8, 'ads': 0, 'bids': 6, 'following': 6},
    });
    expect(account.id, '100');
    expect(account.country, Country.saudi);
    expect(account.verification.identity, VerificationState.pending);
    expect(account.myBidsCount, 6);
  });
}
