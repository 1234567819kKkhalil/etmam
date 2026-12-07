import 'package:equatable/equatable.dart';
import 'package:etmam/features/projects/domain/entities/sale_project.dart';

/// «مرحلة المشروع»: واقف / تشغيل جزئي / تشغيل فعلي.
enum ProjectStage {
  stopped('stopped'),
  partial('partial'),
  operating('operating');

  ProjectStage(this.apiValue);

  final String apiValue;

  static ProjectStage fromApi(String? value) =>
      values.firstWhere((stage) => stage.apiValue == value, orElse: () => ProjectStage.operating);
}

/// صاحب الإعلان (كرت «المعلن»).
class ProjectSeller extends Equatable {
  const ProjectSeller({
    required this.userId,
    required this.name,
    required this.phone,
    this.avatarUrl,
    this.verified = false,
    this.memberSince,
    this.tagline,
  });

  final String userId;
  final String name;
  final String phone;
  final String? avatarUrl;
  final bool verified;

  /// سنة التسجيل («عضو منذ 2023»).
  final int? memberSince;

  /// بدل «موثّق · عضو منذ 2023» للحسابات التجارية («مكتب عقاري موثّق»).
  final String? tagline;

  @override
  List<Object?> get props => [userId, name, phone, avatarUrl, verified, memberSince, tagline];
}

/// مربع بكرت الأرقام («فاتح منذ · 4 سنوات (2022)»).
/// العنوان والقيمة بيوصلوا جاهزين من السيرفر لأن كل قسم إله أرقامه.
class ProjectStat extends Equatable {
  const ProjectStat(this.label, this.value);

  final String label;
  final String value;

  @override
  List<Object?> get props => [label, value];
}

/// نوع كرت الإيجار: عقد محل عادي، أو استضافة سيرفرات (المنصات الإلكترونية).
enum RentKind {
  lease('lease'),
  hosting('hosting');

  RentKind(this.apiValue);

  final String apiValue;

  static RentKind fromApi(String? value) =>
      values.firstWhere((kind) => kind.apiValue == value, orElse: () => RentKind.lease);
}

/// كرت «الإيجار والعقد» / «الاستضافة والتكاليف».
class ProjectRent extends Equatable {
  const ProjectRent({
    required this.annualAmount,
    required this.term,
    required this.endsAt,
    required this.paidMonths,
    this.kind = RentKind.lease,
  });

  final RentKind kind;

  /// الإيجار السنوي / تكلفة السيرفرات السنوية (بعملة المشروع).
  final num annualAmount;

  /// المربع التاني: «6 سنوات» (مدة العقد المتبقية) أو «210 اشتراك» (اشتراكات مدفوعة مقدماً).
  final String term;

  /// نهاية السنة المدفوعة الحالية.
  final DateTime endsAt;

  /// «مدفوع 7 من 12 شهر».
  final int paidMonths;

  static const int monthsPerYear = 12;

  int get monthsLeft => (monthsPerYear - paidMonths).clamp(0, monthsPerYear);

  /// تعبئة شريط التقدّم (المدفوع من السنة).
  double get progress => paidMonths.clamp(0, monthsPerYear) / monthsPerYear;

  @override
  List<Object?> get props => [kind, annualAmount, term, endsAt, paidMonths];
}

/// ترخيص بكرت «التراخيص».
class ProjectLicense extends Equatable {
  const ProjectLicense({required this.name, required this.expiresAt, required this.active});

  final String name;
  final DateTime expiresAt;

  /// «ساري» / «غير ساري».
  final bool active;

  @override
  List<Object?> get props => [name, expiresAt, active];
}

enum DocumentType {
  pdf('pdf'),
  image('image'),
  excel('excel');

  DocumentType(this.apiValue);

  final String apiValue;

  static DocumentType fromApi(String? value) =>
      values.firstWhere((type) => type.apiValue == value, orElse: () => DocumentType.pdf);
}

/// ملف بكرت «المستندات المرفقة».
class ProjectDocument extends Equatable {
  const ProjectDocument({required this.name, required this.type, required this.sizeKb, this.url});

  final String name;
  final DocumentType type;
  final int sizeKb;

  /// رابط الملف للعرض. null = لسا ما رفعه السيرفر.
  final String? url;

  @override
  List<Object?> get props => [name, type, sizeKb, url];
}

/// D01–D31 · تفاصيل إعلان مشروع للبيع. الكروت بتنعرض بنفس الترتيب لكل الأقسام،
/// والكروت اللي ما إلها داتا (مثل الإيجار للرخص التجارية) ما بتطلع.
class ProjectDetails extends SaleProject {
  const ProjectDetails({
    required super.id,
    required super.number,
    required super.title,
    required super.country,
    required super.category,
    required this.subtitle,
    required this.address,
    required this.postedAt,
    required this.images,
    required this.seller,
    required this.statsTitle,
    required this.stats,
    required this.description,
    super.price,
    super.isNew,
    super.views,
    super.city,
    this.negotiable = false,
    this.stage = ProjectStage.operating,
    this.sharePercent = 100,
    this.rent,
    this.includes = const [],
    this.saleReason,
    this.licenses = const [],
    this.documents = const [],
    this.latitude,
    this.longitude,
    this.favorite = false,
  });

  final String subtitle;

  /// «السعودية · الرياض · حي النرجس · شارع الأمير محمد».
  final String address;
  final DateTime postedAt;
  final List<String> images;
  final ProjectSeller seller;
  final bool negotiable;

  /// عنوان كرت الأرقام («أرقام المطعم»، «بيانات الرخصة»، «معلومات المشروع»).
  final String statsTitle;
  final List<ProjectStat> stats;
  final ProjectStage stage;

  /// «نسبة الحصة المعروضة» (100 = بيع كامل).
  final int sharePercent;
  final ProjectRent? rent;
  final String description;
  final List<String> includes;
  final String? saleReason;
  final List<ProjectLicense> licenses;
  final List<ProjectDocument> documents;
  final double? latitude;
  final double? longitude;

  /// بالمفضلة عند المستخدم الحالي.
  final bool favorite;

  bool get isFullSale => sharePercent >= 100;

  /// صورة الكرت = أول صورة بالمعرض.
  @override
  String? get imageUrl => images.isEmpty ? null : images.first;

  @override
  List<Object?> get props => [
    ...super.props,
    subtitle,
    address,
    postedAt,
    images,
    seller,
    negotiable,
    statsTitle,
    stats,
    stage,
    sharePercent,
    rent,
    description,
    includes,
    saleReason,
    licenses,
    documents,
    latitude,
    longitude,
    favorite,
  ];
}
