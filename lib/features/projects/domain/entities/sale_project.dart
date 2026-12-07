import 'package:etmam/features/home/domain/entities/listing.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';
import 'package:etmam/features/projects/domain/entities/project_category.dart';

/// كرت مشروع بقائمة «مشاريع البيع والتقبيل» (SP01).
/// هو نفسه إعلان من نوع «للبيع» مع القسم، فبينعرض بنفس كرت الرئيسية.
class SaleProject extends Listing {
  const SaleProject({
    required super.id,
    required super.number,
    required super.title,
    required super.country,
    required this.category,
    super.imageUrl,
    super.price,
    super.isNew,
    super.views,
    this.city,
  }) : super(kind: ListingKind.sale);

  final ProjectCategory category;

  /// مدينة المشروع (للفلترة).
  final String? city;

  @override
  List<Object?> get props => [...super.props, category, city];
}
