import 'dart:convert';

import 'package:gamemory/models/game.dart';
import 'package:gamemory/models/review.dart';
import 'package:http/http.dart';

const String urlPath = "http://10.0.2.2:3000";

Future<(bool, String)> loginHandler(String username, password) async {
  String url = "$urlPath/users/login";

  var res = await post(
    Uri.parse(url),
    headers: {"Content-Type": "application/json"},
    body: jsonEncode({"username": username, "password": password}),
  );

  var data = json.decode(res.body);

  if (res.statusCode == 200) {
    return (true, "");
  }

  return (false, data["message"].toString());
}

Future<(bool, String)> registerHandler(String username, password) async {
  String url = "$urlPath/users/register";

  var res = await post(
    Uri.parse(url),
    headers: {"Content-Type": "application/json"},
    body: jsonEncode({"username": username, "password": password}),
  );

  var data = json.decode(res.body);

  if (res.statusCode == 200) {
    return (true, "");
  }

  return (false, data["message"].toString());
}

Future<(List<Game>, String)> getAllGames() async {
  String url = "$urlPath/games";

  List<Game> gameList = [];

  var res = await get(
    Uri.parse(url),
    headers: {"Content-Type": "application/json"},
  );

  var data = json.decode(res.body);

  if (res.statusCode == 200) {
    for (var game in data) {
      gameList.add(Game.fromMap(game));
    }
    return (gameList, "");
  }

  return (gameList, data["message"].toString());
}

Future<(bool, String)> addGames(String username, int gameId) async {
  String url = "$urlPath/games/cart";

  var res = await post(
    Uri.parse(url),
    headers: {"Content-Type": "application/json"},
    body: jsonEncode({"username": username, "gameId": gameId}),
  );

  var data = json.decode(res.body);

  if (res.statusCode == 200) {
    return (true, "");
  }

  return (false, data["message"].toString());
}

Future<(List<Game>, String)> getUserCart(String username) async {
  String url = "$urlPath/games/cart";

  List<Game> gameList = [];

  var res = await get(
    Uri.parse('$url?username="$username"'),
    headers: {"Content-Type": "application/json"},
  );

  var data = json.decode(res.body);

  if (res.statusCode == 200) {
    for (var game in data) {
      gameList.add(Game.fromMap(game));
    }
    return (gameList, "");
  }

  return (gameList, data["message"].toString());
}

Future<(bool, String)> deleteGame(String username, int gameId) async {
  String url = "$urlPath/games/cart";

  var res = await delete(
    Uri.parse('$url?username="$username"&gameid=${gameId.toString()}'),
    headers: {"Content-Type": "application/json"},
  );

  var data = json.decode(res.body);

  if (res.statusCode == 200) {
    return (true, "");
  }

  return (false, data["message"].toString());
}

Future<(bool, String)> addReview(
  String username,
  int gameId,
  String review,
) async {
  String url = "$urlPath/games/review";

  var res = await post(
    Uri.parse(url),
    headers: {"Content-Type": "application/json"},
    body: jsonEncode({
      "username": username,
      "gameId": gameId,
      "review": review,
    }),
  );

  var data = json.decode(res.body);

  if (res.statusCode == 200) {
    return (true, "");
  }

  return (false, data["message"].toString());
}

Future<(List<Review>, String)> getReviews(int gameId) async {
  String url = "$urlPath/games/review";

  List<Review> reviewList = [];

  var res = await get(
    Uri.parse('$url?game_id=$gameId'),
    headers: {"Content-Type": "application/json"},
  );

  var data = json.decode(res.body);

  if (res.statusCode == 200) {
    for (var game in data) {
      reviewList.add(Review.fromMap(game));
    }
    return (reviewList, "");
  }

  return (reviewList, data["message"].toString());
}
