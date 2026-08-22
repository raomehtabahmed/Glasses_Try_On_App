import 'dart:io';
import 'dart:typed_data';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:uuid/uuid.dart';

class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final _uuid = const Uuid();

  Future<String> uploadImage({
    required String path,
    required dynamic file,
    String? customFileName,
  }) async {
    try {
      final fileName = customFileName ?? '${_uuid.v4()}.jpg';
      final reference = _storage.ref().child('$path/$fileName');

      UploadTask uploadTask;
      if (file is File) {
        uploadTask = reference.putFile(
          file,
          SettableMetadata(contentType: 'image/jpeg'),
        );
      } else if (file is Uint8List) {
        uploadTask = reference.putData(
          file,
          SettableMetadata(contentType: 'image/jpeg'),
        );
      } else {
        throw ArgumentError('File must be a File or Uint8List');
      }

      final snapshot = await uploadTask;
      final url = await snapshot.ref.getDownloadURL();
      return url;
    } catch (e) {
      throw Exception('Failed to upload image: $e');
    }
  }

  Future<List<String>> uploadMultipleImages({
    required String path,
    required List<dynamic> files,
  }) async {
    try {
      final urls = <String>[];
      for (final file in files) {
        final url = await uploadImage(path: path, file: file);
        urls.add(url);
      }
      return urls;
    } catch (e) {
      throw Exception('Failed to upload multiple images: $e');
    }
  }

  Future<void> deleteImage(String imageUrl) async {
    try {
      final reference = _storage.refFromURL(imageUrl);
      await reference.delete();
    } catch (e) {
      throw Exception('Failed to delete image: $e');
    }
  }

  Future<String> getImageUrl(String path) async {
    try {
      final reference = _storage.ref().child(path);
      return await reference.getDownloadURL();
    } catch (e) {
      throw Exception('Failed to get image URL: $e');
    }
  }
}
