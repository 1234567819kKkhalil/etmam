import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:etmam/features/auth/data/models/otp_challenge_model.dart';
import 'package:etmam/features/auth/data/models/user_model.dart';
import 'package:etmam/features/auth/domain/entities/account_type.dart';
import 'package:etmam/features/auth/domain/entities/register_params.dart';

/// تسجيل دخول وإنشاء حساب تجريبي لحد ما يجهز الـ API: أي رقم وأي رمز تحقق بيمشوا.
/// لتشغيل الـ API الحقيقي: flutter run --dart-define=FAKE_DATA=false
class AuthFakeDataSource implements AuthRemoteDataSource {
  static const Duration _latency = Duration(milliseconds: 700);
  static const String _token = 'fake-token';

  /// صاحب كل رمز تحقق، عشان بعد التحقق نرجّع نفس الحساب.
  final Map<String, UserModel> _pending = {};
  int _sequence = 0;

  @override
  Future<OtpChallengeModel> requestLoginOtp({required String phone}) async {
    await Future<void>.delayed(_latency);
    final challengeId = _nextId('login');
    _pending[challengeId] = UserModel(
      id: 'u1',
      name: 'سعيد القحطاني',
      phone: phone,
      countryCode: _countryOf(phone).code,
    );
    return _challenge(challengeId, phone);
  }

  @override
  Future<OtpChallengeModel> register(RegisterParams params) async {
    await Future<void>.delayed(_latency);
    final challengeId = _nextId('otp');
    // حساب جديد: لسا ما في اسم ولا بيانات، بتنطلب بالتوثيق (والاسم مع أول إعلان)
    _pending[challengeId] = UserModel(
      id: _nextId(params.businessKind == null ? 'u' : 'b'),
      name: '',
      phone: params.fullPhone,
      countryCode: params.country.code,
      accountType: params.accountType,
      businessKind: params.businessKind,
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
          name: '',
          phone: '',
          countryCode: 'KW',
          accountType: AccountType.business,
          businessKind: BusinessKind.agency,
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

  /// الدولة من مفتاح الرقم (+966 ← السعودية).
  static Country _countryOf(String phone) =>
      Country.values.firstWhere((country) => phone.startsWith(country.dialCode), orElse: () => Country.kuwait);

  OtpChallengeModel _challenge(String id, String phone) => OtpChallengeModel(
    id: id,
    phoneLastDigits: phone.length > 4 ? phone.substring(phone.length - 4) : phone,
  );
}
