import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/services.dart';
import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';
import 'package:http/http.dart' as http;

class FaceLandmark {
  final double x;
  final double y;
  final String type;

  const FaceLandmark({
    required this.x,
    required this.y,
    required this.type,
  });
}

class TryOnService {
  late FaceDetector _faceDetector;

  TryOnService() {
    _faceDetector = FaceDetector(
      options: FaceDetectorOptions(
        enableContours: true,
        enableLandmarks: true,
        enableClassification: true,
        enableTracking: true,
        minFaceSize: 0.15,
        performanceMode: FaceDetectorMode.accurate,
      ),
    );
  }

  Future<ui.Image> loadFrameAsset(String url) async {
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode != 200) {
        throw Exception('Failed to load frame image: ${response.statusCode}');
      }
      final bytes = response.bodyBytes;
      final codec = await ui.instantiateImageCodec(bytes);
      final frame = await codec.getNextFrame();
      return frame.image;
    } catch (e) {
      throw Exception('Error loading frame asset: $e');
    }
  }

  FaceDetector getFaceDetector() {
    return _faceDetector;
  }

  Future<List<Face>> processCameraImage(
    Uint8List imageBytes, {
    int imageWidth = 640,
    int imageHeight = 480,
  }) async {
    try {
      final inputImage = InputImage.fromBytes(
        bytes: imageBytes,
        metadata: InputImageMetadata(
          size: ui.Size(imageWidth.toDouble(), imageHeight.toDouble()),
          rotation: InputImageRotation.rotation0deg,
          format: InputImageFormat.nv21,
          bytesPerRow: imageWidth,
        ),
      );

      final faces = await _faceDetector.processImage(inputImage);
      return faces;
    } catch (e) {
      throw Exception('Error processing camera image: $e');
    }
  }

  List<FaceLandmark> getFaceLandmarks(Face face) {
    final landmarks = <FaceLandmark>[];
    final types = [
      FaceLandmarkType.leftEye,
      FaceLandmarkType.rightEye,
      FaceLandmarkType.noseBase,
      FaceLandmarkType.leftCheek,
      FaceLandmarkType.rightCheek,
      FaceLandmarkType.leftEar,
      FaceLandmarkType.rightEar,
    ];

    for (final type in types) {
      final landmark = face.landmarks[type];
      if (landmark != null) {
        landmarks.add(FaceLandmark(
          x: landmark.position.x.toDouble(),
          y: landmark.position.y.toDouble(),
          type: type.name,
        ));
      }
    }
    return landmarks;
  }

  void dispose() {
    _faceDetector.close();
  }
}
