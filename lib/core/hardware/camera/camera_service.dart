import 'package:image_picker/image_picker.dart';

class CameraService {
  final ImagePicker _picker = ImagePicker();

  Future<XFile?> pickFromCamera() async {
    try {
      final image = await _picker.pickImage(
        source: ImageSource.camera,
        maxHeight: 1080,
        maxWidth: 1080,
        imageQuality: 90,
      );
      return image;
    } catch (e) {
      print("Error al abrir cámara: $e");
      return null;
    }
  }

  Future<XFile?> pickFromGallery() async {
    try {
      final image = await _picker.pickImage(
        source: ImageSource.gallery,
        maxHeight: 1080,
        maxWidth: 1080,
        imageQuality: 90,
      );
      return image;
    } catch (e) {
      print("Error al abrir galería: $e");
      return null;
    }
  }
}