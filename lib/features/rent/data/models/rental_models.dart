import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/projects/data/models/project_models.dart';
import 'package:etmam/features/projects/domain/entities/project_details.dart';
import 'package:etmam/features/rent/domain/entities/rental.dart';

/// تحويل ردود السيرفر للإيجارات (snake_case حسب الاتفاق مع الباك اند).
abstract final class RentalModels {
  static RentListing listingFromJson(Map<String, dynamic> json) => RentListing(
    id: json['id'].toString(),
    number: (json['number'] as num?)?.toInt() ?? 0,
    title: json['title'] as String? ?? '',
    country: Country.fromCode(json['country'] as String?),
    category: RentCategory.fromApi(json['category'] as String?),
    duration: RentDuration.fromApi(json['duration'] as String?),
    city: json['city'] as String?,
    imageUrl: json['image'] as String?,
    price: json['price'] as num?,
    isNew: json['is_new'] as bool? ?? false,
    views: (json['views'] as num?)?.toInt() ?? 0,
  );

  static RentalDetails detailsFromJson(Map<String, dynamic> json) {
    final location = json['location'] as Map<String, dynamic>?;
    return RentalDetails(
      id: json['id'].toString(),
      number: (json['number'] as num?)?.toInt() ?? 0,
      title: json['title'] as String? ?? '',
      subtitle: json['subtitle'] as String? ?? '',
      country: Country.fromCode(json['country'] as String?),
      category: RentCategory.fromApi(json['category'] as String?),
      duration: RentDuration.fromApi(json['duration'] as String?),
      city: json['city'] as String?,
      address: json['address'] as String? ?? '',
      postedAt: DateTime.tryParse(json['posted_at'] as String? ?? '')?.toLocal() ?? DateTime.now(),
      images: (json['images'] as List<dynamic>? ?? const []).cast<String>(),
      price: json['price'] as num?,
      views: (json['views'] as num?)?.toInt() ?? 0,
      seller: ProjectDetailsModel.seller(json['seller'] as Map<String, dynamic>? ?? const {}),
      tag: json['tag'] as String?,
      options: [
        for (final option in _maps(json['options']))
          RentOption(RentDuration.fromApi(option['duration'] as String?), option['amount'] as num? ?? 0),
      ],
      specsTitle: json['specs_title'] as String? ?? '',
      specs: _stats(json['specs']),
      amenities: (json['amenities'] as List<dynamic>? ?? const []).cast<String>(),
      description: json['description'] as String? ?? '',
      terms: _stats(json['terms']),
      latitude: (location?['lat'] as num?)?.toDouble(),
      longitude: (location?['lng'] as num?)?.toDouble(),
      favorite: json['is_favorite'] as bool? ?? false,
    );
  }

  static List<ProjectStat> _stats(Object? value) => [
    for (final stat in _maps(value)) ProjectStat(stat['label'] as String? ?? '', stat['value'] as String? ?? ''),
  ];

  static List<Map<String, dynamic>> _maps(Object? value) =>
      (value as List<dynamic>? ?? const []).cast<Map<String, dynamic>>();
}
