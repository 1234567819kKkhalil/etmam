import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/network/paginated.dart';
import 'package:etmam/features/financing/data/datasources/financing_remote_data_source.dart';
import 'package:etmam/features/financing/domain/entities/financier.dart';
import 'package:etmam/features/financing/domain/entities/financiers_query.dart';

/// ممولين تجريبيين بنفس محتوى فيجما (F01–F04) لحد ما يجهز الـ API.
/// لتشغيل الـ API الحقيقي: flutter run --dart-define=FAKE_DATA=false
class FinancingFakeDataSource implements FinancingRemoteDataSource {
  static const Duration _latency = Duration(milliseconds: 600);

  @override
  Future<Paginated<Financier>> getFinanciers(FinanciersQuery query) async {
    await Future<void>.delayed(_latency);
    final term = query.search.trim();
    final matches = _all.where((financier) {
      if (financier.segment != query.segment || financier.country != query.country) return false;
      if (query.city != null && !financier.cities.contains(query.city)) return false;
      if (term.isEmpty) return true;
      return financier.name.contains(term) ||
          financier.title.contains(term) ||
          financier.financingTypes.any((type) => type.contains(term));
    }).toList();
    final start = (query.page - 1) * query.perPage;
    final items = matches.skip(start).take(query.perPage).toList();
    return Paginated(
      items: items,
      page: query.page,
      hasMore: start + items.length < matches.length,
      total: matches.length,
    );
  }

  @override
  Future<Financier> getFinancier(String id) async {
    await Future<void>.delayed(_latency);
    return _all.firstWhere(
      (financier) => financier.id == id,
      orElse: () => throw StateError('Financier $id not found'),
    );
  }

  static final List<Financier> _all = [
    // ---------- الأفراد (F01 / F03) ----------
    Financier(
      id: 'f1',
      userId: 'u-f1',
      segment: FinancierSegment.individuals,
      name: 'عبد العزيز الشهري',
      title: 'مندوب بنك · بنك الراجحي',
      avatarUrl: DemoImages.financierAbdulaziz,
      channel: FinancingChannel.bank,
      employer: 'بنك الراجحي',
      adText:
          'أنا عبد العزيز، مندوب تمويل في بنك الراجحي. بعمل تمويل أفراد: تمويل رواتب، تمويل سيارات، تمويل عقار، '
          'وتمويل شخصي. بساعدك تختار التمويل الأنسب لراتبك وبنجهّز الطلب مع البنك خلال 48 ساعة. راسلني واتساب.',
      financingTypes: const ['تمويل رواتب', 'تمويل سيارات', 'تمويل عقار', 'تمويل شخصي'],
      phone: '+966551234567',
      country: Country.saudi,
      cities: const ['الرياض'],
      postedAt: DateTime(2026, 11, 4),
      verified: true,
    ),
    Financier(
      id: 'f2',
      userId: 'u-f2',
      segment: FinancierSegment.individuals,
      name: 'سارة القحطاني',
      title: 'مندوبة · البنك الأهلي',
      avatarUrl: DemoImages.financierSara,
      channel: FinancingChannel.bank,
      employer: 'البنك الأهلي',
      adText: 'بقدّم تمويل شخصي وتمويل رواتب لموظفي القطاع الحكومي والخاص عن طريق البنك الأهلي.',
      financingTypes: const ['تمويل شخصي', 'تمويل رواتب'],
      phone: '+966503456789',
      country: Country.saudi,
      cities: const ['جدة'],
      postedAt: DateTime(2026, 11, 8),
      verified: true,
    ),
    Financier(
      id: 'f3',
      userId: 'u-f3',
      segment: FinancierSegment.individuals,
      name: 'فهد العتيبي',
      title: 'مستشار تمويل · شركة تيسير',
      avatarUrl: DemoImages.financierFahad,
      channel: FinancingChannel.company,
      employer: 'شركة تيسير',
      adText: 'بعمل تمويل أفراد وشركات عن طريق شركة تيسير، خصوصاً تمويل السيارات بأقساط مريحة.',
      financingTypes: const ['تمويل سيارات', 'تمويل شخصي'],
      phone: '+966544442211',
      country: Country.saudi,
      cities: const ['الرياض', 'الدمام'],
      postedAt: DateTime(2026, 11, 12),
      verified: true,
    ),
    Financier(
      id: 'f4',
      userId: 'u-f4',
      segment: FinancierSegment.individuals,
      name: 'محمد الدوسري',
      title: 'مندوب بنك · مصرف الإنماء',
      avatarUrl: DemoImages.financierMohammed,
      channel: FinancingChannel.bank,
      employer: 'مصرف الإنماء',
      adText: 'تمويل عقاري وتمويل رواتب عن طريق مصرف الإنماء، وبساعدك تجهّز أوراقك.',
      financingTypes: const ['تمويل عقار', 'تمويل رواتب'],
      phone: '+966567788990',
      country: Country.saudi,
      cities: const ['الدمام'],
      postedAt: DateTime(2026, 11, 15),
      verified: true,
    ),
    Financier(
      id: 'f5',
      userId: 'u-f5',
      segment: FinancierSegment.individuals,
      name: 'نورة السبيعي',
      title: 'مندوبة · بنك البلاد',
      channel: FinancingChannel.bank,
      employer: 'بنك البلاد',
      adText: 'تمويل شخصي وتمويل رواتب بدون تحويل راتب، وموافقة مبدئية بنفس اليوم.',
      financingTypes: const ['تمويل شخصي', 'تمويل رواتب'],
      phone: '+966558811223',
      country: Country.saudi,
      cities: const ['الرياض'],
      postedAt: DateTime(2026, 11, 18),
    ),
    Financier(
      id: 'f6',
      userId: 'u-f6',
      segment: FinancierSegment.individuals,
      name: 'خالد المطيري',
      title: 'مندوب تمويل · بيت التمويل الكويتي',
      channel: FinancingChannel.bank,
      employer: 'بيت التمويل الكويتي',
      adText: 'تمويل سيارات وتمويل استهلاكي للمواطنين والمقيمين بالكويت، وبتابع معك لحد التسليم.',
      financingTypes: const ['تمويل سيارات', 'تمويل شخصي'],
      phone: '+96550001234',
      country: Country.kuwait,
      cities: const ['مدينة الكويت'],
      postedAt: DateTime(2026, 11, 20),
      verified: true,
    ),

    // ---------- الشركات (F02 / F04) ----------
    Financier(
      id: 'c1',
      userId: 'u-c1',
      segment: FinancierSegment.companies,
      name: 'شركة تمويل الخليج',
      title: 'شركة تمويل مرخّصة',
      companySizes: 'صغيرة وكبيرة',
      licensedBy: 'البنك المركزي',
      adText:
          'شركة تمويل الخليج مرخّصة من البنك المركزي. بنعمل تمويل شركات صغيرة وكبيرة: رأس مال عامل، تمويل معدات، '
          'توسّع وفروع، وعقار تجاري. بنموّل من 100 ألف لحد 10 مليون وبقرار خلال أسبوع.',
      financingTypes: const ['رأس مال عامل', 'تمويل معدات', 'تمويل توسّع', 'عقار تجاري'],
      phone: '+966509876543',
      country: Country.saudi,
      cities: const ['الرياض', 'جدة'],
      postedAt: DateTime(2026, 11, 2),
      verified: true,
    ),
    Financier(
      id: 'c2',
      userId: 'u-c2',
      segment: FinancierSegment.companies,
      name: 'منصة سيولة',
      title: 'تمويل جماعي للمنشآت',
      companySizes: 'صغيرة ومتوسطة',
      licensedBy: 'البنك المركزي',
      adText: 'منصة تمويل للمنشآت الصغيرة، بنموّل الفواتير والطلبيات بقرار سريع.',
      financingTypes: const ['منشآت صغيرة', 'تمويل فواتير'],
      phone: '+966512223344',
      country: Country.saudi,
      cities: const ['الرياض'],
      postedAt: DateTime(2026, 11, 6),
      verified: true,
    ),
    Financier(
      id: 'c3',
      userId: 'u-c3',
      segment: FinancierSegment.companies,
      name: 'شركة أصول للتأجير',
      title: 'تأجير تمويلي',
      companySizes: 'متوسطة وكبيرة',
      licensedBy: 'البنك المركزي',
      adText: 'بنعمل تأجير تمويلي للشركات: معدات، آلات، وأسطول سيارات.',
      financingTypes: const ['تمويل معدات', 'أسطول سيارات'],
      phone: '+966533344556',
      country: Country.saudi,
      cities: const ['الدمام'],
      postedAt: DateTime(2026, 11, 10),
    ),
    Financier(
      id: 'c4',
      userId: 'u-c4',
      segment: FinancierSegment.companies,
      name: 'بنك الرياض · قطاع الشركات',
      title: 'بنك',
      companySizes: 'كبيرة',
      licensedBy: 'البنك المركزي',
      adText: 'قطاع الشركات في بنك الرياض: تمويل مشاريع كبيرة وعقار تجاري.',
      financingTypes: const ['تمويل مشاريع', 'عقار تجاري'],
      phone: '+966920002470',
      country: Country.saudi,
      cities: const ['الرياض', 'جدة', 'الدمام'],
      postedAt: DateTime(2026, 11, 14),
      verified: true,
    ),
    Financier(
      id: 'c5',
      userId: 'u-c5',
      segment: FinancierSegment.companies,
      name: 'شركة الإمتياز للتمويل',
      title: 'شركة تمويل مرخّصة',
      companySizes: 'صغيرة ومتوسطة',
      licensedBy: 'بنك الكويت المركزي',
      adText: 'تمويل رأس مال عامل وتمويل معدات للشركات الكويتية الصغيرة والمتوسطة.',
      financingTypes: const ['رأس مال عامل', 'تمويل معدات'],
      phone: '+96522001122',
      country: Country.kuwait,
      cities: const ['مدينة الكويت', 'حولي'],
      postedAt: DateTime(2026, 11, 19),
      verified: true,
    ),
  ];
}
