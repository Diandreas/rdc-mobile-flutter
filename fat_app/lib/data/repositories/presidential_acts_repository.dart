import '../services/api_service.dart';
import '../models/presidential_act_model.dart';
import '../../core/network/network_info.dart';

class PresidentialActsRepository {
  final ApiService apiService;
  final NetworkInfo networkInfo;

  PresidentialActsRepository({
    required this.apiService,
    required this.networkInfo,
  });

  Future<List<PresidentialActModel>> getPresidentialActs({
    int page = 1,
    String? searchQuery,
    String? category,
  }) async {
    if (!(await networkInfo.isConnected)) {
      throw Exception('No internet connection');
    }

    try {
      final response = await apiService.getPresidentialActs(
        page: page,
        searchQuery: searchQuery,
        category: category,
      );

      return response;
    } catch (e) {
      throw Exception('Failed to load presidential acts: $e');
    }
  }
}
