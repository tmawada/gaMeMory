import 'package:gamemory/api/api.dart';
import 'package:gamemory/models/game.dart';
import 'package:gamemory/pages/games_detail_page.dart';
import 'package:flutter/material.dart';

class GamesPage extends StatefulWidget {
  final String? username;
  const GamesPage({super.key, this.username});

  @override
  State<GamesPage> createState() => _GamesPageState();
}

class _GamesPageState extends State<GamesPage> {
  String get username => widget.username ?? "";

  Widget _gameCard(Game game) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      GameDetailPage(game: game, username: username),
                ),
              );
            },
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                  child: Image.network(
                    game.image,
                    height: 160,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text(
                    game.title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "Rp ${game.price}",
                  style: const TextStyle(color: Colors.green),
                ),
                const SizedBox(height: 4),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.shopping_cart_checkout),
                  onPressed: () async {
                    if (username.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Error add game'),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                      return;
                    }

                    var (success, err) = await addGames(username, game.id);

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          success
                              ? '${game.title} added to cart'
                              : 'Failed add ${game.title}',
                        ),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Game> gameList = [];

  @override
  void initState() {
    super.initState();
    getGamesList();
  }

  void getGamesList() async {
    var (game, err) = await getAllGames();
    setState(() {
      gameList = game;
    });
  }

  @override
  Widget build(BuildContext context) {
    // getGamesList();

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 0.6,
      ),
      itemCount: gameList.length,
      itemBuilder: (context, index) {
        return _gameCard(gameList[index]);
      },
    );
  }
}
