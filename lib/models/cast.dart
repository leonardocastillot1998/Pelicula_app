import 'dart:convert';

class CreditsResponse {
  int id;
  List<Cast> cast;

  CreditsResponse({
    required this.id,
    required this.cast,
  });

  factory CreditsResponse.fromJson(String str) =>
      CreditsResponse.fromMap(json.decode(str));

  factory CreditsResponse.fromMap(Map<String, dynamic> json) => CreditsResponse(
    id: json["id"],
    cast: List<Cast>.from(json["cast"].map((x) => Cast.fromMap(x))),
  );
}

class Cast {
  int id;
  String name;
  String character;
  String? profilePath;

  Cast({
    required this.id,
    required this.name,
    required this.character,
    this.profilePath,
  });

  get fullProfilePath {
    if (this.profilePath != null)
      return 'https://image.tmdb.org/t/p/w500${this.profilePath}';
    return 'https://via.placeholder.com/150x300';
  }

  factory Cast.fromMap(Map<String, dynamic> json) => Cast(
    id: json["id"],
    name: json["name"],
    character: json["character"],
    profilePath: json["profile_path"],
  );
}