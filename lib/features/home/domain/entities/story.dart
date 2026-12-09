import 'package:equatable/equatable.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';

/// قصص شخص / نشاط واحد (الدائرة بالشريط).
class StoryGroup extends Equatable {
  const StoryGroup({
    required this.id,
    required this.ownerName,
    required this.items,
    this.avatarUrl,
    this.seen = false,
  });

  final String id;
  final String ownerName;
  final String? avatarUrl;
  final List<StoryItem> items;

  /// شافها كلها؟ الحلقة بتصير رمادي.
  final bool seen;

  StoryGroup copyWith({bool? seen}) =>
      StoryGroup(id: id, ownerName: ownerName, avatarUrl: avatarUrl, items: items, seen: seen ?? this.seen);

  @override
  List<Object?> get props => [id, ownerName, avatarUrl, items, seen];
}

class StoryItem extends Equatable {
  const StoryItem({required this.id, required this.imageUrl, required this.createdAt, this.city, this.linkedListing});

  final String id;
  final String imageUrl;
  final DateTime createdAt;
  final String? city;

  /// الإعلان المربوط بالقصة (الكرت الزجاجي تحت).
  final StoryListing? linkedListing;

  @override
  List<Object?> get props => [id, imageUrl, createdAt, city, linkedListing];
}

class StoryListing extends Equatable {
  const StoryListing({
    required this.id,
    required this.title,
    required this.kind,
    required this.country,
    this.price,
    this.imageUrl,
    this.city,
  });

  final String id;
  final String title;
  final ListingKind kind;
  final Country country;
  final num? price;
  final String? imageUrl;
  final String? city;

  @override
  List<Object?> get props => [id, title, kind, country, price, imageUrl, city];
}
