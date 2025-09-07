import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../data/repositories/content_repository.dart';

class ApiTestScreen extends StatefulWidget {
  const ApiTestScreen({super.key});

  @override
  State<ApiTestScreen> createState() => _ApiTestScreenState();
}

class _ApiTestScreenState extends State<ApiTestScreen> {
  bool _isLoading = false;
  String _testResult = '';
  String _errorMessage = '';
  bool _isConnected = false;

  @override
  void initState() {
    super.initState();
    _testConnection();
  }

  Future<void> _testConnection() async {
    setState(() {
      _isLoading = true;
      _testResult = '';
      _errorMessage = '';
    });

    try {
      final contentRepository = context.read<ContentRepository>();
      final result = await contentRepository.testApi();
      
      result.fold(
        (failure) {
          setState(() {
            _isConnected = false;
            _errorMessage = failure.message;
            _testResult = '❌ Échec de la connexion';
          });
        },
        (success) {
          setState(() {
            _isConnected = success;
            _testResult = success ? '✅ Connexion réussie' : '❌ Échec de la connexion';
            _errorMessage = success ? '' : 'Erreur inconnue';
          });
        },
      );
    } catch (e) {
      setState(() {
        _isConnected = false;
        _errorMessage = e.toString();
        _testResult = '❌ Erreur de connexion';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _testHomeData() async {
    setState(() {
      _isLoading = true;
      _testResult = '';
      _errorMessage = '';
    });

    try {
      final contentRepository = context.read<ContentRepository>();
      final result = await contentRepository.getHomeData();
      
      result.fold(
        (failure) {
          setState(() {
            _errorMessage = failure.message;
            _testResult = '❌ Erreur lors de la récupération des données';
          });
        },
        (homeData) {
          setState(() {
            _testResult = '✅ Données d\'accueil récupérées avec succès';
            _errorMessage = 'Données: ${homeData.toString()}';
          });
        },
      );
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
        _testResult = '❌ Erreur lors du test des données';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _testSpeeches() async {
    setState(() {
      _isLoading = true;
      _testResult = '';
      _errorMessage = '';
    });

    try {
      final contentRepository = context.read<ContentRepository>();
      final result = await contentRepository.getSpeeches(page: 1);
      
      result.fold(
        (failure) {
          setState(() {
            _errorMessage = failure.message;
            _testResult = '❌ Erreur lors de la récupération des discours';
          });
        },
        (speeches) {
          setState(() {
            _testResult = '✅ Discours récupérés avec succès (${speeches.data.length} éléments)';
            _errorMessage = 'Total: ${speeches.data.length} discours récupérés';
          });
        },
      );
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
        _testResult = '❌ Erreur lors du test des discours';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Test API'),
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: AppColors.pureWhite,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Status Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          _isConnected ? Icons.wifi : Icons.wifi_off,
                          color: _isConnected ? Colors.green : Colors.red,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Statut de connexion',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _testResult.isNotEmpty ? _testResult : 'En attente...',
                      style: TextStyle(
                        color: _isConnected ? Colors.green : Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (_errorMessage.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Text(
                        _errorMessage,
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // API Configuration
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Configuration API',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    _buildInfoRow('URL de base', 'http://localhost:8001/api/v1'),
                    _buildInfoRow('Timeout', '30 secondes'),
                    _buildInfoRow('Version', AppConstants.appVersion),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Test Buttons
            Text(
              'Tests disponibles',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),

            ElevatedButton.icon(
              onPressed: _isLoading ? null : _testConnection,
              icon: _isLoading ? const SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(strokeWidth: 2),
              ) : const Icon(Icons.wifi),
              label: const Text('Test de connexion'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryBlue,
                foregroundColor: AppColors.pureWhite,
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),

            const SizedBox(height: 8),

            ElevatedButton.icon(
              onPressed: _isLoading ? null : _testHomeData,
              icon: _isLoading ? const SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(strokeWidth: 2),
              ) : const Icon(Icons.home),
              label: const Text('Test données d\'accueil'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: AppColors.pureWhite,
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),

            const SizedBox(height: 8),

            ElevatedButton.icon(
              onPressed: _isLoading ? null : _testSpeeches,
              icon: _isLoading ? const SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(strokeWidth: 2),
              ) : const Icon(Icons.mic),
              label: const Text('Test discours'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: AppColors.pureWhite,
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),

            const SizedBox(height: 24),

            // Instructions
            Card(
              color: Colors.blue[50],
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.info, color: Colors.blue[700]),
                        const SizedBox(width: 8),
                        Text(
                          'Instructions',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.blue[700],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      '1. Assurez-vous que votre serveur Laravel est démarré\n'
                      '2. Vérifiez que l\'URL dans api_config.dart est correcte\n'
                      '3. Testez d\'abord la connexion, puis les données\n'
                      '4. En cas d\'erreur, vérifiez les logs du serveur',
                      style: TextStyle(fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(color: Colors.grey[600]),
            ),
          ),
        ],
      ),
    );
  }
}