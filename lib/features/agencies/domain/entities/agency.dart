import 'package:equatable/equatable.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/agencies/domain/entities/trade_category.dart';
import 'package:etmam/features/projects/domain/entities/project_details.dart';

/// «حصرية» (برتقالي) أو «غير حصرية» (بنفسجي).
enum AgencyType {
  exclusive('exclusive'),
  nonExclusive('non_exclusive');

  AgencyType(this.apiValue);

  final String apiValue;

  static AgencyType fromApi(String? value) =>
      values.firstWhere((type) => type.apiValue == value, orElse: () => AgencyType.exclusive);
}

/// إعلان وكالة (VD01 والتفاصيل VD-D01 ← VD-D04): صاحب البضاعة بيدوّر على وكيل.
class Agency extends Equatable {
  const Agency({
    required this.id,
    required this.name,
    required this.owner,
    required this.category,
    required this.type,
    required this.country,
    required this.city,
    required this.coverage,
    required this.description,
    required this.seller,
    required this.images,
    required this.postedAt,
    this.capitalFrom,
  });

  final String id;

  /// «وكالة حفاضات ومناديل أطفال».
  final String name;

  /// اسم الشركة / المالك («مؤسسة رواسي للتجارة»).
  final String owner;
  final TradeCategory category;
  final AgencyType type;
  final Country country;
  final String city;

  /// منطقة التغطية المطلوبة («منطقة الرياض»).
  final String coverage;

  /// «وصف مختصر» من المعلن.
  final String description;
  final ProjectSeller seller;
  final List<String> images;
  final DateTime postedAt;

  /// رأس المال المطلوب (بعملة [country]). null = «قابل للتفاوض».
  final num? capitalFrom;

  String? get coverImage => images.isEmpty ? null : images.first;

  @override
  List<Object?> get props => [
    id,
    name,
    owner,
    category,
    type,
    country,
    city,
    coverage,
    description,
    seller,
    images,
    postedAt,
    capitalFrom,
  ];
}
