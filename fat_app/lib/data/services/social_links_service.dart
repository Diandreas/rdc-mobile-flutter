import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../models/social_link_model.dart';
import '../../core/constants/api_constants.dart';

class SocialLinksService {
  final Dio _dio;

  SocialLinksService(this._dio);

  Future<Either<String, List<SocialLinkModel>>> getSocialLinks() async {
    try {
      final response = await _dio.get('/social-links');

      if (response.data['success'] == true) {
        final List<dynamic> data = response.data['data'] ?? [];
        final acts = data.map((json) => SocialLinkModel.fromJson(json)).toList();
        
        // Filtrer seulement les actes actifs et visibles dans l'app
        final visibleActs = acts.where((act) => 
          act.isActive && act.showInApp
        ).toList();
        
        // Trier par ordre de tri puis par date de signature (plus récent en premier)
        visibleActs.sort((a, b) {
          int sortComparison = a.sortOrder.compareTo(b.sortOrder);
          if (sortComparison != 0) return sortComparison;
          return DateTime.parse(b.signatureDate).compareTo(DateTime.parse(a.signatureDate));
        });
        
        return Right(visibleActs);
      } else {
        return Left(response.data['message'] ?? 'Erreur lors de la récupération des actes');
      }
    } catch (e) {
      return Left('Erreur de connexion: ${e.toString()}');
    }
  }

  Future<Either<String, List<SocialLinkModel>>> getActsByType(String actType) async {
    final result = await getSocialLinks();
    return result.fold(
      (error) => Left(error),
      (acts) {
        final filteredActs = acts.where((act) => act.actType == actType).toList();
        return Right(filteredActs);
      },
    );
  }

  Future<Either<String, Map<String, int>>> getActsCountByType() async {
    final result = await getSocialLinks();
    return result.fold(
      (error) => Left(error),
      (acts) {
        final Map<String, int> counts = {};
        for (final act in acts) {
          counts[act.actType] = (counts[act.actType] ?? 0) + 1;
        }
        return Right(counts);
      },
    );
  }

  Future<Either<String, SocialLinkModel>> getSocialLinkById(int id) async {
    try {
      final response = await _dio.get('/social-links/$id');

      if (response.data['success'] == true) {
        final socialLink = SocialLinkModel.fromJson(response.data['data']);
        return Right(socialLink);
      } else {
        return Left(response.data['message'] ?? 'Lien social non trouvé');
      }
    } catch (e) {
      return Left('Erreur de connexion: ${e.toString()}');
    }
  }

  Future<Either<String, List<SocialLinkModel>>> searchActs(String query) async {
    final result = await getSocialLinks();
    return result.fold(
      (error) => Left(error),
      (acts) {
        if (query.isEmpty) return Right([]);

        final searchQuery = query.toLowerCase();
        final filteredActs = acts.where((act) {
          return act.title.toLowerCase().contains(searchQuery) ||
                 (act.description?.toLowerCase().contains(searchQuery) ?? false) ||
                 act.actType.toLowerCase().contains(searchQuery);
        }).toList();

        return Right(filteredActs);
      },
    );
  }
}