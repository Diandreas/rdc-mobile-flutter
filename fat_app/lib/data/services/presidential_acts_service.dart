import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/presidential_act.dart';

class PresidentialActsService {
  static const String baseUrl = 'https://fatrca.srv696182.hstgr.cloud/api/v1';

  Future<List<PresidentialAct>> getPresidentialActs({
    int page = 1,
    int limit = 10,
    String? searchQuery,
    String? category,
  }) async {
    try {
      final queryParams = {
        'page': page.toString(),
        'limit': limit.toString(),
        if (searchQuery != null) 'search': searchQuery,
        if (category != null) 'category': category,
      };

      final response = await http.get(
        Uri.parse('$baseUrl/social-links').replace(queryParameters: queryParams),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        return jsonData.map((json) => PresidentialAct.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load presidential acts');
      }
    } catch (e) {
      throw Exception('Error fetching presidential acts: $e');
    }
  }

  Future<PresidentialAct> getPresidentialActById(String id) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/presidential-acts/$id'),
      );

      if (response.statusCode == 200) {
        return PresidentialAct.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to load presidential act details');
      }
    } catch (e) {
      throw Exception('Error fetching presidential act details: $e');
    }
  }
}
