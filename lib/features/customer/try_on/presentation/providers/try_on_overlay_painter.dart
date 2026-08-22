import 'dart:math';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';

class TryOnOverlayPainter extends CustomPainter {
  final Face? face;
  final ui.Image? frameAsset;
  final Size screenSize;

  TryOnOverlayPainter({
    required this.face,
    required this.frameAsset,
    required this.screenSize,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (face == null || frameAsset == null) return;

    final leftEye = face!.landmarks[FaceLandmarkType.leftEye]?.position;
    final rightEye = face!.landmarks[FaceLandmarkType.rightEye]?.position;

    if (leftEye == null || rightEye == null) return;

    final centerX = (leftEye.x + rightEye.x) / 2;
    final centerY = (leftEye.y + rightEye.y) / 2;

    final eyeDistance = (leftEye.x - rightEye.x).abs();
    final scale = eyeDistance / frameAsset!.width * 2.5;

    final rotation = face!.headEulerAngleZ ?? 0;

    canvas.save();
    canvas.translate(centerX, centerY);
    canvas.rotate(rotation * pi / 180);
    canvas.scale(scale);

    final paint = Paint();
    canvas.drawImage(
      frameAsset!,
      Offset(-frameAsset!.width / 2, -frameAsset!.height / 2),
      paint,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant TryOnOverlayPainter oldDelegate) {
    return oldDelegate.face != face || oldDelegate.frameAsset != frameAsset;
  }
}
