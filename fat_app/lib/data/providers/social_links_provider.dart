import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/social_links_service.dart';

final socialLinksServiceProvider = Provider<SocialLinksService>((ref) {
  return SocialLinksService(Dio());
});
