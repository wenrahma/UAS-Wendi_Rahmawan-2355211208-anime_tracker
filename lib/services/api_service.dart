import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/anime_model.dart';

class ApiService {
  static const baseUrl = 'https://api.jikan.moe/v4';

  Future<List<AnimeModel>> getTopAnime() async {
    final response = await http.get(Uri.parse('$baseUrl/top/anime'));

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      final List data = body['data'];

      return data.map((item) => AnimeModel.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load top anime');
    }
  }

  Future<List<AnimeModel>> searchAnime(String query) async {
    final response =
        await http.get(Uri.parse('$baseUrl/anime?q=$query&limit=20'));

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      final List data = body['data'];

      return data.map((item) => AnimeModel.fromJson(item)).toList();
    } else {
      throw Exception('Failed to search anime');
    }
  }

  Future<AnimeModel> getAnimeDetail(int id) async {
    final response = await http.get(Uri.parse('$baseUrl/anime/$id'));

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      final data = body['data'];

      return AnimeModel.fromJson(data);
    } else {
      throw Exception('Failed to load anime detail');
    }
  }
}
