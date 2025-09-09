import 'package:dio/dio.dart';
import '../../core/constants/api_constants.dart';
import '../../core/network/dio_client.dart';
import '../../core/errors/failures.dart';
import '../../core/utils/either.dart';
import '../models/presidential_act_model.dart';
import '../models/nomination_model.dart';
import '../models/api_response_model.dart';

class PresidentialActsService {
  final DioClient _dioClient;

  PresidentialActsService(this._dioClient);

  // Récupérer tous les actes présidentiels avec pagination
  Future<Either<Failure, ApiResponseModel<List<PresidentialActModel>>>> getAllActs({
    int page = 1,
    int limit = 20,
    String? type,
    String? category,
    String? status,
    String? search,
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'page': page,
        'limit': limit,
        if (type != null) 'type': type,
        if (category != null) 'category': category,
        if (status != null) 'status': status,
        if (search != null) 'search': search,
      };

      final response = await _dioClient.get(
        ApiConstants.presidentialActsEndpoint,
        queryParameters: queryParams,
      );

      final apiResponse = ApiResponseModel<List<PresidentialActModel>>.fromJson(
        response.data,
        (data) => (data as List<dynamic>)
            .map((item) => PresidentialActModel.fromJson(item as Map<String, dynamic>))
            .toList(),
      );

      return Right(apiResponse);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erreur serveur'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  // Récupérer les décrets présidentiels
  Future<Either<Failure, ApiResponseModel<List<PresidentialActModel>>>> getDecrees({
    int page = 1,
    int limit = 20,
    String? category,
    String? search,
  }) async {
    return getAllActs(
      page: page,
      limit: limit,
      type: 'decree',
      category: category,
      search: search,
    );
  }

  // Récupérer les ordonnances
  Future<Either<Failure, ApiResponseModel<List<PresidentialActModel>>>> getOrders({
    int page = 1,
    int limit = 20,
    String? category,
    String? search,
  }) async {
    return getAllActs(
      page: page,
      limit: limit,
      type: 'order',
      category: category,
      search: search,
    );
  }

  // Récupérer les lois promulguées
  Future<Either<Failure, ApiResponseModel<List<PresidentialActModel>>>> getLaws({
    int page = 1,
    int limit = 20,
    String? category,
    String? search,
  }) async {
    return getAllActs(
      page: page,
      limit: limit,
      type: 'law',
      category: category,
      search: search,
    );
  }

  // Récupérer les communiqués officiels
  Future<Either<Failure, ApiResponseModel<List<PresidentialActModel>>>> getCommunications({
    int page = 1,
    int limit = 20,
    String? category,
    String? search,
  }) async {
    return getAllActs(
      page: page,
      limit: limit,
      type: 'communication',
      category: category,
      search: search,
    );
  }

  // Récupérer les accords internationaux
  Future<Either<Failure, ApiResponseModel<List<PresidentialActModel>>>> getAgreements({
    int page = 1,
    int limit = 20,
    String? search,
  }) async {
    return getAllActs(
      page: page,
      limit: limit,
      type: 'agreement',
      search: search,
    );
  }

  // Récupérer les nominations
  Future<Either<Failure, ApiResponseModel<List<NominationModel>>>> getNominations({
    int page = 1,
    int limit = 20,
    String? institution,
    String? status,
    String? search,
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'page': page,
        'limit': limit,
        if (institution != null) 'institution': institution,
        if (status != null) 'status': status,
        if (search != null) 'search': search,
      };

      final response = await _dioClient.get(
        ApiConstants.nominationsEndpoint,
        queryParameters: queryParams,
      );

      final apiResponse = ApiResponseModel<List<NominationModel>>.fromJson(
        response.data,
        (data) => (data as List<dynamic>)
            .map((item) => NominationModel.fromJson(item as Map<String, dynamic>))
            .toList(),
      );

      return Right(apiResponse);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erreur serveur'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  // Récupérer un acte spécifique par ID
  Future<Either<Failure, ApiResponseModel<PresidentialActModel>>> getActById(int id) async {
    try {
      final response = await _dioClient.get('${ApiConstants.presidentialActsEndpoint}/$id');

      final apiResponse = ApiResponseModel<PresidentialActModel>.fromJson(
        response.data,
        (data) => PresidentialActModel.fromJson(data as Map<String, dynamic>),
      );

      return Right(apiResponse);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erreur serveur'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  // Récupérer une nomination spécifique par ID
  Future<Either<Failure, ApiResponseModel<NominationModel>>> getNominationById(int id) async {
    try {
      final response = await _dioClient.get('${ApiConstants.nominationsEndpoint}/$id');

      final apiResponse = ApiResponseModel<NominationModel>.fromJson(
        response.data,
        (data) => NominationModel.fromJson(data as Map<String, dynamic>),
      );

      return Right(apiResponse);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erreur serveur'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  // Rechercher dans tous les actes
  Future<Either<Failure, ApiResponseModel<List<PresidentialActModel>>>> searchActs({
    required String query,
    int page = 1,
    int limit = 20,
    String? type,
    String? category,
  }) async {
    return getAllActs(
      page: page,
      limit: limit,
      search: query,
      type: type,
      category: category,
    );
  }

  // Récupérer les statistiques des actes
  Future<Either<Failure, Map<String, dynamic>>> getActsStatistics() async {
    try {
      final response = await _dioClient.get('${ApiConstants.presidentialActsEndpoint}/statistics');
      return Right(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erreur serveur'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  // Récupérer les actes récents
  Future<Either<Failure, ApiResponseModel<List<PresidentialActModel>>>> getRecentActs({
    int limit = 10,
  }) async {
    return getAllActs(
      page: 1,
      limit: limit,
    );
  }

  // Récupérer les actes par année
  Future<Either<Failure, ApiResponseModel<List<PresidentialActModel>>>> getActsByYear({
    required int year,
    int page = 1,
    int limit = 20,
    String? type,
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'page': page,
        'limit': limit,
        'year': year,
        if (type != null) 'type': type,
      };

      final response = await _dioClient.get(
        '${ApiConstants.presidentialActsEndpoint}/by-year',
        queryParameters: queryParams,
      );

      final apiResponse = ApiResponseModel<List<PresidentialActModel>>.fromJson(
        response.data,
        (data) => (data as List<dynamic>)
            .map((item) => PresidentialActModel.fromJson(item as Map<String, dynamic>))
            .toList(),
      );

      return Right(apiResponse);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erreur serveur'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
