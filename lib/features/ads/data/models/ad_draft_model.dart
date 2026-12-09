import 'package:dio/dio.dart';
import 'package:etmam/core/utils/thousands_formatter.dart';
import 'package:etmam/features/ads/domain/entities/ad_draft.dart';

/// [AdDraft] ← جسم الطلب (multipart عشان الصور والمستندات).
abstract final class AdDraftModel {
  /// الحقول بدون الملفات (بتنفع للتست وللـ JSON).
  static Map<String, dynamic> toJson(AdDraft draft) {
    final target = draft.target;
    final texts = <String, String>{
      for (final entry in draft.texts.entries)
        if (entry.value.trim().isNotEmpty) entry.key: entry.value.trim(),
    };
    num? number(String key) => ThousandsFormatter.parse(texts[key] ?? '');
    return {
      'type': target.type.apiValue,
      'category': ?target.category?.apiValue,
      'property_type': ?target.rentType?.apiValue,
      'country': draft.country.code,
      'city': ?draft.city,
      'fields': texts,
      'price': ?number(AdFieldKey.price),
      'negotiable': draft.negotiable,
      'share_percent': draft.sharePercent,
      'stage': draft.stage.apiValue,
      'ownership': draft.ownership.apiValue,
      'deed_available': draft.deedAvailable,
      'lease_ends_at': ?draft.leaseEndsAt?.toIso8601String(),
      'includes': draft.includes.toList(),
      'licenses': [
        for (final license in draft.licenses)
          if (license.active) {'key': license.key, 'expires_at': ?license.expiresAt?.toIso8601String()},
      ],
      if (target.type == AdType.auction) ...{
        'opening_price': ?number(AdFieldKey.openingPrice),
        'min_increment': ?number(AdFieldKey.minIncrement),
        'reserve_price': ?number(AdFieldKey.reservePrice),
        'starts_at': ?draft.auctionStartsAt?.toUtc().toIso8601String(),
        'ends_at': ?draft.auctionEndsAt?.toUtc().toIso8601String(),
      },
      if (target.type == AdType.privateProject)
        'contact': {
          'chat': draft.contactChat,
          'whatsapp': draft.contactWhatsapp,
          if (draft.contactWhatsapp) 'whatsapp_number': ?texts[AdFieldKey.whatsapp],
        },
      if (target.type == AdType.rent) ...{
        'available_from': draft.availableNow ? null : draft.availableFrom?.toIso8601String(),
        'periods': {
          for (final period in draft.periods) period.apiValue: number(AdFieldKey.period(period)),
        },
      },
    };
  }

  static Future<FormData> toFormData(AdDraft draft) async {
    final form = FormData.fromMap(toJson(draft), ListFormat.multiCompatible);
    for (final path in draft.photos) {
      form.files.add(MapEntry('photos[]', await MultipartFile.fromFile(path)));
    }
    for (final path in draft.documents) {
      form.files.add(MapEntry('documents[]', await MultipartFile.fromFile(path)));
    }
    final cover = draft.coverPhoto;
    if (cover != null) form.files.add(MapEntry('cover', await MultipartFile.fromFile(cover)));
    return form;
  }
}
