import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../models/anime_model.dart';
import '../providers/anime_provider.dart';

final searchQueryProvider = StateProvider<String>((ref) => '');

final searchResultProvider =
    FutureProvider.autoDispose<List<AnimeModel>>((ref) async {
  final query = ref.watch(searchQueryProvider);

  if (query.isEmpty) return [];

  final api = ref.watch(apiServiceProvider);
  return api.searchAnime(query);
});
