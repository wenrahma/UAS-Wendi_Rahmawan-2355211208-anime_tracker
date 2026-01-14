import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/anime_model.dart';
import '../services/api_service.dart';

/// service provider
final apiServiceProvider = Provider<ApiService>((ref) {
  return ApiService();
});

/// top anime list
final topAnimeProvider = FutureProvider<List<AnimeModel>>((ref) async {
  final api = ref.watch(apiServiceProvider);
  return api.getTopAnime();
});

/// anime detail by id
final animeDetailProvider =
    FutureProvider.family<AnimeModel, int>((ref, id) async {
  final api = ref.watch(apiServiceProvider);
  return api.getAnimeDetail(id);
});
