class Game {
  int id;
  String title;
  String description;
  int price;
  String image;

  Game({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.image,
  });

  factory Game.fromMap(Map<String, dynamic> map) {
    return Game(
      id: map["id"] as int,
      title: map["title"] as String,
      description: map["description"] as String,
      price: map["price"] as int,
      image: map["image"] as String,
    );
  }
}
