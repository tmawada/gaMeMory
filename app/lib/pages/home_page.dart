import 'package:gamemory/pages/cart_page.dart';
import 'package:gamemory/pages/login_page.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:gamemory/utils/theme_provider.dart';
import 'package:gamemory/pages/infografis.dart';
import 'package:gamemory/pages/games_page.dart';

class HomePage extends StatefulWidget {
  final String? username;

  const HomePage({super.key, this.username});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currIdx = 0;

  Widget homeSection() {
    List<String> _bannerList = [
      'lib/assets/banner1.jpg',
      'lib/assets/banner2.jpg',
      'lib/assets/banner3.webp',
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CarouselSlider(
            items: _bannerList.map((path) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  path,
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              );
            }).toList(),
            options: CarouselOptions(
              autoPlay: true,
              enlargeCenterPage: true,
              autoPlayInterval: const Duration(seconds: 3),
              viewportFraction: 1.0,
              height: 200,
            ),
          ),
          const SizedBox(height: 16),
          Divider(thickness: 2.0),
          Text(
            "Welcome to gaMeMory",
            style: TextStyle(
              color: Colors.blue,
              fontSize: 32.0,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          Text("Happy shopping 😄😄", textAlign: TextAlign.center),
          Divider(thickness: 2.0),
          InfographicSection(),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  String get _username => widget.username ?? 'User';

  List<Widget> get _pages => [
    homeSection(),
    GamesPage(username: _username),
    Center(child: Text('Profile', style: TextStyle(fontSize: 16))),
    CartPage(username: _username),
    Center(child: Text('Log Out', style: TextStyle(fontSize: 16))),
  ];

  final List<String> _titles = ['Home', 'Games', 'Profile', 'Cart', 'Log Out'];

  AlertDialog confirmLogout(ctx) {
    return AlertDialog(
      title: const Text('Logout'),
      content: const Text('Are you sure want to logout ?'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(ctx);
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const LoginPage()),
            );
          },
          child: const Text('Logout'),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _titles[_currIdx],
          style: TextStyle(color: colors.onPrimary),
        ),
        backgroundColor: colors.primary,
        actions: [
          PopupMenuButton<ThemeMode>(
            icon: Icon(
              Theme.of(context).brightness == Brightness.dark
                  ? Icons.nights_stay
                  : Icons.wb_sunny,
              color: colors.onPrimary,
            ),
            onSelected: (mode) => themeNotifier.value = mode,
            itemBuilder: (context) => [
              PopupMenuItem(
                value: ThemeMode.light,
                child: Row(
                  children: [
                    Icon(Icons.wb_sunny, color: colors.onPrimaryContainer),
                    SizedBox(width: 8),
                    Text('Light'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: ThemeMode.dark,
                child: Row(
                  children: [
                    Icon(Icons.nights_stay, color: colors.onPrimaryContainer),
                    SizedBox(width: 8),
                    Text('Dark'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: IndexedStack(index: _currIdx, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: colors.primary,
        selectedItemColor: colors.onPrimary,
        unselectedItemColor: colors.onPrimary.withOpacity(0.7),
        currentIndex: _currIdx,
        onTap: (index) {
          if (index == 4) {
            showDialog(context: context, builder: (ctx) => confirmLogout(ctx));
            return;
          }
          if (index == 2) {
            return;
          }
          setState(() {
            _currIdx = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: _titles[0]),
          BottomNavigationBarItem(icon: Icon(Icons.gamepad), label: _titles[1]),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: _username),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: _titles[3],
          ),
          BottomNavigationBarItem(icon: Icon(Icons.logout), label: _titles[4]),
        ],
      ),
    );
  }
}
