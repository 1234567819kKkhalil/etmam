import 'package:etmam/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:etmam/features/auth/data/models/otp_challenge_model.dart';
import 'package:etmam/features/auth/data/models/user_model.dart';
import 'package:etmam/features/auth/domain/entities/account_type.dart';
import 'package:etmam/features/auth/domain/entities/business_register_params.dart';
import 'package:etmam/features/auth/domain/entities/register_params.dart';

/// تسجيل دخول وإنشاء حساب تجريبي لحد ما يجهز الـ API: أي رقم وكلمة سر وأي رمز تحقق بيمشوا.
/// لتشغيل الـ API الحقيقي: flutter run --dart-define=FAKE_DATA=false
class AuthFakeDataSource implements AuthRemoteDataSource {
  static const Duration _latency = Duration(milliseconds: 700);
  static const String _token = 'fake-token';

  /// صاحب كل رمز تحقق، عشان بعد التحقق نرجّع نفس الحساب.
  final Map<String, UserModel> _pending = {};
  int _sequence = 0;

  @override
  Future<LoginResponse> login({required String phone, required String password}) async {
    await Future<void>.delayed(_latency);
    return (
      token: _token,
      user: UserModel(id: 'u1', name: 'سعيد القحطاني', phone: phone, countryCode: 'KW'),
    );
  }

  @override
  Future<LoginResponse> register(RegisterParams params) async {
    await Future<void>.delayed(_latency);
    return (
      token: _token,
      user: UserModel(
        id: _nextId('u'),
        name: params.fullName,
        phone: params.fullPhone,
        countryCode: params.country.code,
        city: params.city,
        accountType: params.accountType,
      ),
    );
  }

  @override
  Future<OtpChallengeModel> registerBusiness(BusinessRegisterParams params) async {
    await Future<void>.delayed(_latency);
    final challengeId = _nextId('otp');
    _pending[challengeId] = UserModel(
      id: _nextId('b'),
      name: params.companyName,
      phone: params.fullPhone,
      countryCode: params.hqCountry.code,
      city: params.hqCity,
      accountType: params.kind == BusinessKind.factory ? AccountType.saudiFactory : AccountType.business,
      businessKind: params.kind,
      businessName: params.companyName,
    );
    return _challenge(challengeId, params.fullPhone);
  }

  @override
  Future<LoginResponse> verifyOtp({required String challengeId, required String code}) async {
    await Future<void>.delayed(_latency);
    final user =
        _pending.remove(challengeId) ??
        const UserModel(
          id: 'b1',
          name: 'شركة إتمام',
          phone: '',
          countryCode: 'KW',
          accountType: AccountType.business,
          businessKind: BusinessKind.agency,
          businessName: 'شركة إتمام',
        );
    return (token: _token, user: user);
  }

  @override
  Future<OtpChallengeModel> resendOtp(String challengeId) async {
    await Future<void>.delayed(_latency);
    return _challenge(challengeId, _pending[challengeId]?.phone ?? '');
  }

  @override
  Future<OtpChallengeModel> requestPasswordReset({required String phone}) async {
    await Future<void>.delayed(_latency);
    return _challenge(_nextId('reset'), phone);
  }

  @override
  Future<String> verifyPasswordResetCode({required String challengeId, required String code}) async {
    await Future<void>.delayed(_latency);
    return 'fake-reset-token';
  }

  @override
  Future<void> resetPassword({required String resetToken, required String newPassword}) =>
      Future<void>.delayed(_latency);

  String _nextId(String prefix) => '$prefix-${++_sequence}';

  OtpChallengeModel _challenge(String id, String phone) => OtpChallengeModel(
    id: id,
    phoneLastDigits: phone.length > 4 ? phone.substring(phone.length - 4) : phone,
  );
}
