import 'package:equatable/equatable.dart';

/// تصنيفات مركز المساعدة (ST10).
enum FaqTopic {
  auction('auction'),
  contact('contact'),
  security('security'),
  account('account'),
  buying('buying');

  const FaqTopic(this.apiValue);

  final String apiValue;

  static FaqTopic fromApi(String? value) =>
      values.firstWhere((topic) => topic.apiValue == value, orElse: () => FaqTopic.account);
}

class FaqItem extends Equatable {
  const FaqItem({required this.id, required this.topic, required this.question, required this.answer});

  final String id;
  final FaqTopic topic;
  final String question;
  final String answer;

  @override
  List<Object?> get props => [id, topic, question, answer];
}

/// ST11 · طرق التواصل مع فريق إتمام.
class SupportContact extends Equatable {
  const SupportContact({
    required this.whatsapp,
    required this.email,
    this.fromHour = 9,
    this.toHour = 23,
    this.replyMinutes = 3,
  });

  final String whatsapp;
  final String email;

  /// «متواجدين يومياً من 9 الصبح لـ 11 بالليل».
  final int fromHour;
  final int toHour;

  /// «متوسط الرد: 3 دقائق».
  final int replyMinutes;

  @override
  List<Object?> get props => [whatsapp, email, fromHour, toHour, replyMinutes];
}

/// ST12 · الشروط والأحكام، أو سياسة الخصوصية.
enum LegalDocumentType {
  terms('terms'),
  privacy('privacy');

  const LegalDocumentType(this.apiValue);

  final String apiValue;
}

class LegalSection extends Equatable {
  const LegalSection({required this.title, required this.body});

  final String title;
  final String body;

  @override
  List<Object?> get props => [title, body];
}

class LegalDocument extends Equatable {
  const LegalDocument({required this.type, required this.updatedAt, this.sections = const []});

  final LegalDocumentType type;
  final DateTime updatedAt;
  final List<LegalSection> sections;

  @override
  List<Object?> get props => [type, updatedAt, sections];
}

/// ST18 · حالة البلاغ.
enum ReportStatus {
  review('review'),
  resolved('resolved'),
  rejected('rejected');

  const ReportStatus(this.apiValue);

  final String apiValue;

  static ReportStatus fromApi(String? value) =>
      values.firstWhere((status) => status.apiValue == value, orElse: () => ReportStatus.review);
}

/// على شو البلاغ (الأيقونة والعنوان).
enum ReportSubject {
  chat('chat'),
  listing('listing'),
  seller('seller');

  const ReportSubject(this.apiValue);

  final String apiValue;

  static ReportSubject fromApi(String? value) =>
      values.firstWhere((subject) => subject.apiValue == value, orElse: () => ReportSubject.listing);
}

/// فلتر بلاغاتي.
enum ReportsFilter {
  all,
  review,
  resolved,
  rejected;

  bool matches(ReportStatus status) => switch (this) {
    ReportsFilter.all => true,
    ReportsFilter.review => status == ReportStatus.review,
    ReportsFilter.resolved => status == ReportStatus.resolved,
    ReportsFilter.rejected => status == ReportStatus.rejected,
  };
}

/// كرت بلاغ (ST18).
class MyReport extends Equatable {
  const MyReport({
    required this.id,
    required this.code,
    required this.subject,
    required this.targetName,
    required this.reason,
    required this.status,
    required this.createdAt,
    this.listingNumber,
    this.outcome = '',
    this.hasNewReply = false,
  });

  final String id;

  /// «R-20418».
  final String code;
  final ReportSubject subject;

  /// «مطعم شاورما للبيع»، «ماجد الشهري».
  final String targetName;
  final String reason;
  final ReportStatus status;
  final DateTime createdAt;

  /// «ET-10482» (بلاغ عن إعلان).
  final String? listingNumber;

  /// السطر تحت: «الإدارة بتراجع بلاغك هلأ»، «تم إيقاف حساب البائع».
  final String outcome;

  /// «ردّ جديد من الإدارة» (الكرت بإطار بنفسجي).
  final bool hasNewReply;

  @override
  List<Object?> get props => [
    id,
    code,
    subject,
    targetName,
    reason,
    status,
    createdAt,
    listingNumber,
    outcome,
    hasNewReply,
  ];
}

/// مرحلة بخط سير البلاغ (ST19).
class ReportStage extends Equatable {
  const ReportStage({required this.title, required this.at});

  final String title;
  final DateTime at;

  @override
  List<Object?> get props => [title, at];
}

/// ردّ إدارة إتمام.
class ReportReply extends Equatable {
  const ReportReply({required this.text, required this.at, this.action = ''});

  final String text;
  final DateTime at;

  /// «الإجراء: تعديل الإعلان وتنبيه المعلن».
  final String action;

  @override
  List<Object?> get props => [text, at, action];
}

/// ST19 · تفاصيل البلاغ.
class MyReportDetails extends Equatable {
  const MyReportDetails({
    required this.report,
    this.description = '',
    this.location = '',
    this.attachments = 0,
    this.stages = const [],
    this.reply,
    this.helpful,
  });

  final MyReport report;

  /// «اللي كتبته».
  final String description;

  /// «الرياض» بسطر الإعلان.
  final String location;

  /// «صورتين مرفقات».
  final int attachments;
  final List<ReportStage> stages;
  final ReportReply? reply;

  /// «كان الرد مفيد؟» (null = لسا ما جاوب).
  final bool? helpful;

  MyReportDetails withHelpful({required bool helpful}) => MyReportDetails(
    report: report,
    description: description,
    location: location,
    attachments: attachments,
    stages: stages,
    reply: reply,
    helpful: helpful,
  );

  @override
  List<Object?> get props => [report, description, location, attachments, stages, reply, helpful];
}
