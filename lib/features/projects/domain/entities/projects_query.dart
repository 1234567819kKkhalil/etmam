import 'package:equatable/equatable.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/home/domain/entities/listings_query.dart';
import 'package:etmam/features/projects/domain/entities/project_category.dart';

/// «ترتيب ▾» بقائمة المشاريع.
enum ProjectSort {
  newest('newest'),
  priceLow('price_asc'),
  priceHigh('price_desc'),
  mostViewed('views'),

  /// للسوم بس: الأقرب للنهاية أول.
  endingSoon('ending_soon');

  ProjectSort(this.apiValue);

  final String apiValue;
}

/// شاشة الفلتر (SP02): الأقسام (أكتر من وحدة)، الدولة، المدينة، سقف السعر، والموثوقين بس.
class ProjectsFilter extends Equatable {
  const ProjectsFilter({
    this.country,
    this.categories = const {},
    this.city,
    this.maxPrice,
    this.verifiedOnly = false,
    this.endingSoon = false,
  });

  /// فاضية = «الكل».
  final Set<ProjectCategory> categories;

  /// null = كل الدول (القائمة بتخلط السعودية والكويت مثل فيجما).
  final Country? country;

  /// null = كل المدن (المدن بتطلع بس بعد ما يختار دولة).
  final String? city;

  /// بعملة الدولة المختارة («أقل من 10 آلاف ريال سعودي»).
  final PriceCap? maxPrice;
  final bool verifiedOnly;

  /// للسوم بس: باقي على نهايته أقل من 24 ساعة.
  final bool endingSoon;

  bool get allCategories => categories.isEmpty;

  /// عدد الفلاتر المفعّلة (للرقم على زر «فلتر»).
  int get activeCount => [
    !allCategories,
    country != null,
    city != null,
    maxPrice != null,
    verifiedOnly,
    endingSoon,
  ].where((on) => on).length;

  bool get isEmpty => activeCount == 0;

  ProjectsFilter copyWith({
    Set<ProjectCategory>? categories,
    Country? Function()? country,
    String? Function()? city,
    PriceCap? Function()? maxPrice,
    bool? verifiedOnly,
    bool? endingSoon,
  }) {
    return ProjectsFilter(
      categories: categories ?? this.categories,
      country: country != null ? country() : this.country,
      city: city != null ? city() : this.city,
      maxPrice: maxPrice != null ? maxPrice() : this.maxPrice,
      verifiedOnly: verifiedOnly ?? this.verifiedOnly,
      endingSoon: endingSoon ?? this.endingSoon,
    );
  }

  @override
  List<Object?> get props => [categories, country, city, maxPrice, verifiedOnly, endingSoon];
}

/// طلب صفحة من القائمة: الفلتر + البحث + الترتيب.
class ProjectsQuery extends Equatable {
  const ProjectsQuery({
    required this.filter,
    this.search = '',
    this.sort = ProjectSort.newest,
    this.page = 1,
    this.perPage = 10,
  });

  final ProjectsFilter filter;

  /// بالاسم، المدينة أو رقم الإعلان.
  final String search;
  final ProjectSort sort;
  final int page;
  final int perPage;

  ProjectsQuery copyWith({int? page, int? perPage}) => ProjectsQuery(
    filter: filter,
    search: search,
    sort: sort,
    page: page ?? this.page,
    perPage: perPage ?? this.perPage,
  );

  @override
  List<Object?> get props => [filter, search, sort, page, perPage];
}
