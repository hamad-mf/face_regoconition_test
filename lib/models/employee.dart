// class Employee {
//   final String id;
//   final String name;
//   final String email;
//   final String department;
//   final String employeeId; // Employee ID/Number
//   final List<List<double>> faceEncodings;
//   final DateTime createdAt;
//   final bool isActive;

//   Employee({
//     required this.id,
//     required this.name,
//     required this.email,
//     required this.department,
//     required this.employeeId,
//     required this.faceEncodings,
//     DateTime? createdAt,
//     this.isActive = true,
//   }) : createdAt = createdAt ?? DateTime.now();

//   Map<String, dynamic> toMap() {
//     return {
//       'name': name,
//       'email': email,
//       'department': department,
//       'employeeId': employeeId,
//       'faceEncodings': faceEncodings,
//       'createdAt': createdAt.toIso8601String(),
//       'isActive': isActive,
//     };
//   }

//   factory Employee.fromMap(String id, Map<String, dynamic> map) {
//     return Employee(
//       id: id,
//       name: map['name'] ?? '',
//       email: map['email'] ?? '',
//       department: map['department'] ?? '',
//       employeeId: map['employeeId'] ?? '',
//       faceEncodings: List<List<double>>.from(
//         map['faceEncodings']?.map((x) => List<double>.from(x)) ?? [],
//       ),
//       createdAt: map['createdAt'] != null 
//           ? DateTime.parse(map['createdAt'])
//           : DateTime.now(),
//       isActive: map['isActive'] ?? true,
//     );
//   }

//   // Create a copy with updated values
//   Employee copyWith({
//     String? name,
//     String? email,
//     String? department,
//     String? employeeId,
//     List<List<double>>? faceEncodings,
//     bool? isActive,
//   }) {
//     return Employee(
//       id: this.id,
//       name: name ?? this.name,
//       email: email ?? this.email,
//       department: department ?? this.department,
//       employeeId: employeeId ?? this.employeeId,
//       faceEncodings: faceEncodings ?? this.faceEncodings,
//       createdAt: this.createdAt,
//       isActive: isActive ?? this.isActive,
//     );
//   }

//   @override
//   String toString() {
//     return 'Employee(id: $id, name: $name, department: $department, employeeId: $employeeId)';
//   }
// }