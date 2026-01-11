class Shift {
  final int? id;
  final String employeeId;
  final String employeeName;
  final DateTime date;
  final String shiftType; // Pagi, Sore, Malam
  final String startTime; // HH:mm format
  final String endTime; // HH:mm format
  final String status; // Scheduled, Completed, Absent

  Shift({
    this.id,
    required this.employeeId,
    required this.employeeName,
    required this.date,
    required this.shiftType,
    required this.startTime,
    required this.endTime,
    this.status = 'Scheduled',
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'employeeId': employeeId,
      'employeeName': employeeName,
      'date': date.toIso8601String(),
      'shiftType': shiftType,
      'startTime': startTime,
      'endTime': endTime,
      'status': status,
    };
  }

  factory Shift.fromMap(Map<String, dynamic> map) {
    return Shift(
      id: map['id'] as int?,
      employeeId: map['employeeId'] as String,
      employeeName: map['employeeName'] as String,
      date: DateTime.parse(map['date'] as String),
      shiftType: map['shiftType'] as String,
      startTime: map['startTime'] as String,
      endTime: map['endTime'] as String,
      status: map['status'] as String? ?? 'Scheduled',
    );
  }
}
