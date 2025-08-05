// import 'package:cloud_firestore/cloud_firestore.dart';

// class AttendanceRecord {
//   final String id;
//   final String employeeId;
//   final String employeeName;
//   final DateTime timestamp;
//   final String type; // 'check-in' or 'check-out'
//   final double confidence;
//   final GeoPoint? location;

//   AttendanceRecord({
//     required this.id,
//     required this.employeeId,
//     required this.employeeName,
//     required this.timestamp,
//     required this.type,
//     required this.confidence,
//     this.location,
//   });

//   Map<String, dynamic> toMap() {
//     return {
//       'employeeId': employeeId,
//       'employeeName': employeeName,
//       'timestamp': Timestamp.fromDate(timestamp),
//       'type': type,
//       'confidence': confidence,
//       'location': location,
//     };
//   }

//   factory AttendanceRecord.fromMap(String id, Map<String, dynamic> map) {
//     return AttendanceRecord(
//       id: id,
//       employeeId: map['employeeId'] ?? '',
//       employeeName: map['employeeName'] ?? '',
//       timestamp: (map['timestamp'] as Timestamp).toDate(),
//       type: map['type'] ?? '',
//       confidence: map['confidence']?.toDouble() ?? 0.0,
//       location: map['location'] as GeoPoint?,
//     );
//   }
// }