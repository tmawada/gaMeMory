class Review {
  int id;
  String username;
  int gameId;
  String date;
  String review;

  Review({
    required this.id,
    required this.username,
    required this.gameId,
    required this.date,
    required this.review,
  });

  factory Review.fromMap(Map<String, dynamic> map) {
    return Review(
      id: map["id"] as int,
      username: map["username"] as String,
      gameId: map["game_id"] as int,
      date: map["date"] as String,
      review: map["review"] as String,
    );
  }
}
