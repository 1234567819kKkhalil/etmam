import 'package:etmam/core/constants/app_assets.dart';

/// أقسام «الوكالات والتوزيع» (فيجما VD-C01 / VD-C02 / VD-C03).
/// الوكالات والمنتجات بيشتركوا بنفس الـ 12 قسم، والتوزيع إله 17 قسم.
/// الاسم من `tradeCategory` بالـ arb، والأيقونة نفس أيقونة فيجما.
enum TradeCategory {
  // ---------- الوكالات والمنتجات ----------
  restaurantsCafes('restaurants_cafes', 'cafe'),
  foodBeverages('food_beverages', AppIcons.apple),
  cosmeticsCare('cosmetics_care', 'perfumes'),
  cleaningPaper('cleaning_paper', AppIcons.sparkle),
  babyProducts('baby_products', AppIcons.heart),
  medicalPharma('medical_pharma', 'clinic'),
  buildingDecor('building_decor', 'contracting'),
  clothingFashion('clothing_fashion', 'clothes'),
  electronics('electronics', AppIcons.smartphone),
  plasticPackaging('plastic_packaging', AppIcons.factory),
  furniture('furniture', 'carpentry'),
  carsParts('cars_parts', AppIcons.car),

  // ---------- التوزيع ----------
  sweetsBiscuits('sweets_biscuits', 'sweets'),
  chipsSnacks('chips_snacks', 'grocery'),
  dairyChilled('dairy_chilled', 'refreshments'),
  beveragesWater('beverages_water', 'juice'),
  stapleFoods('staple_foods', 'produce'),
  frozenMeat('frozen_meat', 'restaurant'),
  bakeryReady('bakery_ready', 'bakery'),
  perfumesCosmetics('perfumes_cosmetics', 'perfumes'),
  diapersCare('diapers_care', AppIcons.heart),
  shopPackaging('shop_packaging', AppIcons.factory),
  coffeeTeaDates('coffee_tea_dates', 'cafe'),
  medicalSupplies('medical_supplies', 'clinic'),
  grocerySupplies('grocery_supplies', AppIcons.store),
  carPartsOils('car_parts_oils', AppIcons.car),
  phoneAccessories('phone_accessories', AppIcons.smartphone),
  lightBuildingTools('light_building_tools', 'contracting');

  TradeCategory(this.apiValue, this._icon);

  final String apiValue;

  /// مسار SVG كامل، أو اسم قسم من أقسام المشاريع (cat_xxx.svg).
  final String _icon;

  String get icon => _icon.endsWith('.svg') ? _icon : AppIcons.category(_icon);

  /// أقسام الوكالات (VD-C01) والمنتجات (VD-C03).
  static const List<TradeCategory> agencies = [
    restaurantsCafes,
    foodBeverages,
    cosmeticsCare,
    cleaningPaper,
    babyProducts,
    medicalPharma,
    buildingDecor,
    clothingFashion,
    electronics,
    plasticPackaging,
    furniture,
    carsParts,
  ];

  /// أقسام التوزيع (VD-C02) بنفس ترتيب فيجما.
  static const List<TradeCategory> distribution = [
    sweetsBiscuits,
    chipsSnacks,
    dairyChilled,
    beveragesWater,
    stapleFoods,
    frozenMeat,
    cleaningPaper,
    bakeryReady,
    perfumesCosmetics,
    diapersCare,
    shopPackaging,
    coffeeTeaDates,
    medicalSupplies,
    grocerySupplies,
    carPartsOils,
    phoneAccessories,
    lightBuildingTools,
  ];

  static TradeCategory fromApi(String? value) =>
      values.firstWhere((category) => category.apiValue == value, orElse: () => TradeCategory.foodBeverages);
}
