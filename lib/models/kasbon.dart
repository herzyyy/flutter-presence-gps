class Kasbon {
  final int? id;
  final String employeeId;
  final String employeeName;
  final double amount;
  final String reason;
  final DateTime requestDate;
  final String status; // Pending, Approved, Rejected
  final DateTime? approvalDate;
  final String? approverName;
  final String? notes;

  Kasbon({
    this.id,
    required this.employeeId,
    required this.employeeName,
    required this.amount,
    required this.reason,
    required this.requestDate,
    this.status = 'Pending',
    this.approvalDate,
    this.approverName,
    this.notes,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'employeeId': employeeId,
      'employeeName': employeeName,
      'amount': amount,
      'reason': reason,
      'requestDate': requestDate.toIso8601String(),
      'status': status,
      'approvalDate': approvalDate?.toIso8601String(),
      'approverName': approverName,
      'notes': notes,
    };
  }

  factory Kasbon.fromMap(Map<String, dynamic> map) {
    return Kasbon(
      id: map['id'] as int?,
      employeeId: map['employeeId'] as String,
      employeeName: map['employeeName'] as String,
      amount: (map['amount'] as num).toDouble(),
      reason: map['reason'] as String,
      requestDate: DateTime.parse(map['requestDate'] as String),
      status: map['status'] as String? ?? 'Pending',
      approvalDate: map['approvalDate'] != null
          ? DateTime.parse(map['approvalDate'] as String)
          : null,
      approverName: map['approverName'] as String?,
      notes: map['notes'] as String?,
    );
  }
}
