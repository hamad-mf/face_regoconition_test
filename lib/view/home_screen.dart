// import 'package:flutter/material.dart';
// import 'attendance_screen.dart';
// import 'employee_registration_screen.dart';


// class HomeScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Face Recognition Attendance'),
//         backgroundColor: Colors.blue[700],
//         elevation: 0,
//       ),
//       body: Container(
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//             colors: [Colors.blue[700]!, Colors.blue[50]!],
//           ),
//         ),
//         child: Padding(
//           padding: EdgeInsets.all(20.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.stretch,
//             children: [
//               SizedBox(height: 50),
//               Icon(
//                 Icons.face,
//                 size: 100,
//                 color: Colors.white,
//               ),
//               SizedBox(height: 20),
//               Text(
//                 'Welcome to Attendance System',
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   fontSize: 24,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.white,
//                 ),
//               ),
//               SizedBox(height: 50),
//               _buildMenuButton(
//                 context,
//                 'Mark Attendance',
//                 Icons.camera_alt,
//                 Colors.green,
//                 () => Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => AttendanceScreen()),
//                 ),
//               ),
//               SizedBox(height: 20),
//               _buildMenuButton(
//                 context,
//                 'Register Employee',
//                 Icons.person_add,
//                 Colors.orange,
//                 () => Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => EmployeeRegistrationScreen()),
//                 ),
//               ),
//               SizedBox(height: 20),
//               _buildMenuButton(
//                 context,
//                 'View Attendance History',
//                 Icons.history,
//                 Colors.purple,
//                 () {
                  
//                 },
//                 // () => Navigator.push(
//                 //   context,
//                 //   MaterialPageRoute(builder: (context) => AttendanceHistoryScreen()),
//                 // ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildMenuButton(BuildContext context, String title, IconData icon, 
//       Color color, VoidCallback onPressed) {
//     return ElevatedButton(
//       onPressed: onPressed,
//       style: ElevatedButton.styleFrom(
//         backgroundColor: color,
//         padding: EdgeInsets.symmetric(vertical: 20),
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(15),
//         ),
//         elevation: 5,
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(icon, size: 30, color: Colors.white),
//           SizedBox(width: 15),
//           Text(
//             title,
//             style: TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//               color: Colors.white,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }