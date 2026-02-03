import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:netflix_clone/models/movieModel.dart';

const baseUrl = "https://backend-api-netflix-clone.onrender.com/movies/";

class ApiServices {
  Future<List<movieModel>> getMovies() async {
    http.Response response = await http
        .get(
          Uri.parse(baseUrl),
          headers: <String, String>{
            "Content-type": "application/json;charset=UTF-8",
          },
        )
        .timeout(const Duration(seconds: 5));
    if (response.statusCode == 200) {
      print("Sucessfully fetched movies");
      List<dynamic> jsonData = json.decode(response.body);
      print(response.body);
      return jsonData.map((movie) => movieModel.fromJson(movie)).toList();
    } else {
      throw Exception('Failed to load movies');
    }
  }

  Future<List<movieModel>> getMoviesByName(String name) async {
    final encodedName = Uri.encodeComponent(name);
    final response = await http.get(
      Uri.parse(
        "https://backend-api-netflix-clone.onrender.com/movies/title/$encodedName",
      ),
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((movie) => movieModel.fromJson(movie)).toList();
    } else if (response.statusCode == 404) {
      return [];
    } else {
      throw Exception('Failed to fetch movie');
    }
  }
}
