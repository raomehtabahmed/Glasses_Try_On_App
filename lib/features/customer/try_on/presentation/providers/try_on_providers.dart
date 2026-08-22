import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:camera/camera.dart';
import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';
import 'package:eyewear_shop/data/models/product_model.dart';
import 'package:eyewear_shop/data/services/try_on_service.dart';
import 'package:eyewear_shop/data/repositories/product_repository.dart';

final cameraControllerProvider = StateProvider<CameraController?>((ref) => null);

final faceDetectorProvider = Provider<FaceDetector>((ref) {
  final service = TryOnService();
  final detector = service.getFaceDetector();
  ref.onDispose(() => detector.close());
  return detector;
});

final selectedFrameProvider = StateProvider<String?>((ref) => null);

final detectedFaceProvider = StateProvider<Face?>((ref) => null);

final isCapturedProvider = StateProvider<bool>((ref) => false);

final capturedImageProvider = StateProvider<Uint8List?>((ref) => null);

final availableFramesProvider = FutureProvider<List<ProductModel>>((ref) async {
  final repository = ProductRepository();
  final results = await repository.getProducts(
    category: 'Eyeglasses',
    pageSize: 20,
  );
  return results.products.where((p) => p.frameAssetForTryOn != null).toList();
});

final loadedFrameAssetProvider =
    FutureProvider.family<ui.Image?, String>((ref, url) async {
  final service = TryOnService();
  try {
    return service.loadFrameAsset(url);
  } catch (_) {
    return null;
  }
});
