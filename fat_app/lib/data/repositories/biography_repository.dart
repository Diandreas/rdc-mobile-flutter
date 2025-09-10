import '../models/biography_model.dart';
import '../services/api_service.dart';

class BiographyRepository {
  final ApiService apiService;

  BiographyRepository({required this.apiService});

  Future<BiographyModel> fetchBiography() async {
    return await apiService.getBiography();
  }
}
