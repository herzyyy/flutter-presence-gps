class Student {
  final String name;
  final String nim; // NIP/Employee ID
  final String? position;
  final String? department;
  final String? email;
  final String? phone;

  Student({
    required this.name,
    required this.nim,
    this.position,
    this.department,
    this.email,
    this.phone,
  });
}
