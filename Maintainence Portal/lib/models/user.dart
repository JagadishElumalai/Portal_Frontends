class User {
  final String id;
  final String employeeId;
  final String name;
  final String email;
  final String plantId;
  final String department;
  final String role;

  User({
    required this.id,
    required this.employeeId,
    required this.name,
    required this.email,
    required this.plantId,
    required this.department,
    required this.role,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? '',
      employeeId: json['employeeId'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      plantId: json['plantId'] ?? '',
      department: json['department'] ?? '',
      role: json['role'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'employeeId': employeeId,
      'name': name,
      'email': email,
      'plantId': plantId,
      'department': department,
      'role': role,
    };
  }
}
