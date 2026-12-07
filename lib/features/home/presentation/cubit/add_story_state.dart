import 'package:equatable/equatable.dart';
import 'package:etmam/features/home/domain/entities/listing.dart';

enum AddStoryStatus { editing, publishing, published, failure }

final class AddStoryState extends Equatable {
  const AddStoryState({
    required this.imagePaths,
    this.selected = 0,
    this.caption,
    this.sticker,
    this.linkedListing,
    this.myListings,
    this.status = AddStoryStatus.editing,
    this.errorMessage,
  });

  /// الصور اللي اختارها («من المعرض»).
  final List<String> imagePaths;
  final int selected;

  /// الملصق النصي («مطعم جاهز للبيع 🔥»).
  final String? caption;

  /// ملصق إيموجي.
  final String? sticker;
  final Listing? linkedListing;

  /// إعلاناتي (بتنحمّل أول ما يفتح «اربط إعلان»).
  final List<Listing>? myListings;
  final AddStoryStatus status;
  final String? errorMessage;

  String get currentImage => imagePaths[selected];
  bool get isPublishing => status == AddStoryStatus.publishing;

  AddStoryState copyWith({
    List<String>? imagePaths,
    int? selected,
    String? Function()? caption,
    String? Function()? sticker,
    Listing? Function()? linkedListing,
    List<Listing>? myListings,
    AddStoryStatus? status,
    String? errorMessage,
  }) {
    return AddStoryState(
      imagePaths: imagePaths ?? this.imagePaths,
      selected: selected ?? this.selected,
      caption: caption != null ? caption() : this.caption,
      sticker: sticker != null ? sticker() : this.sticker,
      linkedListing: linkedListing != null ? linkedListing() : this.linkedListing,
      myListings: myListings ?? this.myListings,
      status: status ?? this.status,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [imagePaths, selected, caption, sticker, linkedListing, myListings, status, errorMessage];
}
