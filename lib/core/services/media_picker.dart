import 'package:equatable/equatable.dart';
import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';

/// ملف اختاره المستخدم (صورة أو PDF).
class PickedFile extends Equatable {
  const PickedFile({required this.path, required this.name, required this.sizeBytes});

  final String path;
  final String name;
  final int sizeBytes;

  String get extension => name.contains('.') ? name.split('.').last.toUpperCase() : '';

  String get sizeLabel {
    final mb = sizeBytes / (1024 * 1024);
    if (mb >= 1) return '${mb.toStringAsFixed(1)} MB';
    return '${(sizeBytes / 1024).ceil()} KB';
  }

  @override
  List<Object?> get props => [path, name, sizeBytes];
}

/// المكان الوحيد اللي بيتعامل مع image_picker و file_picker.
/// الشاشات بتستعمله عن طريق getIt، وبالتستات بيتبدّل بواحد وهمي.
class MediaPicker {
  MediaPicker({ImagePicker? imagePicker}) : _imagePicker = imagePicker ?? ImagePicker();

  final ImagePicker _imagePicker;

  static const int maxDocumentBytes = 10 * 1024 * 1024;

  /// صورة من المعرض (الصورة الشخصية، الشعار). بتتصغّر لـ 1024 عشان الرفع يكون سريع.
  /// [fromCamera]: صورة جديدة من الكاميرا (زر الكاميرا بالشات) بدل المعرض.
  Future<PickedFile?> pickImage({bool fromCamera = false}) async {
    final file = await _imagePicker.pickImage(
      source: fromCamera ? ImageSource.camera : ImageSource.gallery,
      maxWidth: 1024,
      imageQuality: 85,
    );
    if (file == null) return null;
    return PickedFile(path: file.path, name: file.name, sizeBytes: await file.length());
  }

  /// PDF أو صورة (السجل التجاري، الرخصة). بيرجع null إذا ألغى.
  Future<PickedFile?> pickDocument() async {
    // file_picker 12+: دوال static، وبترجع قائمة (فاضية إذا ألغى)
    final files = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: const ['pdf', 'jpg', 'jpeg', 'png'],
    );
    if (files.isEmpty) return null;
    final file = files.first;
    final path = file.path;
    if (path == null) return null;
    return PickedFile(path: path, name: file.name, sizeBytes: await file.length() ?? 0);
  }
}
