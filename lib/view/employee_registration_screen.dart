// import 'package:flutter/material.dart';
// import 'package:camera/camera.dart';

// import '../services/firebase_service.dart';
// import '../services/face_recognition_service.dart';
// import '../models/employee.dart';
// import '../main.dart';

// class EmployeeRegistrationScreen extends StatefulWidget {
//   @override
//   _EmployeeRegistrationScreenState createState() =>
//       _EmployeeRegistrationScreenState();
// }

// class _EmployeeRegistrationScreenState
//     extends State<EmployeeRegistrationScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final _nameController = TextEditingController();
//   final _emailController = TextEditingController();
//   final _employeeIdController = TextEditingController();
//   final _departmentController = TextEditingController();

//   CameraController? _cameraController;
//   final FirebaseService _firebaseService = FirebaseService();
//   final FaceRecognitionService _faceRecognitionService =
//       FaceRecognitionService();

//   bool _isInitialized = false;
//   bool _isCapturing = false;
//   bool _isRegistering = false;
//   List<List<double>> _capturedEncodings = [];
//   String _statusMessage = 'Fill the form and capture face samples';
//   int _requiredSamples = 3;

//   @override
//   void initState() {
//     super.initState();
//     _initializeCamera();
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

//   Future<void> _captureFaceSample() async {
//     if (_cameraController == null || _isCapturing) return;

//     setState(() {
//       _isCapturing = true;
//       _statusMessage = 'Capturing face sample...';
//     });

//     try {
//       await _cameraController!.startImageStream((CameraImage image) async {
//         if (_isCapturing) {
//           final faces = await _faceRecognitionService.detectFaces(image);

//           if (faces.isNotEmpty && faces.first.boundingBox.width > 100) {
//             final face = faces.first;
//             final faceEncoding =
//                 _faceRecognitionService.generateFaceEncoding(face);

//             setState(() {
//               _capturedEncodings.add(faceEncoding);
//               _isCapturing = false;
//               _statusMessage =
//                   'Sample ${_capturedEncodings.length}/$_requiredSamples captured';
//             });

//             await _cameraController!.stopImageStream();
//           } else if (faces.isEmpty) {
//             setState(() {
//               _statusMessage =
//                   'No face detected. Please position your face properly.';
//               _isCapturing = false;
//             });
//             await _cameraController!.stopImageStream();
//           } else {
//             setState(() {
//               _statusMessage =
//                   'Face too small. Please move closer to the camera.';
//               _isCapturing = false;
//             });
//             await _cameraController!.stopImageStream();
//           }
//         }
//       });
//     } catch (e) {
//       setState(() {
//         _statusMessage = 'Error capturing face: $e';
//         _isCapturing = false;
//       });
//     }
//   }

//   Future<void> _registerEmployee() async {
//     if (!_formKey.currentState!.validate()) return;
//     if (_capturedEncodings.length < _requiredSamples) {
//       _showMessage('Please capture at least $_requiredSamples face samples',
//           isError: true);
//       return;
//     }

//     setState(() {
//       _isRegistering = true;
//       _statusMessage = 'Registering employee...';
//     });

//     try {
//       final employee = Employee(
//         id: '',
//         name: _nameController.text.trim(),
//         email: _emailController.text.trim(),
//         department: _departmentController.text.trim(),
//         employeeId: _employeeIdController.text.trim(),
//         faceEncodings: _capturedEncodings,
//       );

//       await _firebaseService.addEmployee(employee);

//       _showSuccessDialog();
//     } catch (e) {
//       setState(() {
//         _statusMessage = 'Error registering employee: $e';
//         _isRegistering = false;
//       });
//       _showMessage('Failed to register employee: $e', isError: true);
//     }
//   }

//   void _showSuccessDialog() {
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (context) => AlertDialog(
//         title: Text('Registration Successful'),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Icon(Icons.check_circle, size: 60, color: Colors.green),
//             SizedBox(height: 10),
//             Text('${_nameController.text} has been registered successfully!'),
//             Text('Employee ID: ${_employeeIdController.text}'),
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
//           TextButton(
//             onPressed: () {
//               Navigator.of(context).pop();
//               _resetForm();
//             },
//             child: Text('Register Another'),
//           ),
//         ],
//       ),
//     );
//   }

//   void _resetForm() {
//     _nameController.clear();
//     _emailController.clear();
//     _employeeIdController.clear();
//     _departmentController.clear();
//     setState(() {
//       _capturedEncodings.clear();
//       _isRegistering = false;
//       _statusMessage = 'Fill the form and capture face samples';
//     });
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
//     _nameController.dispose();
//     _emailController.dispose();
//     _employeeIdController.dispose();
//     _departmentController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Register Employee'),
//         backgroundColor: Colors.orange[700],
//       ),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             // Form Section
//             Card(
//               child: Padding(
//                 padding: EdgeInsets.all(16.0),
//                 child: Form(
//                   key: _formKey,
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.stretch,
//                     children: [
//                       Text(
//                         'Employee Information',
//                         style: TextStyle(
//                             fontSize: 18, fontWeight: FontWeight.bold),
//                       ),
//                       SizedBox(height: 16),
//                       TextFormField(
//                         controller: _nameController,
//                         decoration: InputDecoration(
//                           labelText: 'Full Name',
//                           border: OutlineInputBorder(),
//                           prefixIcon: Icon(Icons.person),
//                         ),
//                         validator: (value) {
//                           if (value == null || value.trim().isEmpty) {
//                             return 'Please enter employee name';
//                           }
//                           return null;
//                         },
//                       ),
//                       SizedBox(height: 16),
//                       TextFormField(
//                         controller: _employeeIdController,
//                         decoration: InputDecoration(
//                           labelText: 'Employee ID',
//                           border: OutlineInputBorder(),
//                           prefixIcon: Icon(Icons.badge),
//                         ),
//                         validator: (value) {
//                           if (value == null || value.trim().isEmpty) {
//                             return 'Please enter employee ID';
//                           }
//                           return null;
//                         },
//                       ),
//                       SizedBox(height: 16),
//                       TextFormField(
//                         controller: _emailController,
//                         decoration: InputDecoration(
//                           labelText: 'Email',
//                           border: OutlineInputBorder(),
//                           prefixIcon: Icon(Icons.email),
//                         ),
//                         keyboardType: TextInputType.emailAddress,
//                         validator: (value) {
//                           if (value == null || value.trim().isEmpty) {
//                             return 'Please enter email';
//                           }
//                           if (!value.contains('@')) {
//                             return 'Please enter a valid email';
//                           }
//                           return null;
//                         },
//                       ),
//                       SizedBox(height: 16),
//                       TextFormField(
//                         controller: _departmentController,
//                         decoration: InputDecoration(
//                           labelText: 'Department',
//                           border: OutlineInputBorder(),
//                           prefixIcon: Icon(Icons.business),
//                         ),
//                         validator: (value) {
//                           if (value == null || value.trim().isEmpty) {
//                             return 'Please enter department';
//                           }
//                           return null;
//                         },
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),

//             SizedBox(height: 20),

//             // Camera Section
//             Card(
//               child: Padding(
//                 padding: EdgeInsets.all(16.0),
//                 child: Column(
//                   children: [
//                     Text(
//                       'Face Registration',
//                       style:
//                           TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                     ),
//                     SizedBox(height: 16),
//                     Container(
//                       height: 300,
//                       width: double.infinity,
//                       decoration: BoxDecoration(
//                         border: Border.all(color: Colors.grey),
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       child: _isInitialized && _cameraController != null
//                           ? ClipRRect(
//                               borderRadius: BorderRadius.circular(8),
//                               child: CameraPreview(_cameraController!),
//                             )
//                           : Center(child: CircularProgressIndicator()),
//                     ),
//                     SizedBox(height: 16),
//                     Text(
//                       _statusMessage,
//                       textAlign: TextAlign.center,
//                       style: TextStyle(fontSize: 14),
//                     ),
//                     SizedBox(height: 16),
//                     Row(
//                       children: [
//                         Expanded(
//                           child: LinearProgressIndicator(
//                             value: _capturedEncodings.length / _requiredSamples,
//                             backgroundColor: Colors.grey[300],
//                             valueColor:
//                                 AlwaysStoppedAnimation<Color>(Colors.orange),
//                           ),
//                         ),
//                         SizedBox(width: 10),
//                         Text('${_capturedEncodings.length}/$_requiredSamples'),
//                       ],
//                     ),
//                     SizedBox(height: 16),
//                     ElevatedButton(
//                       onPressed: _isCapturing ||
//                               _capturedEncodings.length >= _requiredSamples
//                           ? null
//                           : _captureFaceSample,
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.blue,
//                         padding:
//                             EdgeInsets.symmetric(horizontal: 30, vertical: 12),
//                       ),
//                       child: _isCapturing
//                           ? CircularProgressIndicator(color: Colors.white)
//                           : Text(
//                               'Capture Face Sample',
//                               style: TextStyle(color: Colors.white),
//                             ),
//                     ),
//                     if (_capturedEncodings.isNotEmpty) ...[
//                       SizedBox(height: 10),
//                       TextButton(
//                         onPressed: () {
//                           setState(() {
//                             _capturedEncodings.clear();
//                             _statusMessage =
//                                 'Face samples cleared. Capture new samples.';
//                           });
//                         },
//                         child: Text('Clear Samples'),
//                       ),
//                     ],
//                   ],
//                 ),
//               ),
//             ),

//             SizedBox(height: 20),

//             // Register Button
//             ElevatedButton(
//               onPressed: _isRegistering ? null : _registerEmployee,
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.green,
//                 padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(25),
//                 ),
//               ),
//               child: _isRegistering
//                   ? CircularProgressIndicator(color: Colors.white)
//                   : Text(
//                       'Register Employee',
//                       style: TextStyle(fontSize: 18, color: Colors.white),
//                     ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
