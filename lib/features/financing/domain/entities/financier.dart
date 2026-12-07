import 'package:equatable/equatable.dart';
import 'package:etmam/core/constants/countries.dart';

/// تبويبين: ممولين أفراد ومندوبي بنوك / جهات بتموّل الشركات.
enum FinancierSegment {
  individuals('individuals'),
  companies('companies');

  FinancierSegment(this.apiValue);

  final String apiValue;

  static FinancierSegment fromApi(String? value) =>
      values.firstWhere((segment) => segment.apiValue == value, orElse: () => FinancierSegment.individuals);
}

/// الممول الفرد بيموّل عن طريق مين («بنك» / «شركة»).
enum FinancingChannel {
  bank('bank'),
  company('company');

  FinancingChannel(this.apiValue);

  final String apiValue;

  static FinancingChannel? fromApi(String? value) {
    for (final channel in values) {
      if (channel.apiValue == value) return channel;
    }
    return null;
  }
}

/// معلن تمويل (فرد أو شركة) — الكرت بالقائمة وصفحة الملف.
class Financier extends Equatable {
  const Financier({
    required this.id,
    required this.userId,
    required this.segment,
    required this.name,
    required this.title,
    required this.adText,
    required this.financingTypes,
    required this.phone,
    required this.country,
    required this.cities,
    required this.postedAt,
    this.avatarUrl,
    this.channel,
    this.employer,
    this.companySizes,
    this.licensedBy,
    this.verified = false,
  });

  final String id;

  /// حساب المعلن (للشات).
  final String userId;
  final FinancierSegment segment;
  final String name;

  /// السطر تحت الاسم («مندوب بنك · بنك الراجحي»).
  final String title;

  /// صورة الفرد أو لوغو الشركة. null = أول حرف على تدرّج.
  final String? avatarUrl;
  final String adText;

  /// «تمويل رواتب»، «تمويل سيارات»...
  final List<String> financingTypes;
  final String phone;
  final Country country;
  final List<String> cities;
  final DateTime postedAt;

  // للأفراد
  final FinancingChannel? channel;
  final String? employer;

  // للشركات
  final String? companySizes;
  final String? licensedBy;

  final bool verified;

  bool get isCompany => segment == FinancierSegment.companies;

  @override
  List<Object?> get props => [
    id,
    userId,
    segment,
    name,
    title,
    avatarUrl,
    adText,
    financingTypes,
    phone,
    country,
    cities,
    postedAt,
    channel,
    employer,
    companySizes,
    licensedBy,
    verified,
  ];
}
