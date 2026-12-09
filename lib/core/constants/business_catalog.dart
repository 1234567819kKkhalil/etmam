import 'package:equatable/equatable.dart';
import 'package:etmam/core/constants/app_assets.dart';

/// عنصر بقائمة ثابتة (قطاع، صناعة، صفة...). [id] هو اللي بينبعت للسيرفر.
class CatalogItem extends Equatable {
  const CatalogItem(this.id, this.label, [this.icon]);

  final String id;
  final String label;
  final String? icon;

  @override
  List<Object?> get props => [id];
}

/// القوائم الثابتة لحسابات الوكالات والموزعين والمنتجات والمصانع، بنفس ترتيب فيجما.
/// مؤقتاً ثابتة، ولاحقاً بتيجي من الـ API.
abstract final class BusinessCatalog {
  /// قطاعات الوكالات والموزعين والمنتجات (نافذة «اختر القطاع»).
  static const List<CatalogItem> sectors = [
    CatalogItem('food_beverages', 'الأغذية والمشروبات', AppIcons.apple),
    CatalogItem('restaurants_cafes', 'المطاعم والكافيهات', AppIcons.restaurant),
    CatalogItem('cleaning_paper', 'المنظفات والورقيات', AppIcons.sparkle),
    CatalogItem('cosmetics_care', 'مستحضرات التجميل والعناية', AppIcons.cosmetics),
    CatalogItem('medical_pharma', 'المنتجات الطبية والصيدلانية', AppIcons.medical),
    CatalogItem('kids', 'منتجات الأطفال', AppIcons.heart),
    CatalogItem('fashion', 'الملابس والأزياء', AppIcons.shirt),
    CatalogItem('construction_decor', 'مواد البناء والديكور', AppIcons.construction),
    CatalogItem('plastic_packaging', 'البلاستيك والتغليف', AppIcons.factory),
    CatalogItem('electronics', 'الأجهزة والإلكترونيات', AppIcons.smartphone),
    CatalogItem('cars_parts', 'السيارات وقطع الغيار', AppIcons.car),
    CatalogItem('furniture', 'الأثاث والمفروشات', AppIcons.furniture),
  ];

  /// خيار «كل الصناعات» بأول نافذة الصناعة.
  static const CatalogItem allIndustries = CatalogItem('all', 'كل الصناعات', AppIcons.list);

  /// أنواع الصناعة للمصانع السعودية.
  static const List<CatalogItem> industries = [
    CatalogItem('food', 'الصناعات الغذائية', AppIcons.apple),
    CatalogItem('water_beverages', 'المياه والمشروبات', AppIcons.cup),
    CatalogItem('dairy', 'الألبان ومنتجاتها', AppIcons.dairy),
    CatalogItem('dates', 'التمور ومنتجاتها', AppIcons.dateFruit),
    CatalogItem('paper_cleaning', 'الورقيات والمنظفات', AppIcons.sparkle),
    CatalogItem('plastic_packaging', 'البلاستيك والتغليف', AppIcons.factory),
    CatalogItem('building_materials', 'مواد البناء', AppIcons.construction),
    CatalogItem('chemicals', 'الصناعات الكيماوية', AppIcons.info),
    CatalogItem('pharma_medical', 'الأدوية والمستلزمات الطبية', AppIcons.medical),
    CatalogItem('perfume_cosmetics', 'العطور ومستحضرات التجميل', AppIcons.cosmetics),
    CatalogItem('furniture_wood', 'الأثاث والأخشاب', AppIcons.furniture),
    CatalogItem('metal_steel', 'المعادن والحديد', AppIcons.building),
    CatalogItem('textile', 'الملابس والمنسوجات', AppIcons.shirt),
    CatalogItem('electronics', 'الأجهزة والإلكترونيات', AppIcons.smartphone),
    CatalogItem('agriculture_feed', 'الصناعات الزراعية والأعلاف', AppIcons.dateFruit),
    CatalogItem('auto_parts', 'قطع غيار السيارات', AppIcons.car),
  ];

  static const List<CatalogItem> agencyRoles = [
    CatalogItem('owner', 'مالك'),
    CatalogItem('sales_manager', 'مدير مبيعات'),
    CatalogItem('business_development', 'مدير تطوير أعمال'),
    CatalogItem('authorized', 'مفوّض'),
  ];

  static const List<CatalogItem> distributorRoles = [
    CatalogItem('owner', 'مالك'),
    CatalogItem('sales_manager', 'مدير مبيعات'),
    CatalogItem('operations_manager', 'مدير تشغيل'),
    CatalogItem('authorized_rep', 'مندوب مفوّض'),
  ];

  static const List<CatalogItem> supplierRoles = [
    CatalogItem('owner', 'مالك'),
    CatalogItem('sales_manager', 'مدير مبيعات'),
    CatalogItem('marketing', 'مسؤول تسويق'),
    CatalogItem('authorized', 'مفوّض'),
  ];

  /// نوع المورد (منتجات) / نوع المنشأة (مصنع).
  static const List<CatalogItem> supplierTypes = [
    CatalogItem('factory', 'مصنع'),
    CatalogItem('importer', 'مستورد'),
    CatalogItem('wholesaler', 'تاجر جملة'),
    CatalogItem('brand', 'علامة تجارية'),
  ];

  static const List<CatalogItem> productsShipping = [
    CatalogItem('city', 'داخل المدينة فقط'),
    CatalogItem('kingdom', 'كل مدن المملكة'),
    CatalogItem('gulf_export', 'تصدير للخليج'),
  ];

  static const List<CatalogItem> factoryShipping = [
    CatalogItem('city', 'داخل المدينة فقط'),
    CatalogItem('kingdom', 'كل مدن المملكة'),
    CatalogItem('kuwait_gulf_export', 'تصدير للكويت والخليج'),
  ];

  static const List<CatalogItem> distributionChannels = [
    CatalogItem('groceries', 'بقالات وتموينات'),
    CatalogItem('supermarkets', 'سوبرماركت وهايبرماركت'),
    CatalogItem('horeca', 'مطاعم وكافيهات HORECA'),
    CatalogItem('pharmacies', 'صيدليات'),
    CatalogItem('wholesale', 'جملة'),
  ];

  /// مناطق المملكة (مناطق التغطية للموزّع إذا مقرّه بالسعودية).
  static const List<CatalogItem> saudiRegions = [
    CatalogItem('riyadh', 'الرياض'),
    CatalogItem('qassim', 'القصيم'),
    CatalogItem('eastern', 'الشرقية'),
    CatalogItem('makkah', 'مكة المكرمة'),
    CatalogItem('madinah', 'المدينة المنورة'),
    CatalogItem('hail', 'حائل'),
    CatalogItem('tabuk', 'تبوك'),
    CatalogItem('asir', 'عسير'),
    CatalogItem('jazan', 'جازان'),
    CatalogItem('jouf', 'الجوف'),
    CatalogItem('najran', 'نجران'),
    CatalogItem('baha', 'الباحة'),
    CatalogItem('northern_borders', 'الحدود الشمالية'),
  ];

  /// «مدة التوريد للكويت» بإعلان المصنع (AD-FC).
  static const List<String> leadTimes = ['من 2 إلى 3 أيام', 'من 4 إلى 6 أيام', 'من 5 إلى 7 أيام', 'من 7 إلى 10 أيام'];

  /// كم منطقة بتظهر قبل «+ المزيد».
  static const int collapsedRegionsCount = 10;

  static CatalogItem? byId(List<CatalogItem> items, String? id) {
    for (final item in items) {
      if (item.id == id) return item;
    }
    return null;
  }
}
