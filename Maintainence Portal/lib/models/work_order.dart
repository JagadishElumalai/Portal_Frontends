enum WorkOrderStatus { assigned, inProgress, completed, cancelled }

enum WorkOrderPriority { low, medium, high, urgent }

class WorkOrder {
  final String id;
  final String title;
  final String description;
  final WorkOrderStatus status;
  final WorkOrderPriority priority;
  final DateTime createdDate;
  final DateTime dueDate;
  final DateTime? completedDate;
  final String plantId;
  final String equipmentId;
  final String assignedTo;
  final String createdBy;
  final List<String> attachments;
  final String? notes;

  WorkOrder({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    required this.priority,
    required this.createdDate,
    required this.dueDate,
    this.completedDate,
    required this.plantId,
    required this.equipmentId,
    required this.assignedTo,
    required this.createdBy,
    required this.attachments,
    this.notes,
  });

  factory WorkOrder.fromJson(Map<String, dynamic> json) {
    return WorkOrder(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      status: WorkOrderStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => WorkOrderStatus.assigned,
      ),
      priority: WorkOrderPriority.values.firstWhere(
        (e) => e.name == json['priority'],
        orElse: () => WorkOrderPriority.medium,
      ),
      createdDate: DateTime.parse(json['createdDate'] ?? DateTime.now().toIso8601String()),
      dueDate: DateTime.parse(json['dueDate'] ?? DateTime.now().toIso8601String()),
      completedDate: json['completedDate'] != null ? DateTime.parse(json['completedDate']) : null,
      plantId: json['plantId'] ?? '',
      equipmentId: json['equipmentId'] ?? '',
      assignedTo: json['assignedTo'] ?? '',
      createdBy: json['createdBy'] ?? '',
      attachments: List<String>.from(json['attachments'] ?? []),
      notes: json['notes'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'status': status.name,
      'priority': priority.name,
      'createdDate': createdDate.toIso8601String(),
      'dueDate': dueDate.toIso8601String(),
      'completedDate': completedDate?.toIso8601String(),
      'plantId': plantId,
      'equipmentId': equipmentId,
      'assignedTo': assignedTo,
      'createdBy': createdBy,
      'attachments': attachments,
      'notes': notes,
    };
  }
}
