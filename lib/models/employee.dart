class Employee {
  final int? id;
  final String employeeId;
  final String name;
  final String nik;
  final String position;
  final String department;
  final String email;
  final String phone;
  final String? photoPath;
  final DateTime joinDate;
  final DateTime? lastUpdated;

  Employee({
    this.id,
    required this.employeeId,
    required this.name,
    required this.nik,
    required this.position,
    required this.department,
    required this.email,
    required this.phone,
    this.photoPath,
    required this.joinDate,
    this.lastUpdated,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'employeeId': employeeId,
      'name': name,
      'nik': nik,
      'position': position,
      'department': department,
      'email': email,
      'phone': phone,
      'photoPath': photoPath,
      'joinDate': joinDate.toIso8601String(),
      'lastUpdated': lastUpdated?.toIso8601String(),
    };
  }

  factory Employee.fromMap(Map<String, dynamic> map) {
    return Employee(
      id: map['id'] as int?,
      employeeId: map['employeeId'] as String,
      name: map['name'] as String,
      nik: map['nik'] as String,
      position: map['position'] as String,
      department: map['department'] as String,
      email: map['email'] as String,
      phone: map['phone'] as String,
      photoPath: map['photoPath'] as String?,
      joinDate: DateTime.parse(map['joinDate'] as String),
      lastUpdated: map['lastUpdated'] != null
          ? DateTime.parse(map['lastUpdated'] as String)
          : null,
    );
  }
}
