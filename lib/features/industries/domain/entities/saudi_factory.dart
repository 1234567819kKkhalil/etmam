import 'package:equatable/equatable.dart';
import 'package:etmam/features/industries/domain/entities/industry.dart';
import 'package:etmam/features/projects/domain/entities/project_details.dart';

/// مصنع سعودي بيورّد للكويت (SI01 والتفاصيل SI02).
class SaudiFactory extends Equatable {
  const SaudiFactory({
    required this.id,
    required this.name,
    required this.industry,
    required this.city,
    required this.summary,
    required this.about,
    required this.sells,
    required this.leadTime,
    required this.seller,
    required this.images,
    required this.postedAt,
    this.verified = false,
  });

  final String id;

  /// «مصنع مياه نبع الجنوب».
  final String name;
  final Industry industry;

  /// مدينة المصنع بالسعودية («أبها»).
  final String city;

  /// سطرين على الكرت.
  final String summary;

  /// «وصف المصنع» بالتفاصيل.
  final String about;

  /// «شو بيبيع» («مياه شرب معبأة، مياه قلوية، جالونات مياه»).
  final String sells;

  /// «مدة التوريد للكويت» («من 5 إلى 7 أيام»).
  final String leadTime;
  final ProjectSeller seller;
  final List<String> images;
  final DateTime postedAt;

  /// «مصنع موثّق».
  final bool verified;

  String? get coverImage => images.isEmpty ? null : images.first;

  @override
  List<Object?> get props => [
    id,
    name,
    industry,
    city,
    summary,
    about,
    sells,
    leadTime,
    seller,
    images,
    postedAt,
    verified,
  ];
}
