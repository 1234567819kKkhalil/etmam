import 'package:equatable/equatable.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/auth/domain/entities/account_type.dart';

/// حالة خطوة توثيق (رقم الجوال، بيانات الحساب، الهوية، السيلفي).
enum VerificationState {
  /// لسا ما بلّش («ابدأ»).
  none('none'),

  /// انبعتت وبتنراجع (ST05-3 «قيد المراجعة»).
  pending('pending'),

  verified('verified');

  VerificationState(this.apiValue);

  final String apiValue;

  static VerificationState fromApi(String? value) =>
      values.firstWhere((state) => state.apiValue == value, orElse: () => VerificationState.none);
}

/// ST05 · خطوات التوثيق: الجوال (من التسجيل)، بيانات الحساب، الهوية، والسيلفي.
class AccountVerification extends Equatable {
  const AccountVerification({
    this.phone = VerificationState.verified,
    this.profile = VerificationState.none,
    this.identity = VerificationState.none,
    this.selfie = VerificationState.none,
  });

  final VerificationState phone;

  /// بيانات التسجيل اللي انتقلت للتوثيق: الاسم والدولة والمدينة للفرد،
  /// وبيانات الشركة والسجل التجاري للحساب التجاري.
  final VerificationState profile;
  final VerificationState identity;
  final VerificationState selfie;

  List<VerificationState> get steps => [phone, profile, identity, selfie];

  /// «1 من 4».
  int get doneCount => steps.where((step) => step == VerificationState.verified).length;

  bool get isVerified => doneCount == steps.length;

  /// في خطوة بتنراجع ومافي ولا خطوة ناقصة.
  bool get isPending => !isVerified && steps.every((step) => step != VerificationState.none);

  AccountVerification copyWith({
    VerificationState? phone,
    VerificationState? profile,
    VerificationState? identity,
    VerificationState? selfie,
  }) => AccountVerification(
    phone: phone ?? this.phone,
    profile: profile ?? this.profile,
    identity: identity ?? this.identity,
    selfie: selfie ?? this.selfie,
  );

  @override
  List<Object?> get props => [phone, profile, identity, selfie];
}

/// ST01 · حسابي: البيانات والأرقام.
class MyAccount extends Equatable {
  const MyAccount({
    required this.id,
    required this.name,
    required this.phone,
    required this.country,
    this.city = '',
    this.bio = '',
    this.avatarUrl,
    this.accountType = AccountType.sellerBuyer,
    this.verification = const AccountVerification(),
    this.favoritesCount = 0,
    this.myAdsCount = 0,
    this.myBidsCount = 0,
    this.followingCount = 0,
    this.unreadMessages = 0,
  });

  final String id;

  /// فاضي للحساب الجديد (التسجيل برقم الجوال بس): بينطلب أول ما يضيف إعلان أو بالتوثيق.
  final String name;

  /// دولي: +966551234567
  final String phone;
  final Country country;
  final String city;

  /// «نبذة عنك» (200 حرف).
  final String bio;

  /// رابط أو مسار محلي بعد التعديل.
  final String? avatarUrl;
  final AccountType accountType;
  final AccountVerification verification;
  final int favoritesCount;
  final int myAdsCount;
  final int myBidsCount;
  final int followingCount;
  final int unreadMessages;

  MyAccount copyWith({
    String? name,
    String? phone,
    Country? country,
    String? city,
    String? bio,
    String? avatarUrl,
    AccountVerification? verification,
  }) {
    return MyAccount(
      id: id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      country: country ?? this.country,
      city: city ?? this.city,
      bio: bio ?? this.bio,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      accountType: accountType,
      verification: verification ?? this.verification,
      favoritesCount: favoritesCount,
      myAdsCount: myAdsCount,
      myBidsCount: myBidsCount,
      followingCount: followingCount,
      unreadMessages: unreadMessages,
    );
  }

  bool get hasName => name.trim().isNotEmpty;

  @override
  List<Object?> get props => [
    id,
    name,
    phone,
    country,
    city,
    bio,
    avatarUrl,
    accountType,
    verification,
    favoritesCount,
    myAdsCount,
    myBidsCount,
    followingCount,
    unreadMessages,
  ];
}

/// ST02 · «حفظ التغييرات». [avatarPath]: صورة جديدة من الجهاز.
class ProfileUpdate extends Equatable {
  const ProfileUpdate({
    required this.name,
    required this.country,
    required this.city,
    required this.bio,
    this.avatarPath,
  });

  final String name;
  final Country country;
  final String city;
  final String bio;
  final String? avatarPath;

  @override
  List<Object?> get props => [name, country, city, bio, avatarPath];
}

/// نوع الوثيقة (ST05-1).
enum IdentityType {
  nationalId('national_id'),
  residency('residency');

  IdentityType(this.apiValue);

  final String apiValue;
}

/// ST05-1 · الهوية الوطنية / الإقامة بالوجهين.
class IdentitySubmission extends Equatable {
  const IdentitySubmission({
    required this.type,
    required this.number,
    required this.frontPath,
    required this.backPath,
  });

  final IdentityType type;
  final String number;
  final String frontPath;
  final String backPath;

  @override
  List<Object?> get props => [type, number, frontPath, backPath];
}

/// جهاز مسجّل دخول منه (ST04).
class LoggedDevice extends Equatable {
  const LoggedDevice({
    required this.id,
    required this.name,
    required this.lastActiveAt,
    this.location = '',
    this.isCurrent = false,
    this.isMobile = true,
  });

  final String id;

  /// «iPhone 15 Pro»، «Chrome · Windows».
  final String name;
  final String location;
  final DateTime lastActiveAt;
  final bool isCurrent;

  /// جوال أو كمبيوتر (الأيقونة).
  final bool isMobile;

  @override
  List<Object?> get props => [id, name, location, lastActiveAt, isCurrent, isMobile];
}

/// ST04 · الحماية والأجهزة.
class SecuritySettings extends Equatable {
  const SecuritySettings({this.twoFactor = false, this.biometric = false, this.devices = const []});

  final bool twoFactor;
  final bool biometric;
  final List<LoggedDevice> devices;

  SecuritySettings copyWith({bool? twoFactor, bool? biometric, List<LoggedDevice>? devices}) => SecuritySettings(
    twoFactor: twoFactor ?? this.twoFactor,
    biometric: biometric ?? this.biometric,
    devices: devices ?? this.devices,
  );

  @override
  List<Object?> get props => [twoFactor, biometric, devices];
}

/// ST06 · مفاتيح الإشعارات.
enum NotificationSetting {
  muteAll('mute_all'),
  muteProjects('mute_projects'),
  auction('auction'),
  messages('messages'),
  following('following'),
  myAds('my_ads'),
  priceAlerts('price_alerts'),
  offers('offers'),
  sms('sms'),
  whatsapp('whatsapp'),
  doNotDisturb('do_not_disturb');

  NotificationSetting(this.apiValue);

  final String apiValue;
}

class NotificationSettings extends Equatable {
  const NotificationSettings({this.values = const {}, this.mutedSellers = 0, this.followingCount = 0});

  final Map<NotificationSetting, bool> values;

  /// «مكتوم: 2 من 6».
  final int mutedSellers;
  final int followingCount;

  bool isOn(NotificationSetting setting) => values[setting] ?? false;

  NotificationSettings copyWith({Map<NotificationSetting, bool>? values, int? mutedSellers, int? followingCount}) =>
      NotificationSettings(
        values: values ?? this.values,
        mutedSellers: mutedSellers ?? this.mutedSellers,
        followingCount: followingCount ?? this.followingCount,
      );

  NotificationSettings toggled(NotificationSetting setting, {required bool on}) =>
      copyWith(values: {...values, setting: on});

  @override
  List<Object?> get props => [values, mutedSellers, followingCount];
}
