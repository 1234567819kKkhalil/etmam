import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/projects/domain/entities/project_category.dart';
import 'package:etmam/features/projects/domain/entities/project_details.dart';
import 'package:etmam/features/projects/domain/entities/sale_project.dart';

/// تحويل ردود السيرفر لمشاريع (الحقول snake_case حسب الاتفاق مع الباك اند).
abstract final class SaleProjectModel {
  static SaleProject fromJson(Map<String, dynamic> json) => SaleProject(
    id: json['id'].toString(),
    number: _int(json['number']),
    title: json['title'] as String? ?? '',
    country: Country.fromCode(json['country'] as String?),
    category: ProjectCategory.fromApi(json['category'] as String?),
    city: json['city'] as String?,
    imageUrl: json['image'] as String?,
    price: json['price'] as num?,
    isNew: json['is_new'] as bool? ?? false,
    views: _int(json['views']),
  );
}

abstract final class ProjectDetailsModel {
  static ProjectDetails fromJson(Map<String, dynamic> json) {
    final rent = json['rent'] as Map<String, dynamic>?;
    final location = json['location'] as Map<String, dynamic>?;
    return ProjectDetails(
      id: json['id'].toString(),
      number: _int(json['number']),
      title: json['title'] as String? ?? '',
      subtitle: json['subtitle'] as String? ?? '',
      country: Country.fromCode(json['country'] as String?),
      category: ProjectCategory.fromApi(json['category'] as String?),
      city: json['city'] as String?,
      address: json['address'] as String? ?? '',
      postedAt: _date(json['posted_at']),
      images: _strings(json['images']),
      price: json['price'] as num?,
      negotiable: json['negotiable'] as bool? ?? false,
      isNew: json['is_new'] as bool? ?? false,
      views: _int(json['views']),
      seller: seller(json['seller'] as Map<String, dynamic>? ?? const {}),
      statsTitle: json['stats_title'] as String? ?? '',
      stats: [
        for (final stat in _maps(json['stats']))
          ProjectStat(stat['label'] as String? ?? '', stat['value'] as String? ?? ''),
      ],
      stage: ProjectStage.fromApi(json['stage'] as String?),
      sharePercent: _int(json['share_percent'], fallback: 100),
      rent: rent == null
          ? null
          : ProjectRent(
              kind: RentKind.fromApi(rent['kind'] as String?),
              annualAmount: rent['annual_amount'] as num? ?? 0,
              term: rent['term'] as String? ?? '',
              endsAt: _date(rent['ends_at']),
              paidMonths: _int(rent['paid_months']),
            ),
      description: json['description'] as String? ?? '',
      includes: _strings(json['includes']),
      saleReason: json['sale_reason'] as String?,
      licenses: [
        for (final license in _maps(json['licenses']))
          ProjectLicense(
            name: license['name'] as String? ?? '',
            expiresAt: _date(license['expires_at']),
            active: license['active'] as bool? ?? _date(license['expires_at']).isAfter(DateTime.now()),
          ),
      ],
      documents: [
        for (final document in _maps(json['documents']))
          ProjectDocument(
            name: document['name'] as String? ?? '',
            type: DocumentType.fromApi(document['type'] as String?),
            sizeKb: _int(document['size_kb']),
            url: document['url'] as String?,
          ),
      ],
      latitude: (location?['lat'] as num?)?.toDouble(),
      longitude: (location?['lng'] as num?)?.toDouble(),
      favorite: json['is_favorite'] as bool? ?? false,
    );
  }

  static ProjectSeller seller(Map<String, dynamic> json) => ProjectSeller(
    userId: (json['id'] ?? '').toString(),
    name: json['name'] as String? ?? '',
    phone: json['phone'] as String? ?? '',
    avatarUrl: json['avatar'] as String?,
    verified: json['verified'] as bool? ?? false,
    memberSince: json['member_since'] as int?,
    tagline: json['tagline'] as String?,
  );
}

int _int(Object? value, {int fallback = 0}) => switch (value) {
  final int number => number,
  final num number => number.toInt(),
  final String text => int.tryParse(text) ?? fallback,
  _ => fallback,
};

DateTime _date(Object? value) => DateTime.tryParse(value as String? ?? '')?.toLocal() ?? DateTime.now();

List<String> _strings(Object? value) => (value as List<dynamic>? ?? const []).cast<String>();

List<Map<String, dynamic>> _maps(Object? value) => (value as List<dynamic>? ?? const []).cast<Map<String, dynamic>>();
