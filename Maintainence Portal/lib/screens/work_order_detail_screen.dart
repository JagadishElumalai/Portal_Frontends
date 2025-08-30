import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/work_order.dart';
import '../services/data_service.dart';
import '../theme/app_theme.dart';

class WorkOrderDetailScreen extends StatefulWidget {
  final String workOrderId;

  const WorkOrderDetailScreen({
    super.key,
    required this.workOrderId,
  });

  @override
  State<WorkOrderDetailScreen> createState() => _WorkOrderDetailScreenState();
}

class _WorkOrderDetailScreenState extends State<WorkOrderDetailScreen> {
  final _dataService = DataService();
  WorkOrder? _workOrder;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadWorkOrder();
  }

  Future<void> _loadWorkOrder() async {
    try {
      final workOrders = await _dataService.getWorkOrders();
      final workOrder = workOrders.firstWhere(
        (wo) => wo.id == widget.workOrderId,
        orElse: () => workOrders.first,
      );
      
      if (mounted) {
        setState(() {
          _workOrder = workOrder;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Work Order Details'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _workOrder == null
              ? const Center(child: Text('Work order not found'))
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Work Order Header
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    _workOrder!.id,
                                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                      color: AppTheme.primaryBlue,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: AppTheme.getPriorityColor(_workOrder!.priority.name).withValues(alpha: 0.1),
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: Text(
                                          _workOrder!.priority.name.toUpperCase(),
                                          style: TextStyle(
                                            color: AppTheme.getPriorityColor(_workOrder!.priority.name),
                                            fontWeight: FontWeight.bold,
                                            fontSize: 11,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: AppTheme.getStatusColor(_workOrder!.status.name).withValues(alpha: 0.1),
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: Text(
                                          _workOrder!.status.name.replaceAll('_', ' ').toUpperCase(),
                                          style: TextStyle(
                                            color: AppTheme.getStatusColor(_workOrder!.status.name),
                                            fontWeight: FontWeight.bold,
                                            fontSize: 11,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              Text(
                                _workOrder!.title,
                                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                _workOrder!.description,
                                style: Theme.of(context).textTheme.bodyLarge,
                              ),
                            ],
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 16),
                      
                      // Assignment Information
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Assignment Information',
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 16),
                              
                              _DetailRow(
                                icon: Icons.person,
                                label: 'Assigned To',
                                value: _workOrder!.assignedTo,
                              ),
                              
                              const SizedBox(height: 12),
                              
                              _DetailRow(
                                icon: Icons.person_outline,
                                label: 'Created By',
                                value: _workOrder!.createdBy,
                              ),
                              
                              const SizedBox(height: 12),
                              
                              _DetailRow(
                                icon: Icons.precision_manufacturing,
                                label: 'Equipment ID',
                                value: _workOrder!.equipmentId,
                              ),
                              
                              const SizedBox(height: 12),
                              
                              _DetailRow(
                                icon: Icons.factory,
                                label: 'Plant ID',
                                value: _workOrder!.plantId,
                              ),
                            ],
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 16),
                      
                      // Timeline
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Timeline',
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 16),
                              
                              _DetailRow(
                                icon: Icons.calendar_today,
                                label: 'Created Date',
                                value: DateFormat('MMM dd, yyyy HH:mm').format(_workOrder!.createdDate),
                              ),
                              
                              const SizedBox(height: 12),
                              
                              _DetailRow(
                                icon: Icons.schedule,
                                label: 'Due Date',
                                value: DateFormat('MMM dd, yyyy HH:mm').format(_workOrder!.dueDate),
                                isOverdue: _workOrder!.dueDate.isBefore(DateTime.now()) && 
                                          _workOrder!.status != WorkOrderStatus.completed,
                              ),
                              
                              if (_workOrder!.completedDate != null) ...[
                                const SizedBox(height: 12),
                                _DetailRow(
                                  icon: Icons.check_circle,
                                  label: 'Completed Date',
                                  value: DateFormat('MMM dd, yyyy HH:mm').format(_workOrder!.completedDate!),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                      
                      // Attachments
                      if (_workOrder!.attachments.isNotEmpty) ...[
                        const SizedBox(height: 16),
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Attachments',
                                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                ...(_workOrder!.attachments.map((attachment) => 
                                  Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 4),
                                    child: Row(
                                      children: [
                                        const Icon(
                                          Icons.attach_file,
                                          size: 20,
                                          color: AppTheme.primaryBlue,
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          attachment,
                                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                            color: AppTheme.primaryBlue,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                )),
                              ],
                            ),
                          ),
                        ),
                      ],
                      
                      // Notes
                      if (_workOrder!.notes != null) ...[
                        const SizedBox(height: 16),
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Notes',
                                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  _workOrder!.notes!,
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                      
                      const SizedBox(height: 24),
                      
                      // Action buttons
                      if (_workOrder!.status == WorkOrderStatus.assigned) ...[
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Start Work functionality not implemented')),
                              );
                            },
                            icon: const Icon(Icons.play_arrow),
                            label: const Text('Start Work'),
                          ),
                        ),
                      ] else if (_workOrder!.status == WorkOrderStatus.inProgress) ...[
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('Pause Work functionality not implemented')),
                                  );
                                },
                                icon: const Icon(Icons.pause),
                                label: const Text('Pause'),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('Complete Work functionality not implemented')),
                                  );
                                },
                                icon: const Icon(Icons.check),
                                label: const Text('Complete'),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool isOverdue;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
    this.isOverdue = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          color: isOverdue ? AppTheme.errorRed : AppTheme.primaryBlue,
          size: 20,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppTheme.textSecondary,
                ),
              ),
              Text(
                value,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: isOverdue ? AppTheme.errorRed : null,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
