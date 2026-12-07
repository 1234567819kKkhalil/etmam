/// أقسام «مشاريع البيع والتقبيل» الـ 31 (فيجما SP02 و D01–D31).
/// كل قسم إله تفاصيل بتختلف (أرقام المطعم، بيانات الرخصة، الاستضافة...) وهاي بتيجي جاهزة من السيرفر.
enum ProjectCategory {
  restaurant('restaurant'),
  cafe('cafe'),
  womenSalon('women_salon'),
  menSalon('men_salon'),
  company('company'),
  factory('factory'),
  shop('shop'),
  jewelry('jewelry'),
  chalet('chalet'),
  project('project'),
  bakery('bakery'),
  kitchen('kitchen'),
  centralKitchen('central_kitchen'),
  platform('platform'),
  gym('gym'),
  flowers('flowers'),
  perfumes('perfumes'),
  office('office'),
  clinic('clinic'),
  license('license'),
  juice('juice'),
  vacantShop('vacant_shop'),
  clothes('clothes'),
  grocery('grocery'),
  sweets('sweets'),
  carWash('car_wash'),
  contracting('contracting'),
  carpentry('carpentry'),
  healthInstitute('health_institute'),
  produce('produce'),
  refreshments('refreshments'),
  other('other'),

  /// إعلانات السيارات (بالسوم بس، ما إلها شيب بالفلتر).
  cars('cars');

  ProjectCategory(this.apiValue);

  final String apiValue;

  /// أقسام فلتر البيع والتقبيل (31).
  static List<ProjectCategory> get saleFilter =>
      values.where((category) => category != carWash && category != cars).toList();

  /// أقسام فلتر السوم (32: زايد «غسيل سيارات»).
  static List<ProjectCategory> get auctionFilter => values.where((category) => category != cars).toList();

  static ProjectCategory fromApi(String? value) =>
      values.firstWhere((category) => category.apiValue == value, orElse: () => ProjectCategory.other);
}
