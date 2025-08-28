import 'package:gamemory/api/api.dart';
import 'package:gamemory/models/game.dart';
import 'package:flutter/material.dart';

class CartPage extends StatefulWidget {
  final String? username;
  const CartPage({super.key, required this.username});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  String get username => widget.username ?? "";

  List<Game> _userCart = [];

  void loadCart() async {
    var (games, err) = await getUserCart(username);
    if (!mounted) return;
    setState(() {
      _userCart = games;
    });
  }

  @override
  void initState() {
    super.initState();
    loadCart();
  }

  void _removeItem(Game game) async {
    final (success, err) = await deleteGame(username, game.id);

    if (success) {
      setState(() {
        _userCart.removeWhere((i) => i.id == game.id);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${game.title} removed from cart')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed remove ${game.title} from cart')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    loadCart();

    return _userCart.isNotEmpty
        ? ListView.separated(
            padding: const EdgeInsets.all(12),
            itemCount: _userCart.length,
            separatorBuilder: (_, __) => const Divider(),
            itemBuilder: (context, idx) {
              final item = _userCart[idx];
              return ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 2,
                  horizontal: 6,
                ),
                leading: AspectRatio(
                  aspectRatio: 16 / 9,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      item.image,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) =>
                          Container(color: Colors.grey[300]),
                    ),
                  ),
                ),
                title: Text(
                  item.title,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text('Rp ${item.price.toStringAsFixed(0)}'),
                trailing: SizedBox(
                  width: 60,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      IconButton(
                        onPressed: () => _removeItem(item),
                        icon: const Icon(Icons.delete, color: Colors.red),
                        tooltip: 'Remove',
                      ),
                    ],
                  ),
                ),
              );
            },
          )
        : Center(child: Text("There is no game in Cart"));
  }
}
