// import 'package:cloud_firestore/cloud_firestore.dart';
// import '../models/employee.dart';
// import '../models/attendance.dart';

// class FirebaseService {
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;

//   // Employee Operations
//   Future<String> addEmployee(Employee employee) async {
//     try {
//       final docRef = await _firestore
//           .collection('employees')
//           .add(employee.toMap());
          
//       return docRef.id;
//     } catch (e) {
//       throw Exception('Failed to add employee: $e');
//     }
//   }

//   Future<List<Employee>> getAllEmployees() async {
//     try {
//       final querySnapshot = await _firestore
//           .collection('employees')
//           .get();
          
//       return querySnapshot.docs
//           .map((doc) => Employee.fromMap(doc.id, doc.data()))
//           .toList();
//     } catch (e) {
//       throw Exception('Failed to get employees: $e');
//     }
//   }

//   Future<Employee?> getEmployeeById(String id) async {
//     try {
//       final doc = await _firestore
//           .collection('employees')
//           .doc(id)
//           .get();
          
//       if (doc.exists) {
//         return Employee.fromMap(doc.id, doc.data()!);
//       }
//       return null;
//     } catch (e) {
//       throw Exception('Failed to get employee: $e');
//     }
//   }

//   Future<void> updateEmployee(String id, Employee employee) async {
//     try {
//       await _firestore
//           .collection('employees')
//           .doc(id)
//           .update(employee.toMap());
//     } catch (e) {
//       throw Exception('Failed to update employee: $e');
//     }
//   }

//   Future<void> deleteEmployee(String id) async {
//     try {
//       await _firestore
//           .collection('employees')
//           .doc(id)
//           .delete();
//     } catch (e) {
//       throw Exception('Failed to delete employee: $e');
//     }
//   }

//   // Attendance Operations
//   Future<void> markAttendance(AttendanceRecord attendance) async {
//     try {
//       await _firestore
//           .collection('attendance')
//           .add(attendance.toMap());
//     } catch (e) {
//       throw Exception('Failed to mark attendance: $e');
//     }
//   }

//   Future<List<AttendanceRecord>> getAttendanceRecords({
//     String? employeeId,
//     DateTime? startDate,
//     DateTime? endDate,
//   }) async {
//     try {
//       Query query = _firestore.collection('attendance');
      
//       if (employeeId != null) {
//         query = query.where('employeeId', isEqualTo: employeeId);
//       }
      
//       if (startDate != null) {
//         query = query.where('timestamp',
//             isGreaterThanOrEqualTo: Timestamp.fromDate(startDate));
//       }
      
//       if (endDate != null) {
//         query = query.where('timestamp',
//             isLessThan: Timestamp.fromDate(endDate));
//       }
      
//       query = query.orderBy('timestamp', descending: true);
      
//       final querySnapshot = await query.get();
      
//       return querySnapshot.docs
//           .map((doc) => AttendanceRecord.fromMap(doc.id, doc.data() as Map<String, dynamic>))
//           .toList();
//     } catch (e) {
//       throw Exception('Failed to get attendance records: $e');
//     }
//   }

//   Future<AttendanceRecord?> getLastAttendance(String employeeId) async {
//     try {
//       final querySnapshot = await _firestore
//           .collection('attendance')
//           .where('employeeId', isEqualTo: employeeId)
//           .orderBy('timestamp', descending: true)
//           .limit(1)
//           .get();
          
//       if (querySnapshot.docs.isNotEmpty) {
//         final doc = querySnapshot.docs.first;
//         return AttendanceRecord.fromMap(doc.id, doc.data());
//       }
//       return null;
//     } catch (e) {
//       throw Exception('Failed to get last attendance: $e');
//     }
//   }

//   // Get today's attendance for dashboard
//   Future<List<AttendanceRecord>> getTodayAttendance() async {
//     try {
//       final today = DateTime.now();
//       final startOfDay = DateTime(today.year, today.month, today.day);
//       final endOfDay = DateTime(today.year, today.month, today.day, 23, 59, 59);

//       final querySnapshot = await _firestore
//           .collection('attendance')
//           .where('timestamp', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
//           .where('timestamp', isLessThanOrEqualTo: Timestamp.fromDate(endOfDay))
//           .orderBy('timestamp', descending: true)
//           .get();

//       return querySnapshot.docs
//           .map((doc) => AttendanceRecord.fromMap(doc.id, doc.data()))
//           .toList();
//     } catch (e) {
//       throw Exception('Failed to get today\'s attendance: $e');
//     }
//   }
// }