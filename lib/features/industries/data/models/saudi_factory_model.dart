import 'package:etmam/features/agencies/data/models/trade_models.dart';
import 'package:etmam/features/industries/domain/entities/industry.dart';
import 'package:etmam/features/industries/domain/entities/saudi_factory.dart';

/// تحويل رد السيرفر (snake_case) لمصنع سعودي.
abstract final class SaudiFactoryModel {
  static SaudiFactory fromJson(Map<String, dynamic> json) => SaudiFactory(
    id: json['id'].toString(),
    name: json['name'] as String? ?? '',
    industry: Industry.fromApi(json['industry'] as String?),
    city: json['city'] as String? ?? '',
    summary: json['summary'] as String? ?? '',
    about: json['about'] as String? ?? json['summary'] as String? ?? '',
    sells: json['sells'] as String? ?? '',
    leadTime: json['lead_time'] as String? ?? '',
    seller: TradeModels.seller(json),
    images: TradeModels.images(json),
    postedAt: TradeModels.date(json['posted_at']),
    verified: json['verified'] as bool? ?? false,
  );
}
