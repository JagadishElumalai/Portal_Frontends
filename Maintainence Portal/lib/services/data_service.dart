import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/plant.dart';
import '../models/notification.dart';
import '../models/work_order.dart';
import 'auth_service.dart';

class DataService {
  static const String _baseUrl = 'https://your-api-endpoint.com/api';
  final AuthService _authService = AuthService();

  Future<Map<String, String>> _getHeaders() async {
    final token = await _authService.getToken();
    return {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
  }

  Future<Plant?> getPlantById(String plantId) async {
    try {
      final headers = await _getHeaders();
      final response = await http.get(
        Uri.parse('$_baseUrl/plants/$plantId'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return Plant.fromJson(data);
      }
      return null;
    } catch (e) {
      // Return demo data for development
      return Plant(
        id: plantId,
        name: 'Manufacturing Plant A',
        location: 'Industrial Zone, City',
        description: 'Primary manufacturing facility for automotive parts',
        status: 'Operational',
        lastMaintenanceDate: DateTime.now().subtract(const Duration(days: 30)),
        nextMaintenanceDate: DateTime.now().add(const Duration(days: 60)),
      );
    }
  }

  Future<List<MaintenanceNotification>> getNotifications() async {
    try {
      final headers = await _getHeaders();
      final response = await http.get(
        Uri.parse('$_baseUrl/notifications'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => MaintenanceNotification.fromJson(json)).toList();
      }
      return [];
    } catch (e) {
      // Return demo data for development
      return [
        MaintenanceNotification(
          id: '1',
          title: 'Equipment Overheating Alert',
          description: 'Compressor unit showing elevated temperature readings',
          priority: NotificationPriority.high,
          status: NotificationStatus.open,
          createdDate: DateTime.now().subtract(const Duration(hours: 2)),
          plantId: 'PLANT001',
          equipmentId: 'COMP-001',
          assignedTo: 'john.smith',
        ),
        MaintenanceNotification(
          id: '2',
          title: 'Scheduled Maintenance Reminder',
          description: 'Monthly inspection due for conveyor belt system',
          priority: NotificationPriority.medium,
          status: NotificationStatus.pending,
          createdDate: DateTime.now().subtract(const Duration(days: 1)),
          plantId: 'PLANT001',
          equipmentId: 'CONV-002',
          assignedTo: 'john.smith',
        ),
      ];
    }
  }

  Future<List<WorkOrder>> getWorkOrders() async {
    try {
      final headers = await _getHeaders();
      final response = await http.get(
        Uri.parse('$_baseUrl/work-orders'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => WorkOrder.fromJson(json)).toList();
      }
      return [];
    } catch (e) {
      // Return demo data for development
      return [
        WorkOrder(
          id: 'WO-001',
          title: 'Replace Bearing Assembly',
          description: 'Replace worn bearing in motor unit #5. Requires special tools and alignment.',
          status: WorkOrderStatus.assigned,
          priority: WorkOrderPriority.high,
          createdDate: DateTime.now().subtract(const Duration(days: 1)),
          dueDate: DateTime.now().add(const Duration(days: 3)),
          plantId: 'PLANT001',
          equipmentId: 'MOTOR-005',
          assignedTo: 'john.smith',
          createdBy: 'supervisor',
          attachments: ['bearing_spec.pdf', 'alignment_guide.pdf'],
          notes: 'Order spare parts from vendor before starting',
        ),
        WorkOrder(
          id: 'WO-002',
          title: 'Hydraulic System Maintenance',
          description: 'Perform routine maintenance on hydraulic pumps and check fluid levels.',
          status: WorkOrderStatus.inProgress,
          priority: WorkOrderPriority.medium,
          createdDate: DateTime.now().subtract(const Duration(days: 2)),
          dueDate: DateTime.now().add(const Duration(days: 1)),
          plantId: 'PLANT001',
          equipmentId: 'HYD-001',
          assignedTo: 'john.smith',
          createdBy: 'scheduler',
          attachments: ['hydraulic_checklist.pdf'],
        ),
      ];
    }
  }
}
