// import 'dart:ui';
// import 'package:flutter/foundation.dart';
// import 'package:camera/camera.dart';
// import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';
// import 'dart:math';
// import '../models/employee.dart';

// class FaceRecognitionService {
//   final FaceDetector _faceDetector = FaceDetector(
//     options: FaceDetectorOptions(
//       enableLandmarks: true,
//       enableClassification: true,
//       enableTracking: true,
//     ),
//   );

//   Future<List<Face>> detectFaces(CameraImage cameraImage) async {
//     final inputImage = _inputImageFromCameraImage(cameraImage);
//     if (inputImage == null) return [];
    
//     final faces = await _faceDetector.processImage(inputImage);
//     return faces;
//   }

//   // Generate face encoding from face landmarks and bounding box
//   List<double> generateFaceEncoding(Face face) {
//     List<double> encoding = [];
    
//     // Add bounding box coordinates (normalized)
//     final box = face.boundingBox;
//     encoding.addAll([
//       box.left / 1000.0,
//       box.top / 1000.0,
//       box.width / 1000.0,
//       box.height / 1000.0,
//     ]);
    
//     // Add landmark positions if available
//     face.landmarks.forEach((landmarkType, landmark) {
//       if (landmark != null) {
//         encoding.add(landmark.position.x / 1000.0);
//         encoding.add(landmark.position.y / 1000.0);
//       } else {
//         // Add zeros for missing landmarks
//         encoding.addAll([0.0, 0.0]);
//       }
//     });
    
//     // Add head pose angles if available
//     if (face.headEulerAngleX != null) {
//       encoding.add(face.headEulerAngleX! / 180.0); // Normalize to -1 to 1
//     } else {
//       encoding.add(0.0);
//     }
    
//     if (face.headEulerAngleY != null) {
//       encoding.add(face.headEulerAngleY! / 180.0);
//     } else {
//       encoding.add(0.0);
//     }
    
//     if (face.headEulerAngleZ != null) {
//       encoding.add(face.headEulerAngleZ! / 180.0);
//     } else {
//       encoding.add(0.0);
//     }
    
//     // Add classification probabilities if available
//     if (face.leftEyeOpenProbability != null) {
//       encoding.add(face.leftEyeOpenProbability!);
//     } else {
//       encoding.add(0.5);
//     }
    
//     if (face.rightEyeOpenProbability != null) {
//       encoding.add(face.rightEyeOpenProbability!);
//     } else {
//       encoding.add(0.5);
//     }
    
//     if (face.smilingProbability != null) {
//       encoding.add(face.smilingProbability!);
//     } else {
//       encoding.add(0.5);
//     }
    
//     // Pad or truncate to fixed size (128 dimensions)
//     while (encoding.length < 128) {
//       encoding.add(0.0);
//     }
//     if (encoding.length > 128) {
//       encoding = encoding.sublist(0, 128);
//     }
    
//     return encoding;
//   }

//   // Compare face encodings using cosine similarity
//   double compareFaces(List<double> encoding1, List<double> encoding2) {
//     if (encoding1.length != encoding2.length) return 0.0;
    
//     double dotProduct = 0.0;
//     double norm1 = 0.0;
//     double norm2 = 0.0;
    
//     for (int i = 0; i < encoding1.length; i++) {
//       dotProduct += encoding1[i] * encoding2[i];
//       norm1 += encoding1[i] * encoding1[i];
//       norm2 += encoding2[i] * encoding2[i];
//     }
    
//     if (norm1 == 0.0 || norm2 == 0.0) return 0.0;
    
//     return dotProduct / (sqrt(norm1) * sqrt(norm2));
//   }

//   // Find matching employee
//   Employee? recognizeFace(List<double> faceEncoding, List<Employee> employees, {double threshold = 0.6}) {
//     Employee? bestMatch;
//     double bestSimilarity = 0.0;
    
//     for (Employee employee in employees) {
//       for (List<double> storedEncoding in employee.faceEncodings) {
//         double similarity = compareFaces(faceEncoding, storedEncoding);
//         if (similarity > bestSimilarity && similarity > threshold) {
//           bestSimilarity = similarity;
//           bestMatch = employee;
//         }
//       }
//     }
    
//     return bestMatch;
//   }

//   InputImage? _inputImageFromCameraImage(CameraImage cameraImage) {
//   try {
//     final allBytes = WriteBuffer();
//     for (Plane plane in cameraImage.planes) {
//       allBytes.putUint8List(plane.bytes);
//     }
//     final bytes = allBytes.done().buffer.asUint8List();

//     final Size imageSize = Size(
//       cameraImage.width.toDouble(),
//       cameraImage.height.toDouble(),
//     );

//     final camera = cameras.firstWhere(
//       (cam) => cam.lensDirection == CameraLensDirection.front,
//       orElse: () => cameras.first,
//     );

//     final imageRotation = InputImageRotationValue.fromRawValue(
//       camera.sensorOrientation,
//     );

//     if (imageRotation == null) return null;

//     final inputImageFormat =
//         InputImageFormatValue.fromRawValue(cameraImage.format.raw);
//     if (inputImageFormat == null) return null;

//     final planeData = cameraImage.planes.map(
//       (Plane plane) => InputImagePlaneMetadata(
//         bytesPerRow: plane.bytesPerRow,
//         height: plane.height,
//         width: plane.width,
//       ),
//     ).toList();

//     final inputImageData = InputImageMetadata(
//       size: imageSize,
//       rotation: imageRotation,
//       format: inputImageFormat,
//       planeData: planeData,
//     );

//     return InputImage.fromBytes(
//       bytes: bytes,
//       metadata: inputImageData,
//     );
//   } catch (e) {
//     debugPrint("Error converting camera image: $e");
//     return null;
//   }
// }


//   void dispose() {
//     _faceDetector.close();
//   }
// }