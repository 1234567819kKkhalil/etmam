/// أقسام «مشاريع البيع والتقبيل» (فيجما SP02 و D01–D31) زايد الإلكترونيات والحيوانات و«السيارات» وتحتها «اللوحات المميزة».
/// كل قسم إله تفاصيل بتختلف (أرقام المطعم، بيانات الرخصة، الاستضافة...) وهاي بتيجي جاهزة من السيرفر.
/// الأقسام الفرعية إلها [parent]: فلتر الأب بيجيب كمان إعلانات الأقسام الفرعية تبعه.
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

  /// الأجهزة الإلكترونية (جوالات، لابتوبات، أجهزة منزلية).
  electronics('electronics'),

  /// الحيوانات (خيل، إبل، طيور، حيوانات أليفة).
  animals('animals'),

  /// السيارات: قسم رئيسي بالبيع والتقبيل، وجواته خيار «اللوحات المميزة».
  cars('cars'),

  /// قسم فرعي داخل «السيارات».
  distinctivePlates('distinctive_plates'),
  other('other');

  ProjectCategory(this.apiValue);

  final String apiValue;

  /// القسم الرئيسي إذا هاد قسم فرعي («اللوحات المميزة» ← «السيارات»).
  ProjectCategory? get parent => switch (this) {
    distinctivePlates => cars,
    _ => null,
  };

  bool get isSubcategory => parent != null;

  /// الأقسام الفرعية تحت هاد القسم.
  List<ProjectCategory> get subcategories => values.where((category) => category.parent == this).toList();

  /// هل إعلان من هاد القسم بيطلع بفلتر فيه [selected]؟ (الأب بيشمل الفرعي).
  bool matchesAny(Set<ProjectCategory> selected) =>
      selected.isEmpty || selected.contains(this) || (parent != null && selected.contains(parent));

  /// أقسام السلع (مش مشاريع): الإلكترونيات والحيوانات والسيارات. ما إلها سوم مشاريع.
  bool get isGoods => this == electronics || this == animals || this == cars;

  /// الأقسام الرئيسية لفلتر البيع والتقبيل (34: زايد الإلكترونيات والحيوانات والسيارات). الفرعية بتطلع تحت أبوها.
  static List<ProjectCategory> get saleFilter =>
      values.where((category) => category != carWash && !category.isSubcategory).toList();

  /// أقسام فلتر السوم (زايد «غسيل سيارات»، وبدون السلع).
  static List<ProjectCategory> get auctionFilter =>
      values.where((category) => !category.isGoods && !category.isSubcategory).toList();

  static ProjectCategory fromApi(String? value) =>
      values.firstWhere((category) => category.apiValue == value, orElse: () => ProjectCategory.other);
}
