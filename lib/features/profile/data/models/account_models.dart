import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/auth/domain/entities/account_type.dart';
import 'package:etmam/features/profile/domain/entities/account.dart';
import 'package:etmam/features/profile/domain/entities/support.dart';

/// تحويل ردود «حسابي» والدعم (snake_case) للـ entities.
abstract final class AccountModels {
  static Map<String, dynamic> _map(Object? value) => value is Map<String, dynamic> ? value : const {};

  /// الرد ممكن يكون {data: {...}} أو الكائن نفسه.
  static Map<String, dynamic> data(Map<String, dynamic>? body) {
    final json = body ?? const <String, dynamic>{};
    final inner = json['data'];
    return inner is Map<String, dynamic> ? inner : json;
  }

  static List<T> list<T>(Object? value, T Function(Map<String, dynamic>) parse) =>
      value is List ? value.whereType<Map<String, dynamic>>().map(parse).toList() : const [];

  static DateTime _date(Object? value) => DateTime.tryParse(value as String? ?? '')?.toLocal() ?? DateTime.now();

  static AccountVerification verification(Map<String, dynamic> json) => AccountVerification(
    phone: VerificationState.fromApi(json['phone'] as String? ?? 'verified'),
    profile: VerificationState.fromApi(json['profile'] as String?),
    identity: VerificationState.fromApi(json['identity'] as String?),
    selfie: VerificationState.fromApi(json['selfie'] as String?),
  );

  static MyAccount account(Map<String, dynamic> json) {
    final stats = _map(json['stats']);
    return MyAccount(
      id: json['id'].toString(),
      name: json['name'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      country: Country.values.firstWhere((country) => country.code == json['country'], orElse: () => Country.saudi),
      city: json['city'] as String? ?? '',
      bio: json['bio'] as String? ?? '',
      avatarUrl: json['avatar'] as String?,
      accountType: AccountType.values.firstWhere(
        (type) => type.apiValue == json['account_type'],
        orElse: () => AccountType.sellerBuyer,
      ),
      verification: verification(_map(json['verification'])),
      favoritesCount: stats['favorites'] as int? ?? 0,
      myAdsCount: stats['ads'] as int? ?? 0,
      myBidsCount: stats['bids'] as int? ?? 0,
      followingCount: stats['following'] as int? ?? 0,
      unreadMessages: stats['unread_messages'] as int? ?? 0,
    );
  }

  static LoggedDevice device(Map<String, dynamic> json) => LoggedDevice(
    id: json['id'].toString(),
    name: json['name'] as String? ?? '',
    location: json['location'] as String? ?? '',
    lastActiveAt: _date(json['last_active_at']),
    isCurrent: json['current'] as bool? ?? false,
    isMobile: (json['type'] as String? ?? 'mobile') == 'mobile',
  );

  static SecuritySettings security(Map<String, dynamic> json) => SecuritySettings(
    twoFactor: json['two_factor'] as bool? ?? false,
    biometric: json['biometric'] as bool? ?? false,
    devices: list(json['devices'], device),
  );

  static NotificationSettings notifications(Map<String, dynamic> json) => NotificationSettings(
    values: {for (final setting in NotificationSetting.values) setting: json[setting.apiValue] as bool? ?? false},
    mutedSellers: json['muted_sellers'] as int? ?? 0,
    followingCount: json['following_count'] as int? ?? 0,
  );

  static FaqItem faq(Map<String, dynamic> json) => FaqItem(
    id: json['id'].toString(),
    topic: FaqTopic.fromApi(json['topic'] as String?),
    question: json['question'] as String? ?? '',
    answer: json['answer'] as String? ?? '',
  );

  static SupportContact contact(Map<String, dynamic> json) => SupportContact(
    whatsapp: json['whatsapp'] as String? ?? '',
    email: json['email'] as String? ?? '',
    fromHour: json['from_hour'] as int? ?? 9,
    toHour: json['to_hour'] as int? ?? 23,
    replyMinutes: json['reply_minutes'] as int? ?? 3,
  );

  static LegalDocument legal(LegalDocumentType type, Map<String, dynamic> json) => LegalDocument(
    type: type,
    updatedAt: _date(json['updated_at']),
    sections: list(
      json['sections'],
      (section) => LegalSection(title: section['title'] as String? ?? '', body: section['body'] as String? ?? ''),
    ),
  );

  static MyReport report(Map<String, dynamic> json) => MyReport(
    id: json['id'].toString(),
    code: json['code'] as String? ?? '',
    subject: ReportSubject.fromApi(json['subject'] as String?),
    targetName: json['target_name'] as String? ?? '',
    reason: json['reason'] as String? ?? '',
    status: ReportStatus.fromApi(json['status'] as String?),
    createdAt: _date(json['created_at']),
    listingNumber: json['listing_number'] as String?,
    outcome: json['outcome'] as String? ?? '',
    hasNewReply: json['has_new_reply'] as bool? ?? false,
  );

  static MyReportDetails reportDetails(Map<String, dynamic> json) {
    final reply = json['reply'];
    return MyReportDetails(
      report: report(json),
      description: json['description'] as String? ?? '',
      location: json['location'] as String? ?? '',
      attachments: json['attachments_count'] as int? ?? 0,
      stages: list(
        json['stages'],
        (stage) => ReportStage(title: stage['title'] as String? ?? '', at: _date(stage['at'])),
      ),
      reply: reply is Map<String, dynamic>
          ? ReportReply(
              text: reply['text'] as String? ?? '',
              at: _date(reply['at']),
              action: reply['action'] as String? ?? '',
            )
          : null,
      helpful: json['helpful'] as bool?,
    );
  }
}
