class Ticket {
  final int? id;
  final String ticketNumber;
  final String title;
  final String description;
  final String category;
  final String status; // Open, On Progress, Closed
  final DateTime createdDate;
  final DateTime? updatedDate;
  final String priority; // Low, Medium, High
  final String? assignedTo;

  Ticket({
    this.id,
    required this.ticketNumber,
    required this.title,
    required this.description,
    required this.category,
    required this.status,
    required this.createdDate,
    this.updatedDate,
    this.priority = 'Medium',
    this.assignedTo,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'ticketNumber': ticketNumber,
      'title': title,
      'description': description,
      'category': category,
      'status': status,
      'createdDate': createdDate.toIso8601String(),
      'updatedDate': updatedDate?.toIso8601String(),
      'priority': priority,
      'assignedTo': assignedTo,
    };
  }

  factory Ticket.fromMap(Map<String, dynamic> map) {
    return Ticket(
      id: map['id'] as int?,
      ticketNumber: map['ticketNumber'] as String,
      title: map['title'] as String,
      description: map['description'] as String,
      category: map['category'] as String,
      status: map['status'] as String,
      createdDate: DateTime.parse(map['createdDate'] as String),
      updatedDate: map['updatedDate'] != null
          ? DateTime.parse(map['updatedDate'] as String)
          : null,
      priority: map['priority'] as String? ?? 'Medium',
      assignedTo: map['assignedTo'] as String?,
    );
  }
}
