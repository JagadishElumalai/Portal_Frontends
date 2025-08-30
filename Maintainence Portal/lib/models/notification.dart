enum NotificationPriority { low, medium, high, critical }

enum NotificationStatus { open, closed, pending }

class MaintenanceNotification {
  final String id;
  final String title;
  final String description;
  final NotificationPriority priority;
  final NotificationStatus status;
  final DateTime createdDate;
  final DateTime? closedDate;
  final String plantId;
  final String equipmentId;
  final String? assignedTo;

  MaintenanceNotification({
    required this.id,
    required this.title,
    required this.description,
    required this.priority,
    required this.status,
    required this.createdDate,
    this.closedDate,
    required this.plantId,
    required this.equipmentId,
    this.assignedTo,
  });

  factory MaintenanceNotification.fromJson(Map<String, dynamic> json) {
    return MaintenanceNotification(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      priority: NotificationPriority.values.firstWhere(
        (e) => e.name == json['priority'],
        orElse: () => NotificationPriority.medium,
      ),
      status: NotificationStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => NotificationStatus.open,
      ),
      createdDate: DateTime.parse(json['createdDate'] ?? DateTime.now().toIso8601String()),
      closedDate: json['closedDate'] != null ? DateTime.parse(json['closedDate']) : null,
      plantId: json['plantId'] ?? '',
      equipmentId: json['equipmentId'] ?? '',
      assignedTo: json['assignedTo'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'priority': priority.name,
      'status': status.name,
      'createdDate': createdDate.toIso8601String(),
      'closedDate': closedDate?.toIso8601String(),
      'plantId': plantId,
      'equipmentId': equipmentId,
      'assignedTo': assignedTo,
    };
  }
}
