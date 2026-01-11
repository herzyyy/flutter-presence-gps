class LeaveRequest {
  final int? id;
  final String employeeId;
  final String employeeName;
  final String type; // Lembur, Ijin, Cuti
  final DateTime startDate;
  final DateTime endDate;
  final String reason;
  final String status; // Pending, Approved, Rejected
  final DateTime requestDate;
  final DateTime? approvalDate;
  final String? approverName;
  final String? notes;

  LeaveRequest({
    this.id,
    required this.employeeId,
    required this.employeeName,
    required this.type,
    required this.startDate,
    required this.endDate,
    required this.reason,
    this.status = 'Pending',
    required this.requestDate,
    this.approvalDate,
    this.approverName,
    this.notes,
  });

  int getDays() {
    return endDate.difference(startDate).inDays + 1;
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'employeeId': employeeId,
      'employeeName': employeeName,
      'type': type,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate.toIso8601String(),
      'reason': reason,
      'status': status,
      'requestDate': requestDate.toIso8601String(),
      'approvalDate': approvalDate?.toIso8601String(),
      'approverName': approverName,
      'notes': notes,
    };
  }

  factory LeaveRequest.fromMap(Map<String, dynamic> map) {
    return LeaveRequest(
      id: map['id'] as int?,
      employeeId: map['employeeId'] as String,
      employeeName: map['employeeName'] as String,
      type: map['type'] as String,
      startDate: DateTime.parse(map['startDate'] as String),
      endDate: DateTime.parse(map['endDate'] as String),
      reason: map['reason'] as String,
      status: map['status'] as String? ?? 'Pending',
      requestDate: DateTime.parse(map['requestDate'] as String),
      approvalDate: map['approvalDate'] != null
          ? DateTime.parse(map['approvalDate'] as String)
          : null,
      approverName: map['approverName'] as String?,
      notes: map['notes'] as String?,
    );
  }
}
