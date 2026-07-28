import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';

class ImageUploadService {
  ImageUploadService._();

  static final ImageUploadService instance = ImageUploadService._();

  final FirebaseStorage _storage = FirebaseStorage.instance;
  final ImagePicker _picker = ImagePicker();
  final Uuid _uuid = const Uuid();

  Future<File?> pickImage({
    ImageSource source = ImageSource.gallery,
  }) async {
    final picked = await _picker.pickImage(
      source: source,
      imageQuality: 80,
      maxWidth: 1600,
    );

    if (picked == null) return null;

    return File(picked.path);
  }

  Future<String> uploadImage({
    required File file,
    required String folder,
  }) async {
    final fileName = "${_uuid.v4()}${_extension(file.path)}";

    final ref = _storage
        .ref()
        .child(folder)
        .child(fileName);

    final snapshot = await ref.putFile(file);

    return await snapshot.ref.getDownloadURL();
  }

  Future<void> deleteImage(String url) async {
    if (url.isEmpty) return;

    try {
      await _storage.refFromURL(url).delete();
    } catch (_) {}
  }

  String _extension(String path) {
    final index = path.lastIndexOf(".");

    if (index == -1) {
      return ".jpg";
    }

    return path.substring(index);
  }
}