import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/ads/domain/entities/ad_form_spec.dart';

List<AdSpecField> _fields(Object? json) => [
  if (json is List)
    for (final item in json.whereType<Map<String, dynamic>>())
      AdSpecField(
        key: item['key']?.toString() ?? '',
        label: item['label'] as String? ?? '',
        hint: item['hint'] as String? ?? '',
      ),
];

List<String> _strings(Object? json) => json is List ? json.whereType<String>().toList() : const [];

/// خانات القسم من السيرفر (snake_case) ← [CategoryFormSpec].
abstract final class CategoryFormSpecModel {
  static CategoryFormSpec fromJson(Map<String, dynamic> json) => CategoryFormSpec(
    cardTitle: json['card_title'] as String? ?? '',
    fields: _fields(json['fields']),
    includes: _strings(json['includes']),
    defaultIncludes: _strings(json['default_includes']).toSet(),
    hasOwnership: json['has_ownership'] as bool? ?? true,
    titleHint: json['title_hint'] as String? ?? '',
    summaryHint: json['summary_hint'] as String? ?? '',
    addressHint: json['address_hint'] as String? ?? '',
    reasonHint: json['reason_hint'] as String? ?? '',
    privateSummaryHint: json['private_summary_hint'] as String? ?? '',
    priceHint: json['price_hint'] as String? ?? '',
    country: Country.fromCode(json['country'] as String? ?? Country.saudi.code),
    city: json['city'] as String?,
  );
}

/// خانات نوع العقار من السيرفر ← [RentFormSpec].
abstract final class RentFormSpecModel {
  static RentFormSpec fromJson(Map<String, dynamic> json) {
    final hints = json['period_hints'];
    return RentFormSpec(
      detailsTitle: json['details_title'] as String? ?? '',
      details: _fields(json['details']),
      amenities: _strings(json['amenities']),
      terms: _fields(json['terms']),
      periodHints: {
        if (hints is Map<String, dynamic>)
          for (final period in RentPeriod.values)
            if (hints[period.apiValue] case final String hint) period: hint,
      },
      defaultPeriods: {
        for (final value in _strings(json['default_periods']))
          for (final period in RentPeriod.values)
            if (period.apiValue == value) period,
      },
      defaultAmenities: _strings(json['default_amenities']).toSet(),
      titleHint: json['title_hint'] as String? ?? '',
      summaryHint: json['summary_hint'] as String? ?? '',
      districtHint: json['district_hint'] as String? ?? '',
      country: Country.fromCode(json['country'] as String? ?? Country.saudi.code),
      city: json['city'] as String?,
    );
  }
}
