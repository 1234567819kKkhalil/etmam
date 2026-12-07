import 'package:etmam/core/services/media_picker.dart';
import 'package:etmam/features/home/domain/entities/listing.dart';
import 'package:etmam/features/home/domain/entities/publish_story_params.dart';
import 'package:etmam/features/home/domain/repositories/home_repository.dart';
import 'package:etmam/features/home/presentation/cubit/add_story_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// S02 · إضافة ستوري: الصور، الملصقات، ربط إعلان، والنشر.
class AddStoryCubit extends Cubit<AddStoryState> {
  AddStoryCubit(this._repository, this._picker, {required String firstImage})
    : super(AddStoryState(imagePaths: [firstImage]));

  final HomeRepository _repository;
  final MediaPicker _picker;

  static const int maxImages = 5;

  void select(int index) => emit(state.copyWith(selected: index));

  Future<void> addImage() async {
    if (state.imagePaths.length >= maxImages) return;
    final picked = await _picker.pickImage();
    if (picked == null || isClosed) return;
    final images = [...state.imagePaths, picked.path];
    emit(state.copyWith(imagePaths: images, selected: images.length - 1));
  }

  void removeImage(int index) {
    if (state.imagePaths.length == 1) return;
    final images = [...state.imagePaths]..removeAt(index);
    emit(state.copyWith(imagePaths: images, selected: state.selected.clamp(0, images.length - 1)));
  }

  void setCaption(String? text) {
    final value = text?.trim();
    emit(state.copyWith(caption: () => (value == null || value.isEmpty) ? null : value));
  }

  void setSticker(String? sticker) => emit(state.copyWith(sticker: () => sticker));

  void linkListing(Listing? listing) => emit(state.copyWith(linkedListing: () => listing));

  Future<void> loadMyListings() async {
    if (state.myListings != null) return;
    final result = await _repository.getMyListings();
    if (isClosed) return;
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message, myListings: const [])),
      (listings) => emit(state.copyWith(myListings: listings)),
    );
  }

  Future<void> publish() async {
    if (state.isPublishing) return;
    emit(state.copyWith(status: AddStoryStatus.publishing));
    final result = await _repository.publishStory(
      PublishStoryParams(
        imagePaths: state.imagePaths,
        caption: state.caption,
        sticker: state.sticker,
        linkedListingId: state.linkedListing?.id,
      ),
    );
    if (isClosed) return;
    result.fold(
      (failure) => emit(state.copyWith(status: AddStoryStatus.failure, errorMessage: failure.message)),
      (_) => emit(state.copyWith(status: AddStoryStatus.published)),
    );
  }
}
