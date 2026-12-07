import 'package:equatable/equatable.dart';

/// نشر قصة: الصور اللي اختارها + النص/الملصق + إعلان مربوط (اختياري).
class PublishStoryParams extends Equatable {
  const PublishStoryParams({required this.imagePaths, this.caption, this.sticker, this.linkedListingId});

  final List<String> imagePaths;
  final String? caption;
  final String? sticker;
  final String? linkedListingId;

  @override
  List<Object?> get props => [imagePaths, caption, sticker, linkedListingId];
}
