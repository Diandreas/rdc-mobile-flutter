import 'package:flutter/material.dart';
import '../../../core/services/api_health_service.dart';
import '../../../core/constants/colors.dart';

class ApiStatusWidget extends StatefulWidget {
  const ApiStatusWidget({super.key});

  @override
  State<ApiStatusWidget> createState() => _ApiStatusWidgetState();
}

class _ApiStatusWidgetState extends State<ApiStatusWidget> {
  bool _isLoading = true;
  bool _isApiAccessible = false;
  Map<String, bool> _endpointStatus = {};

  @override
  void initState() {
    super.initState();
    _checkApiStatus();
  }

  Future<void> _checkApiStatus() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final isAccessible = await ApiHealthService.isApiAccessible();
      final endpointStatus = await ApiHealthService.checkAllEndpoints();
      
      setState(() {
        _isApiAccessible = isAccessible;
        _endpointStatus = endpointStatus;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isApiAccessible = false;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Card(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            children: [
              SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
              SizedBox(width: 12),
              Text('Vérification de l\'API...'),
            ],
          ),
        ),
      );
    }

    final workingEndpoints = _endpointStatus.values.where((status) => status).length;
    final totalEndpoints = _endpointStatus.length;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  _isApiAccessible ? Icons.cloud_done : Icons.cloud_off,
                  color: _isApiAccessible ? AppColors.success : AppColors.error,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  'Statut API',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary(context),
                  ),
                ),
                const Spacer(),
                Text(
                  _isApiAccessible ? 'Connecté' : 'Déconnecté',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: _isApiAccessible ? AppColors.success : AppColors.error,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 8),
            
            Text(
              '$workingEndpoints/$totalEndpoints endpoints fonctionnels',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.textSecondary(context),
              ),
            ),
            
            const SizedBox(height: 8),
            
            // Barre de progression
            LinearProgressIndicator(
              value: totalEndpoints > 0 ? workingEndpoints / totalEndpoints : 0,
              backgroundColor: AppColors.error.withOpacity(0.2),
              valueColor: AlwaysStoppedAnimation<Color>(
                workingEndpoints == totalEndpoints 
                  ? AppColors.success 
                  : workingEndpoints > totalEndpoints / 2 
                    ? AppColors.warning 
                    : AppColors.error,
              ),
            ),
            
            const SizedBox(height: 12),
            
            // Bouton de rafraîchissement
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: _checkApiStatus,
                icon: const Icon(Icons.refresh, size: 16),
                label: const Text('Rafraîchir'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primaryBlue,
                  side: const BorderSide(color: AppColors.primaryBlue),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

