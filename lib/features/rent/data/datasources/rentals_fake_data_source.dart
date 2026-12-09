import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/network/paginated.dart';
import 'package:etmam/features/projects/domain/entities/project_details.dart';
import 'package:etmam/features/projects/domain/entities/projects_query.dart';
import 'package:etmam/features/rent/data/datasources/rentals_remote_data_source.dart';
import 'package:etmam/features/rent/domain/entities/rental.dart';

/// إيجارات تجريبية بنفس فيجما (RL01 و RD01–RD06) لحد ما يجهز الـ API.
class RentalsFakeDataSource implements RentalsRemoteDataSource {
  RentalsFakeDataSource({this._latency = const Duration(milliseconds: 600)});

  final Duration _latency;

  final Set<String> _favorites = {};

  /// كروت RL01 بالترتيب: (التفاصيل، عنوان الكرت، سعر الكرت، مدته، «إيجار» بالزاوية).
  late final List<(RentalDetails, String, num, RentDuration, bool)> _cards = [
    (_apartment, 'شقة 3 غرف · الياسمين', 4500, RentDuration.monthly, true),
    (_room, 'غرفة قرب الجامعة', 1300, RentDuration.monthly, false),
    (_chalet, 'شاليه بمسبح · أبحر', 1200, RentDuration.daily, true),
    (_villa, 'فيلا دوبلكس · الملقا', 180000, RentDuration.yearly, false),
    (_shop, 'محل تجاري · الفيصلية', 85000, RentDuration.yearly, false),
    (_land, 'أرض تجارية · الحرمين', 250000, RentDuration.yearly, false),
    (_studio, 'شقة استوديو · العليا', 2800, RentDuration.monthly, true),
  ];

  @override
  Future<Paginated<RentListing>> getRentals(RentalsQuery query) async {
    await Future<void>.delayed(_latency);
    final matches = _search(query.filter, query.search);
    switch (query.sort) {
      case ProjectSort.priceLow:
        matches.sort((a, b) => _yearly(a).compareTo(_yearly(b)));
      case ProjectSort.priceHigh:
        matches.sort((a, b) => _yearly(b).compareTo(_yearly(a)));
      case ProjectSort.mostViewed:
        matches.sort((a, b) => b.$1.views.compareTo(a.$1.views));
      case ProjectSort.newest:
      case ProjectSort.endingSoon:
        break;
    }
    final start = (query.page - 1) * query.perPage;
    final items = matches.skip(start).take(query.perPage).map(_listing).toList();
    return Paginated(
      items: items,
      page: query.page,
      hasMore: start + items.length < matches.length,
      total: matches.length,
    );
  }

  @override
  Future<int> countRentals(RentalsFilter filter) async {
    await Future<void>.delayed(_latency ~/ 2);
    return _search(filter, '').length;
  }

  @override
  Future<RentalDetails> getRental(String id) async {
    await Future<void>.delayed(_latency);
    final rental = _cards
        .map((card) => card.$1)
        .firstWhere((rental) => rental.id == id, orElse: () => throw StateError('Rental $id not found'));
    return _favorites.contains(id) ? _withFavorite(rental) : rental;
  }

  @override
  Future<void> setFavorite(String id, {required bool favorite}) async {
    await Future<void>.delayed(_latency ~/ 2);
    if (favorite) {
      _favorites.add(id);
    } else {
      _favorites.remove(id);
    }
  }

  @override
  Future<void> reportRental(String id, {required String reason}) => Future<void>.delayed(_latency);

  List<(RentalDetails, String, num, RentDuration, bool)> _search(RentalsFilter filter, String term) {
    final text = term.trim().replaceFirst('#', '');
    final cap = filter.maxPrice;
    return _cards.where((card) {
      final (rental, title, price, _, _) = card;
      if (filter.country != null && rental.country != filter.country) return false;
      if (filter.categories.isNotEmpty && !filter.categories.contains(rental.category)) return false;
      if (filter.durations.isNotEmpty && !rental.options.any((o) => filter.durations.contains(o.duration))) {
        return false;
      }
      if (filter.city != null && rental.city != filter.city) return false;
      if (filter.verifiedOnly && !rental.seller.verified) return false;
      if (cap != null && price >= cap.amount) return false;
      if (text.isEmpty) return true;
      return title.contains(text) || rental.title.contains(text) || rental.number.toString().contains(text);
    }).toList();
  }

  /// الترتيب بالسعر على أساس سنوي (عشان اليومي والشهري والسنوي يتقارنوا).
  static num _yearly((RentalDetails, String, num, RentDuration, bool) card) => switch (card.$4) {
    RentDuration.daily => card.$3 * 365,
    RentDuration.monthly => card.$3 * 12,
    RentDuration.yearly => card.$3,
  };

  static RentListing _listing((RentalDetails, String, num, RentDuration, bool) card) {
    final (rental, title, price, duration, isNew) = card;
    return RentListing(
      id: rental.id,
      number: rental.number,
      title: title,
      country: rental.country,
      category: rental.category,
      duration: duration,
      city: rental.city,
      imageUrl: rental.imageUrl,
      price: price,
      isNew: isNew,
      views: rental.views,
    );
  }

  static RentalDetails _withFavorite(RentalDetails r) => RentalDetails(
    id: r.id,
    number: r.number,
    title: r.title,
    subtitle: r.subtitle,
    country: r.country,
    category: r.category,
    duration: r.duration,
    city: r.city,
    address: r.address,
    postedAt: r.postedAt,
    images: r.images,
    price: r.price,
    views: r.views,
    seller: r.seller,
    tag: r.tag,
    options: r.options,
    specsTitle: r.specsTitle,
    specs: r.specs,
    amenities: r.amenities,
    description: r.description,
    terms: r.terms,
    latitude: r.latitude,
    longitude: r.longitude,
    favorite: true,
  );

  static List<ProjectStat> _stats(List<(String, String)> rows) => [for (final (l, v) in rows) ProjectStat(l, v)];

  static ProjectSeller _seller(String id, String name, {int? since, String? tagline, String? avatar}) => ProjectSeller(
    userId: id,
    name: name,
    phone: '+9665500${id.replaceAll(RegExp(r'\D'), '').padLeft(5, '0')}',
    avatarUrl: avatar,
    verified: true,
    memberSince: since,
    tagline: tagline,
  );

  // ---------------------------------------------------------------------------
  // RD01–RD06 بنصوص فيجما.
  // ---------------------------------------------------------------------------

  static final RentalDetails _apartment = RentalDetails(
    id: 'r-7101',
    number: 7101,
    title: 'شقة 3 غرف مفروشة للإيجار',
    subtitle: 'شقة عائلية بتشطيب حديث في حي هادي',
    country: Country.saudi,
    category: RentCategory.apartment,
    duration: RentDuration.monthly,
    city: 'الرياض',
    address: 'السعودية · الرياض · حي الياسمين',
    postedAt: DateTime(2026, 11, 25, 10, 15),
    images: const [
      DemoImages.villa,
      DemoImages.apartment,
      DemoImages.bedroom,
      DemoImages.chalet,
      DemoImages.store,
      DemoImages.office,
      DemoImages.land,
      DemoImages.coffee,
    ],
    price: 4500,
    views: 2310,
    seller: _seller('u-701', 'أبو محمد', since: 2022, avatar: DemoImages.avatarKhaled),
    tag: 'متاحة فوراً',
    options: const [RentOption(RentDuration.yearly, 54000), RentOption(RentDuration.monthly, 4500)],
    specsTitle: 'تفاصيل الشقة',
    specs: _stats(const [
      ('الغرف', '3 نوم + صالة'),
      ('المساحة', '160 م²'),
      ('الدور', 'الثاني · مصعد'),
      ('دورات المياه', '3'),
      ('الأثاث', 'مفروشة بالكامل'),
      ('نوع الشقة', 'عائلية'),
      ('المواقف', 'موقف خاص'),
      ('التكييف', 'سبليت بكل الغرف'),
    ]),
    amenities: const ['مصعد', 'حارس', 'مدخل خاص', 'قريبة من المدارس', 'إنترنت', 'غسالة', 'مطبخ راكب', 'موقف خاص'],
    description:
        'شقة عائلية واسعة مفروشة بالكامل بتشطيب حديث في حي الياسمين، فيها 3 غرف نوم وصالة ومطبخ راكب مع الأجهزة، بدور ثاني مع مصعد وموقف خاص.\n\n'
        'الحي هادي وقريب من المدارس والخدمات، والعقد موثّق عبر منصة إيجار مع تأمين مسترد. الشقة متاحة فوراً للعوائل.',
    terms: _stats(const [
      ('مبلغ التأمين', '2,000 ر.س مسترد'),
      ('عقد الإيجار', 'موثّق عبر إيجار'),
      ('الدفعات', 'شهري أو دفعتين'),
      ('أقل مدة', '6 شهور'),
    ]),
    latitude: 24.8243,
    longitude: 46.6427,
  );

  static final RentalDetails _villa = RentalDetails(
    id: 'r-7108',
    number: 7108,
    title: 'فيلا دوبلكس مع مسبح للإيجار',
    subtitle: 'فيلا عصرية على شارعين مع حديقة وملحق',
    country: Country.saudi,
    category: RentCategory.villa,
    duration: RentDuration.yearly,
    city: 'الرياض',
    address: 'السعودية · الرياض · حي الملقا',
    postedAt: DateTime(2026, 11, 25, 9, 40),
    images: const [
      DemoImages.apartment,
      DemoImages.villa,
      DemoImages.chalet,
      DemoImages.bedroom,
      DemoImages.land,
      DemoImages.store,
      DemoImages.office,
      DemoImages.kitchen,
    ],
    price: 180000,
    views: 1640,
    seller: _seller('u-702', 'عقارات الملقا', tagline: 'مكتب عقاري موثّق'),
    tag: 'قابل للتفاوض',
    options: const [RentOption(RentDuration.yearly, 180000)],
    specsTitle: 'تفاصيل الفيلا',
    specs: _stats(const [
      ('مسطح البناء', '520 م²'),
      ('مساحة الأرض', '450 م²'),
      ('دورات المياه', '6'),
      ('غرف النوم', '5'),
      ('المسبح', 'خارجي مع إضاءة'),
      ('نوع الفيلا', 'دوبلكس + ملحق'),
      ('المواقف', '3 سيارات'),
      ('المجالس', 'رجال + نساء'),
    ]),
    amenities: const ['مسبح', 'ملحق خارجي', 'مصعد داخلي', 'غرفة خادمة', 'غرفة سائق', 'حديقة', 'كاميرات', 'طاقة شمسية'],
    description:
        'فيلا دوبلكس بتصميم عصري على شارعين في حي الملقا، فيها 5 غرف نوم ومجلس رجال ومجلس نساء ومصعد داخلي، مع مسبح خارجي وحديقة وملحق وغرفة سائق.\n\n'
        'الفيلا غير مفروشة ومناسبة للعوائل الكبيرة، والعقد سنوي موثّق عبر منصة إيجار بدفعتين بالسنة.',
    terms: _stats(const [
      ('مبلغ التأمين', '10,000 ر.س مسترد'),
      ('عقد الإيجار', 'موثّق عبر إيجار'),
      ('الدفعات', 'دفعتين بالسنة'),
      ('أقل مدة', 'سنة'),
    ]),
    latitude: 24.8030,
    longitude: 46.6100,
  );

  static final RentalDetails _land = RentalDetails(
    id: 'r-7115',
    number: 7115,
    title: 'أرض تجارية على طريق رئيسي للإيجار',
    subtitle: 'موقع استراتيجي بحركة عالية وعقد طويل',
    country: Country.saudi,
    category: RentCategory.land,
    duration: RentDuration.yearly,
    city: 'جدة',
    address: 'السعودية · جدة · طريق الحرمين',
    postedAt: DateTime(2026, 11, 24, 16, 20),
    images: const [
      DemoImages.land,
      DemoImages.factory,
      DemoImages.store,
      DemoImages.office,
      DemoImages.apartment,
      DemoImages.villa,
      DemoImages.chalet,
      DemoImages.bedroom,
    ],
    price: 250000,
    views: 780,
    seller: _seller('u-703', 'خالد الغامدي', since: 2021, avatar: DemoImages.avatarFahad),
    tag: 'عقد طويل',
    options: const [RentOption(RentDuration.yearly, 250000)],
    specsTitle: 'تفاصيل الأرض',
    specs: _stats(const [
      ('الواجهة', '50 م'),
      ('المساحة', '2,500 م²'),
      ('الاستخدام', 'تجاري'),
      ('عرض الشارع', '60 م'),
      ('الخدمات', 'كهرباء + مياه + صرف'),
      ('الشكل', 'مستطيلة'),
      ('مدة العقد', 'حتى 15 سنة'),
      ('السور', 'مسوّرة بالكامل'),
    ]),
    amenities: const [
      'على طريق رئيسي',
      'زاوية',
      'مسوّرة',
      'عداد كهرباء',
      'قريبة من المطار',
      'تصلح لمعارض',
      'تصلح لمستودعات',
      'فترة سماح 6 شهور',
    ],
    description:
        'أرض تجارية بموقع استراتيجي على طريق الحرمين في جدة، بمساحة 2,500 م² وواجهة 50 م على شارع عرضه 60 م، مسوّرة بالكامل وفيها كهرباء ومياه وصرف.\n\n'
        'تصلح للمعارض والمستودعات والمطاعم، والعقد طويل حتى 15 سنة مع فترة سماح 6 شهور للتجهيز.',
    terms: _stats(const [
      ('رخصة الاستخدام', 'تجاري'),
      ('صك الأرض', 'مرفق'),
      ('الزيادة السنوية', '5% كل 3 سنوات'),
      ('أقل مدة', '5 سنوات'),
    ]),
    latitude: 21.5170,
    longitude: 39.2190,
  );

  static final RentalDetails _chalet = RentalDetails(
    id: 'r-7122',
    number: 7122,
    title: 'شاليه بمسبح مدفأ وإطلالة بحرية',
    subtitle: 'مناسب للعوائل والمناسبات الصغيرة',
    country: Country.saudi,
    category: RentCategory.chalet,
    duration: RentDuration.daily,
    city: 'جدة',
    address: 'السعودية · جدة · أبحر الشمالية',
    postedAt: DateTime(2026, 11, 25, 11, 5),
    images: const [
      DemoImages.chalet,
      DemoImages.villa,
      DemoImages.bedroom,
      DemoImages.apartment,
      DemoImages.kitchen,
      DemoImages.coffee,
      DemoImages.land,
      DemoImages.store,
    ],
    price: 1200,
    views: 3420,
    seller: _seller('u-704', 'شاليهات الموج', tagline: 'حساب تجاري موثّق'),
    tag: 'الويكند 1,600',
    options: const [RentOption(RentDuration.daily, 1200)],
    specsTitle: 'تفاصيل الشاليه',
    specs: _stats(const [
      ('غرف النوم', '3'),
      ('السعة', '15 شخص'),
      ('التقييم', '4.8 (126 تقييم)'),
      ('المسبح', 'مدفأ'),
      ('وقت الخروج', '12:00 ظهراً'),
      ('وقت الدخول', '4:00 عصراً'),
      ('المطبخ', 'مجهّز بالكامل'),
      ('الأقسام', 'رجال + نساء'),
    ]),
    amenities: const [
      'مسبح مدفأ',
      'شواية',
      'سماعات',
      'إنترنت',
      'موقف سيارات',
      'إطلالة بحرية',
      'ملعب صابوني',
      'ألعاب أطفال',
    ],
    description:
        'شاليه هادي على البحر في أبحر الشمالية بمسبح مدفأ وجلسات داخلية وخارجية، فيه 3 غرف نوم وقسم رجال وقسم نساء ومطبخ مجهّز بالكامل.\n\n'
        'مناسب للعوائل والمناسبات الصغيرة، مع ملعب صابوني وألعاب أطفال وشواية. الإلغاء مجاني قبل 48 ساعة.',
    terms: _stats(const [
      ('دفعة الحجز', '30% مقدماً'),
      ('التأمين', '500 ر.س مسترد'),
      ('الإلغاء', 'مجاني قبل 48 ساعة'),
      ('المناسبات', 'بإذن مسبق'),
    ]),
    latitude: 21.7350,
    longitude: 39.0880,
  );

  static final RentalDetails _room = RentalDetails(
    id: 'r-7129',
    number: 7129,
    title: 'غرفة مفروشة لشخص واحد قرب الجامعة',
    subtitle: 'سكن نظيف وهادي شامل الفواتير',
    country: Country.saudi,
    category: RentCategory.room,
    duration: RentDuration.daily,
    city: 'الرياض',
    address: 'السعودية · الرياض · حي الجامعة',
    postedAt: DateTime(2026, 11, 25, 8, 30),
    images: const [
      DemoImages.bedroom,
      DemoImages.apartment,
      DemoImages.office,
      DemoImages.villa,
      DemoImages.coffee,
      DemoImages.store,
      DemoImages.chalet,
      DemoImages.land,
    ],
    price: 120,
    views: 960,
    seller: _seller('u-705', 'سكن الريادة', tagline: 'مكتب موثّق'),
    tag: 'شامل الفواتير',
    options: const [
      RentOption(RentDuration.yearly, 14000),
      RentOption(RentDuration.monthly, 1300),
      RentOption(RentDuration.daily, 120),
    ],
    specsTitle: 'تفاصيل الغرفة',
    specs: _stats(const [
      ('السكن', 'شخص واحد'),
      ('المساحة', '18 م²'),
      ('الدور', 'الأول'),
      ('دورة المياه', 'خاصة'),
      ('الأثاث', 'سرير · مكتب · دولاب'),
      ('نوع السكن', 'سكن عزاب'),
      ('البعد عن الجامعة', '5 دقائق'),
      ('الفواتير', 'كهرباء + ماء + إنترنت'),
    ]),
    amenities: const [
      'إنترنت سريع',
      'مكيف',
      'غسالة مشتركة',
      'أمن 24 ساعة',
      'موقف',
      'تنظيف أسبوعي',
      'دخول ببطاقة ذكية',
      'مطبخ مشترك',
    ],
    description:
        'غرفة نظيفة ومفروشة بحمام خاص في سكن هادي بحي الجامعة، على بعد 5 دقائق من الجامعة، فيها سرير ومكتب ودولاب ومكيف.\n\n'
        'السعر شامل الكهرباء والماء والإنترنت، مع تنظيف أسبوعي وأمن 24 ساعة ودخول ببطاقة ذكية.',
    terms: _stats(const [
      ('مبلغ التأمين', '500 ر.س مسترد'),
      ('عقد الإيجار', 'شهري'),
      ('أقل مدة', 'شهر'),
      ('الهوية', 'سارية ومطلوبة'),
    ]),
    latitude: 24.7160,
    longitude: 46.6190,
  );

  static final RentalDetails _shop = RentalDetails(
    id: 'r-7136',
    number: 7136,
    title: 'محل تجاري على شارع رئيسي للإيجار',
    subtitle: 'واجهة زجاج بموقع حيوي لأغلب الأنشطة',
    country: Country.saudi,
    category: RentCategory.shop,
    duration: RentDuration.monthly,
    city: 'الدمام',
    address: 'السعودية · الدمام · حي الفيصلية',
    postedAt: DateTime(2026, 11, 24, 18, 10),
    images: const [
      DemoImages.store,
      DemoImages.office,
      DemoImages.perfumeShop,
      DemoImages.jewelry,
      DemoImages.coffee,
      DemoImages.apartment,
      DemoImages.land,
      DemoImages.villa,
    ],
    price: 8000,
    views: 1150,
    seller: _seller('u-706', 'بندر الشمري', since: 2023, avatar: DemoImages.avatarAbdullah),
    tag: 'متاح فوراً',
    options: const [RentOption(RentDuration.yearly, 85000), RentOption(RentDuration.monthly, 8000)],
    specsTitle: 'تفاصيل المحل',
    specs: _stats(const [
      ('الواجهة', '8 م'),
      ('المساحة', '95 م²'),
      ('الميزانين', '35 م²'),
      ('الدور', 'أرضي'),
      ('التشطيب', 'عظم مع واجهة زجاج'),
      ('النشاط المسموح', 'تجزئة · مطاعم · خدمات'),
      ('المواقف', 'أمام المحل'),
      ('الكهرباء', 'عداد مستقل'),
    ]),
    amenities: const [
      'واجهة زجاج',
      'ميزانين',
      'عداد مستقل',
      'موقع حيوي',
      'مواقف',
      'دورة مياه',
      'فترة سماح شهرين',
      'شارع 40 م',
    ],
    description:
        'محل تجاري بموقع حيوي على شارع رئيسي في حي الفيصلية بالدمام، بمساحة 95 م² وميزانين 35 م² وواجهة زجاج 8 م، مع عداد كهرباء مستقل ومواقف أمام المحل.\n\n'
        'يصلح لأغلب الأنشطة (تجزئة · مطاعم · خدمات)، والعقد سنوي موثّق عبر منصة إيجار مع شهرين سماح للتجهيز.',
    terms: _stats(const [
      ('رخصة البناء', 'تجاري'),
      ('عقد الإيجار', 'موثّق عبر إيجار'),
      ('الدفعات', 'دفعتين بالسنة'),
      ('أقل مدة', 'سنة'),
    ]),
    latitude: 26.4207,
    longitude: 50.0888,
  );

  /// كرت «شقة استوديو · العليا» بـ RL01 (نفس تفاصيل الشقة بسعر واستوديو).
  static final RentalDetails _studio = RentalDetails(
    id: 'r-7140',
    number: 7140,
    title: 'شقة استوديو مفروشة للإيجار',
    subtitle: 'استوديو أنيق قريب من طريق الملك فهد',
    country: Country.saudi,
    category: RentCategory.apartment,
    duration: RentDuration.monthly,
    city: 'الرياض',
    address: 'السعودية · الرياض · حي العليا',
    postedAt: DateTime(2026, 11, 25, 12),
    images: _apartment.images,
    price: 2800,
    views: 188,
    seller: _apartment.seller,
    tag: 'متاحة فوراً',
    options: const [RentOption(RentDuration.yearly, 32000), RentOption(RentDuration.monthly, 2800)],
    specsTitle: 'تفاصيل الشقة',
    specs: _stats(const [
      ('الغرف', 'استوديو'),
      ('المساحة', '55 م²'),
      ('الدور', 'الخامس · مصعد'),
      ('دورات المياه', '1'),
      ('الأثاث', 'مفروشة بالكامل'),
      ('نوع الشقة', 'عزاب أو زوجين'),
    ]),
    amenities: _apartment.amenities,
    description:
        'شقة استوديو مفروشة بالكامل في حي العليا، قريبة من طريق الملك فهد والمولات، مع مطبخ راكب وإنترنت ومصعد.',
    terms: _apartment.terms,
    latitude: 24.6905,
    longitude: 46.6850,
  );
}
