class Plant {
  final String id;
  final String name;
  final String location;
  final String description;
  final String status;
  final DateTime lastMaintenanceDate;
  final DateTime nextMaintenanceDate;

  Plant({
    required this.id,
    required this.name,
    required this.location,
    required this.description,
    required this.status,
    required this.lastMaintenanceDate,
    required this.nextMaintenanceDate,
  });

  factory Plant.fromJson(Map<String, dynamic> json) {
    return Plant(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      location: json['location'] ?? '',
      description: json['description'] ?? '',
      status: json['status'] ?? '',
      lastMaintenanceDate: DateTime.parse(json['lastMaintenanceDate'] ?? DateTime.now().toIso8601String()),
      nextMaintenanceDate: DateTime.parse(json['nextMaintenanceDate'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'location': location,
      'description': description,
      'status': status,
      'lastMaintenanceDate': lastMaintenanceDate.toIso8601String(),
      'nextMaintenanceDate': nextMaintenanceDate.toIso8601String(),
    };
  }
}
