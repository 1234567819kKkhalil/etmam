import 'package:equatable/equatable.dart';
import 'package:etmam/core/constants/countries.dart';

/// كرت «سوم ينتهي قريباً».
class AuctionPreview extends Equatable {
  const AuctionPreview({
    required this.id,
    required this.title,
    required this.highestBid,
    required this.country,
    required this.endsAt,
    this.imageUrl,
  });

  final String id;
  final String title;
  final num highestBid;
  final Country country;
  final DateTime endsAt;
  final String? imageUrl;

  @override
  List<Object?> get props => [id, title, highestBid, country, endsAt, imageUrl];
}
