import 'dart:convert';
import 'package:peliculas_app/models/models.dart';

class SearchResponse {
  int page;
  List<Movie> results;

  SearchResponse({
    required this.page,
    required this.results,
  });

  factory SearchResponse.fromJson(String str) =>
      SearchResponse.fromMap(json.decode(str));

  factory SearchResponse.fromMap(Map<String, dynamic> json) => SearchResponse(
    page: json["page"],
    results:
    List<Movie>.from(json["results"].map((x) => Movie.fromMap(x))),
  );
}