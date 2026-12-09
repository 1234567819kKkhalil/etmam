import 'package:etmam/core/constants/app_assets.dart';

/// «نوع الصناعة» (SI-C01): أنواع المصانع السعودية بأيقوناتها.
enum Industry {
  waterBeverages('water_beverages', 'juice'),
  food('food', AppIcons.apple),
  dates('dates', 'produce'),
  dairy('dairy', 'refreshments'),
  plasticPackaging('plastic_packaging', AppIcons.factory),
  paperCleaning('paper_cleaning', AppIcons.sparkle),
  chemicals('chemicals', AppIcons.info),
  buildingMaterials('building_materials', 'contracting'),
  perfumesCosmetics('perfumes_cosmetics', 'perfumes'),
  pharma('pharma', 'clinic'),
  metals('metals', AppIcons.building),
  furnitureWood('furniture_wood', 'carpentry'),
  electronics('electronics', AppIcons.smartphone),
  textiles('textiles', 'clothes'),
  agriculture('agriculture', 'produce'),
  carParts('car_parts', AppIcons.car);

  Industry(this.apiValue, this._icon);

  final String apiValue;

  /// مسار SVG كامل، أو اسم قسم من أقسام المشاريع (cat_xxx.svg).
  final String _icon;

  String get icon => _icon.endsWith('.svg') ? _icon : AppIcons.category(_icon);

  static Industry fromApi(String? value) =>
      values.firstWhere((industry) => industry.apiValue == value, orElse: () => Industry.food);
}
