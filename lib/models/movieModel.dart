class movieModel {
  final String id;
  final String title;
  final List<String> genre;
  final List<String> language;
  final int popularity;
  final int releaseYear;
  final double rating;
  final String description;
  final String duration;
  final String imageUrl;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;

  movieModel({
    required this.id,
    required this.title,
    required this.genre,
    required this.language,
    required this.popularity,
    required this.releaseYear,
    required this.rating,
    required this.description,
    required this.duration,
    required this.imageUrl,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory movieModel.fromJson(Map<String, dynamic> json) {
    return movieModel(
      id: json['_id'],
      title: json['title'],
      genre: List<String>.from(json['genre']),
      language: List<String>.from(json['language']),
      popularity: json['popularity'] ?? 0,
      releaseYear: json['releaseYear'],
      rating: (json['rating'] as num).toDouble(),
      description: json['description'],
      duration: json['duration'],
      imageUrl: json['imageUrl'],
      status: json['status'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "_id": id,
      "title": title,
      "genre": genre,
      "language": language,
      "popularity": popularity,
      "releaseYear": releaseYear,
      "rating": rating,
      "description": description,
      "duration": duration,
      "imageUrl": imageUrl,
      "status": status,
      "createdAt": createdAt.toIso8601String(),
      "updatedAt": updatedAt.toIso8601String(),
    };
  }
}
