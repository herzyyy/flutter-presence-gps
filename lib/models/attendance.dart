class Attendance {
  final int? id;
  final String employeeId;
  final String employeeName;
  final DateTime date;
  final DateTime checkInTime;
  final DateTime? checkOutTime;
  final double checkInLatitude;
  final double checkInLongitude;
  final double? checkOutLatitude;
  final double? checkOutLongitude;
  final String status; // Present, Late, Absent
  final bool isGeofenced;

  Attendance({
    this.id,
    required this.employeeId,
    required this.employeeName,
    required this.date,
    required this.checkInTime,
    this.checkOutTime,
    required this.checkInLatitude,
    required this.checkInLongitude,
    this.checkOutLatitude,
    this.checkOutLongitude,
    this.status = 'Present',
    this.isGeofenced = true,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'employeeId': employeeId,
      'employeeName': employeeName,
      'date': date.toIso8601String(),
      'checkInTime': checkInTime.toIso8601String(),
      'checkOutTime': checkOutTime?.toIso8601String(),
      'checkInLatitude': checkInLatitude,
      'checkInLongitude': checkInLongitude,
      'checkOutLatitude': checkOutLatitude,
      'checkOutLongitude': checkOutLongitude,
      'status': status,
      'isGeofenced': isGeofenced ? 1 : 0,
    };
  }

  factory Attendance.fromMap(Map<String, dynamic> map) {
    return Attendance(
      id: map['id'] as int?,
      employeeId: map['employeeId'] as String,
      employeeName: map['employeeName'] as String,
      date: DateTime.parse(map['date'] as String),
      checkInTime: DateTime.parse(map['checkInTime'] as String),
      checkOutTime: map['checkOutTime'] != null
          ? DateTime.parse(map['checkOutTime'] as String)
          : null,
      checkInLatitude: (map['checkInLatitude'] as num).toDouble(),
      checkInLongitude: (map['checkInLongitude'] as num).toDouble(),
      checkOutLatitude: map['checkOutLatitude'] != null
          ? (map['checkOutLatitude'] as num).toDouble()
          : null,
      checkOutLongitude: map['checkOutLongitude'] != null
          ? (map['checkOutLongitude'] as num).toDouble()
          : null,
      status: map['status'] as String? ?? 'Present',
      isGeofenced: (map['isGeofenced'] as int?) == 1,
    );
  }

  Attendance copyWith({
    int? id,
    String? employeeId,
    String? employeeName,
    DateTime? date,
    DateTime? checkInTime,
    DateTime? checkOutTime,
    double? checkInLatitude,
    double? checkInLongitude,
    double? checkOutLatitude,
    double? checkOutLongitude,
    String? status,
    bool? isGeofenced,
  }) {
    return Attendance(
      id: id ?? this.id,
      employeeId: employeeId ?? this.employeeId,
      employeeName: employeeName ?? this.employeeName,
      date: date ?? this.date,
      checkInTime: checkInTime ?? this.checkInTime,
      checkOutTime: checkOutTime ?? this.checkOutTime,
      checkInLatitude: checkInLatitude ?? this.checkInLatitude,
      checkInLongitude: checkInLongitude ?? this.checkInLongitude,
      checkOutLatitude: checkOutLatitude ?? this.checkOutLatitude,
      checkOutLongitude: checkOutLongitude ?? this.checkOutLongitude,
      status: status ?? this.status,
      isGeofenced: isGeofenced ?? this.isGeofenced,
    );
  }
}
