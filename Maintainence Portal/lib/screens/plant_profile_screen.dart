import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/plant.dart';
import '../models/user.dart';
import '../services/auth_service.dart';
import '../services/data_service.dart';
import '../theme/app_theme.dart';

class PlantProfileScreen extends StatefulWidget {
  const PlantProfileScreen({super.key});

  @override
  State<PlantProfileScreen> createState() => _PlantProfileScreenState();
}

class _PlantProfileScreenState extends State<PlantProfileScreen> {
  final _authService = AuthService();
  final _dataService = DataService();
  Plant? _plant;
  User? _currentUser;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final user = await _authService.getCurrentUser();
      Plant? plant;
      
      if (user != null) {
        plant = await _dataService.getPlantById(user.plantId);
      }
      
      if (mounted) {
        setState(() {
          _currentUser = user;
          _plant = plant;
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
        title: const Text('Plant Profile'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _plant == null
              ? const Center(
                  child: Text('No plant data available'),
                )
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Plant Overview Card
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: AppTheme.primaryBlue.withValues(alpha: 0.1),
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.factory,
                                      color: AppTheme.primaryBlue,
                                      size: 32,
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          _plant!.name,
                                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.location_on,
                                              size: 16,
                                              color: AppTheme.textSecondary,
                                            ),
                                            const SizedBox(width: 4),
                                            Text(
                                              _plant!.location,
                                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                                color: AppTheme.textSecondary,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                    decoration: BoxDecoration(
                                      color: AppTheme.getStatusColor(_plant!.status).withValues(alpha: 0.1),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      _plant!.status,
                                      style: TextStyle(
                                        color: AppTheme.getStatusColor(_plant!.status),
                                        fontWeight: FontWeight.w600,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              Text(
                                _plant!.description,
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 16),
                      
                      // Maintenance Schedule Card
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Maintenance Schedule',
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 16),
                              
                              // Last maintenance
                              _InfoRow(
                                icon: Icons.history,
                                label: 'Last Maintenance',
                                value: DateFormat('MMM dd, yyyy').format(_plant!.lastMaintenanceDate),
                                color: AppTheme.successGreen,
                              ),
                              
                              const SizedBox(height: 12),
                              
                              // Next maintenance
                              _InfoRow(
                                icon: Icons.schedule,
                                label: 'Next Maintenance',
                                value: DateFormat('MMM dd, yyyy').format(_plant!.nextMaintenanceDate),
                                color: AppTheme.warningAmber,
                              ),
                              
                              const SizedBox(height: 12),
                              
                              // Days until next maintenance
                              _InfoRow(
                                icon: Icons.timer,
                                label: 'Days Until Next',
                                value: '${_plant!.nextMaintenanceDate.difference(DateTime.now()).inDays} days',
                                color: AppTheme.primaryBlue,
                              ),
                            ],
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 16),
                      
                      // Plant Details Card
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Plant Details',
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 16),
                              
                              _InfoRow(
                                icon: Icons.tag,
                                label: 'Plant ID',
                                value: _plant!.id,
                                color: AppTheme.neutralGray,
                              ),
                              
                              const SizedBox(height: 12),
                              
                              if (_currentUser != null) ...[
                                _InfoRow(
                                  icon: Icons.person,
                                  label: 'Assigned Engineer',
                                  value: _currentUser!.name,
                                  color: AppTheme.primaryBlue,
                                ),
                                
                                const SizedBox(height: 12),
                                
                                _InfoRow(
                                  icon: Icons.badge,
                                  label: 'Employee ID',
                                  value: _currentUser!.employeeId,
                                  color: AppTheme.neutralGray,
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          color: color,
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
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
