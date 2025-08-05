// import 'package:flutter/material.dart';
// import 'package:camera/camera.dart';

// import '../services/firebase_service.dart';
// import '../services/face_recognition_service.dart';
// import '../models/employee.dart';
// import '../models/attendance.dart';
// import '../main.dart';

// class AttendanceScreen extends StatefulWidget {
//   @override
//   _AttendanceScreenState createState() => _AttendanceScreenState();
// }

// class _AttendanceScreenState extends State<AttendanceScreen> {
//   CameraController? _cameraController;
//   final FirebaseService _firebaseService = FirebaseService();
//   final FaceRecognitionService _faceRecognitionService = FaceRecognitionService();
  
//   bool _isProcessing = false;
//   bool _isInitialized = false;
//   List<Employee> _employees = [];
//   String _statusMessage = 'Position your face in the camera';

//   @override
//   void initState() {
//     super.initState();
//     _initializeCamera();
//     _loadEmployees();
//   }

//   Future<void> _initializeCamera() async {
//     if (cameras.isEmpty) return;
    
//     _cameraController = CameraController(
//       cameras.first,
//       ResolutionPreset.medium,
//     );
    
//     await _cameraController!.initialize();
//     setState(() {
//       _isInitialized = true;
//     });
//   }

//   Future<void> _loadEmployees() async {
//     try {
//       final employees = await _firebaseService.getAllEmployees();
//       setState(() {
//         _employees = employees;
//       });
//     } catch (e) {
//       _showMessage('Error loading employees: $e', isError: true);
//     }
//   }

//   Future<void> _captureAndRecognize() async {
//     if (_cameraController == null || _isProcessing) return;
    
//     setState(() {
//       _isProcessing = true;
//       _statusMessage = 'Processing...';
//     });

//     try {
//       // Start image stream for face detection
//       await _cameraController!.startImageStream((CameraImage image) async {
//         if (_isProcessing) {
//           final faces = await _faceRecognitionService.detectFaces(image);
          
//           if (faces.isNotEmpty) {
//             final face = faces.first;
//             final faceEncoding = _faceRecognitionService.generateFaceEncoding(face);
            
//             final recognizedEmployee = _faceRecognitionService.recognizeFace(
//               faceEncoding, 
//               _employees,
//               threshold: 0.6,
//             );
            
//             await _cameraController!.stopImageStream();
            
//             if (recognizedEmployee != null) {
//               await _markAttendance(recognizedEmployee);
//             } else {
//               setState(() {
//                 _statusMessage = 'Face not recognized. Please try again.';
//                 _isProcessing = false;
//               });
//             }
//           } else {
//             setState(() {
//               _statusMessage = 'No face detected. Please position your face properly.';
//               _isProcessing = false;
//             });
//             await _cameraController!.stopImageStream();
//           }
//         }
//       });
//     } catch (e) {
//       setState(() {
//         _statusMessage = 'Error: $e';
//         _isProcessing = false;
//       });
//     }
//   }

//   Future<void> _markAttendance(Employee employee) async {
//     try {
//       // Determine if it's check-in or check-out
//       final lastAttendance = await _firebaseService.getLastAttendance(employee.id);
//       String attendanceType = 'check-in';
      
//       if (lastAttendance != null) {
//         final timeDifference = DateTime.now().difference(lastAttendance.timestamp);
//         if (lastAttendance.type == 'check-in' && timeDifference.inHours < 12) {
//           attendanceType = 'check-out';
//         }
//       }

//       final attendance = AttendanceRecord(
//         id: '',
//         employeeId: employee.id,
//         employeeName: employee.name,
//         timestamp: DateTime.now(),
//         type: attendanceType,
//         confidence: 0.85, // You can calculate actual confidence
//       );

//       await _firebaseService.markAttendance(attendance);
      
//       setState(() {
//         _statusMessage = 'Success: ${employee.name} marked for $attendanceType';
//         _isProcessing = false;
//       });

//       // Show success dialog
//       _showSuccessDialog(employee, attendanceType);
      
//     } catch (e) {
//       setState(() {
//         _statusMessage = 'Error marking attendance: $e';
//         _isProcessing = false;
//       });
//     }
//   }

//   void _showSuccessDialog(Employee employee, String type) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: Text('Attendance Marked'),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Icon(
//               type == 'check-in' ? Icons.login : Icons.logout,
//               size: 50,
//               color: type == 'check-in' ? Colors.green : Colors.orange,
//             ),
//             SizedBox(height: 10),
//             Text('${employee.name}'),
//             Text('$type at ${DateTime.now().toString().substring(0, 16)}'),
//           ],
//         ),
//         actions: [
//           TextButton(
//             onPressed: () {
//               Navigator.of(context).pop();
//               Navigator.of(context).pop();
//             },
//             child: Text('OK'),
//           ),
//         ],
//       ),
//     );
//   }

//   void _showMessage(String message, {bool isError = false}) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(message),
//         backgroundColor: isError ? Colors.red : Colors.green,
//       ),
//     );
//   }

//   @override
//   void dispose() {
//     _cameraController?.dispose();
//     _faceRecognitionService.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Mark Attendance'),
//         backgroundColor: Colors.green[700],
//       ),
//       body: Column(
//         children: [
//           // Camera Preview
//           Expanded(
//             flex: 3,
//             child: Container(
//               width: double.infinity,
//               child: _isInitialized && _cameraController != null
//                   ? CameraPreview(_cameraController!)
//                   : Center(child: CircularProgressIndicator()),
//             ),
//           ),
          
//           // Status and Controls
//           Expanded(
//             flex: 1,
//             child: Container(
//               padding: EdgeInsets.all(20),
//               child: Column(
//                 children: [
//                   Text(
//                     _statusMessage,
//                     textAlign: TextAlign.center,
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                   SizedBox(height: 20),
//                   ElevatedButton(
//                     onPressed: _isProcessing ? null : _captureAndRecognize,
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.green,
//                       padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(25),
//                       ),
//                     ),
//                     child: _isProcessing
//                         ? CircularProgressIndicator(color: Colors.white)
//                         : Text(
//                             'Capture & Recognize',
//                             style: TextStyle(fontSize: 16, color: Colors.white),
//                           ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }