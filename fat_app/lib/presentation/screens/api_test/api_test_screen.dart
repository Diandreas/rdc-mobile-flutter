import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../../../data/repositories/content_repository.dart';
import 'package:provider/provider.dart';

class ApiTestScreen extends StatefulWidget {
  const ApiTestScreen({super.key});

  @override
  State<ApiTestScreen> createState() => _ApiTestScreenState();
}

class _ApiTestScreenState extends State<ApiTestScreen> {
  bool _isLoading = false;
  String _testResult = '';

  Future<void> _testApiConnection() async {
    setState(() {
      _isLoading = true;
      _testResult = '';
    });

    try {
      final repository = Provider.of<ContentRepository>(context, listen: false);
      final result = await repository.testApi();

      result.fold(
        (failure) {
          setState(() {
            _testResult = 'Erreur: ${failure.message}';
          });
        },
        (success) {
          setState(() {
            _testResult = success 
              ? 'Connexion réussie !'
              : 'Échec de la connexion.';
          });
        },
      );
    } catch (e) {
      setState(() {
        _testResult = 'Erreur: $e';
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
      backgroundColor: AppColors.background(context),
      appBar: AppBar(
        title: const Text(
          'Test de l\'API',
          style: TextStyle(
            color: AppColors.pureWhite,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: AppColors.primaryBlue,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_isLoading)
              const CircularProgressIndicator(
                color: AppColors.primaryBlue,
              )
            else
              ElevatedButton(
                onPressed: _testApiConnection,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryBlue,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                ),
                child: const Text(
                  'Tester la connexion',
                  style: TextStyle(
                    color: AppColors.pureWhite,
                    fontSize: 16,
                  ),
                ),
              ),
            const SizedBox(height: 24),
            if (_testResult.isNotEmpty)
              Text(
                _testResult,
                style: TextStyle(
                  color: _testResult.contains('Erreur')
                      ? AppColors.errorColor(context)
                      : AppColors.successColor(context),
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
          ],
        ),
      ),
    );
  }
}
