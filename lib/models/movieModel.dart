class movieModel {
  final String id;
  final String title;
  final List<String> genre;
  final List<String> language;
  final String type;
  final int popularity;
  final int releaseYear;
  final String releaseMonth;
  final int releaseDate;
  final double rating;
  final String description;
  final String duration;
  final String imageUrl;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? videoUrl;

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
    required this.type,
    required this.releaseMonth,
    required this.releaseDate,
    required this.videoUrl
  });

  factory movieModel.fromJson(Map<String, dynamic> json) {
    return movieModel(
      id: json['_id'] ?? "",
      title: json['title'] ?? "",

      // 🔥 MAIN FIX
      genre: json['genre'] == null ? [] : List<String>.from(json['genre']),

      language: json['language'] == null
          ? []
          : List<String>.from(json['language']),

      popularity: json['popularity'] ?? 0,
      releaseYear: json['releaseYear'] ?? 0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      description: json['description'] ?? "",
      duration: json['duration'] ?? "",
      imageUrl: json['imageUrl'] ?? "",
      status: json['status'] ?? "",
      type: json['type'] ?? "",
      releaseMonth: json['releaseMonth'] ?? "",
      releaseDate: json['releaseDate'] ?? 0,
      videoUrl: json['videoUrl'],
      createdAt: DateTime.tryParse(json['createdAt'] ?? "") ?? DateTime.now(),
      updatedAt: DateTime.tryParse(json['updatedAt'] ?? "") ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "_id": id,
      "title": title,
      "genre": genre,
      "language": language,
      "type": type,
      "popularity": popularity,
      "releaseYear": releaseYear,
      "releaseMonth": releaseMonth,
      "releaseDate": releaseDate,
      "rating": rating,
      "description": description,
      "duration": duration,
      "imageUrl": imageUrl,
      "status": status,
      "videoUrl": videoUrl,
      "createdAt": createdAt.toIso8601String(),
      "updatedAt": updatedAt.toIso8601String(),
    };
  }
}
