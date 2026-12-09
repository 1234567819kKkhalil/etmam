import 'package:equatable/equatable.dart';
import 'package:etmam/features/agencies/domain/entities/agency.dart';
import 'package:etmam/features/agencies/domain/entities/distributor.dart';
import 'package:etmam/features/industries/domain/entities/saudi_factory.dart';

/// حالة إعلان الحساب التجاري (DL00): «نشط» أو «موقف مؤقت».
/// هي نفسها فلاتر التاب: «نشطة (1)» و«موقوفة (1)».
enum BusinessAdStatus {
  active('active'),
  paused('paused');

  BusinessAdStatus(this.apiValue);

  final String apiValue;

  static BusinessAdStatus fromApi(String? value) =>
      values.firstWhere((status) => status.apiValue == value, orElse: () => active);
}

/// إعلان الحساب التجاري بـ «صفقاتي» (DL00 / DL00-1): نفس بيانات الوكالة / الموزّع / المصنع
/// اللي بتطلع للتجار بأقسامها، ومعها الحالة والأرقام اللي بيشوفها صاحب الإعلان بس.
/// حساب المنتجات بفيجما بيعرض نفس شاشات الموزّع، فإعلانه [DistributorAd].
sealed class BusinessAd extends Equatable {
  const BusinessAd({required this.status, required this.views, required this.chats, required this.saves});

  final BusinessAdStatus status;
  final int views;
  final int chats;

  /// كم تاجر حفظه بالمفضلة.
  final int saves;

  String get id;

  String get title;

  List<String> get images;

  DateTime get postedAt;

  String? get coverImage => images.isEmpty ? null : images.first;

  bool get isActive => status == BusinessAdStatus.active;

  BusinessAd withStatus(BusinessAdStatus status);

  @override
  List<Object?> get props => [status, views, chats, saves];
}

final class AgencyAd extends BusinessAd {
  const AgencyAd({
    required this.agency,
    required super.status,
    required super.views,
    required super.chats,
    required super.saves,
  });

  final Agency agency;

  @override
  String get id => agency.id;

  @override
  String get title => agency.name;

  @override
  List<String> get images => agency.images;

  @override
  DateTime get postedAt => agency.postedAt;

  @override
  AgencyAd withStatus(BusinessAdStatus status) =>
      AgencyAd(agency: agency, status: status, views: views, chats: chats, saves: saves);

  @override
  List<Object?> get props => [...super.props, agency];
}

final class DistributorAd extends BusinessAd {
  const DistributorAd({
    required this.distributor,
    required super.status,
    required super.views,
    required super.chats,
    required super.saves,
  });

  final Distributor distributor;

  @override
  String get id => distributor.id;

  @override
  String get title => distributor.name;

  @override
  List<String> get images => distributor.images;

  @override
  DateTime get postedAt => distributor.postedAt;

  @override
  DistributorAd withStatus(BusinessAdStatus status) =>
      DistributorAd(distributor: distributor, status: status, views: views, chats: chats, saves: saves);

  @override
  List<Object?> get props => [...super.props, distributor];
}

final class FactoryAd extends BusinessAd {
  const FactoryAd({
    required this.factory,
    required super.status,
    required super.views,
    required super.chats,
    required super.saves,
  });

  final SaudiFactory factory;

  @override
  String get id => factory.id;

  @override
  String get title => factory.name;

  @override
  List<String> get images => factory.images;

  @override
  DateTime get postedAt => factory.postedAt;

  @override
  FactoryAd withStatus(BusinessAdStatus status) =>
      FactoryAd(factory: factory, status: status, views: views, chats: chats, saves: saves);

  @override
  List<Object?> get props => [...super.props, factory];
}

/// قائمة التاب مع عدّادات الفلترين.
typedef BusinessAdsPage = ({List<BusinessAd> items, Map<BusinessAdStatus, int> counts});
