import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/anime_model.dart';
import '../services/api_service.dart';

final apiServiceProvider = Provider<ApiService>((ref) {
  return ApiService();
});

final topAnimeProvider = FutureProvider<List<AnimeModel>>((ref) async {
  final api = ref.watch(apiServiceProvider);
  return api.getTopAnime();
});

final animeDetailProvider =
    FutureProvider.family<AnimeModel, int>((ref, id) async {
  final api = ref.watch(apiServiceProvider);
  return api.getAnimeDetail(id);
});
