import 'package:gamemory/api/api.dart';
import 'package:gamemory/models/game.dart';
import 'package:gamemory/models/review.dart';
import 'package:flutter/material.dart';

class GameDetailPage extends StatefulWidget {
  final Game game;
  final String username;
  const GameDetailPage({super.key, required this.game, required this.username});

  @override
  State<GameDetailPage> createState() => _GameDetailPageState();
}

class _GameDetailPageState extends State<GameDetailPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _reviewController = TextEditingController();

  List<Review> _reviews = [];

  @override
  void initState() {
    super.initState();
    loadReviews(widget.game.id);
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _reviewController.dispose();
    super.dispose();
  }

  String errorFetch = "";

  void loadReviews(int gameId) async {
    var (reviews, err) = await getReviews(gameId);

    if (reviews.isNotEmpty) {
      setState(() {
        _reviews = reviews;
      });
    } else {
      errorFetch = err;
    }
  }

  void _submitReview(String review, String username, int gameId) async {
    if (_reviewController.text.trim().isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please enter a review')));
      return;
    } else if (username.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Username is empty')));
      return;
    }

    var (success, err) = await addReview(username, gameId, review);

    if (success) {
      setState(() {
        _reviews.insert(
          0,
          Review(
            id: 0,
            username: username,
            gameId: gameId,
            date: DateTime.now().toString().substring(0, 10),
            review: _reviewController.text.trim(),
          ),
        );
      });

      _reviewController.clear();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Review submitted successfully!')),
      );
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Failed submit review: $err')));
    }
  }

  Widget _buildGameDetailsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 16 / 9,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                widget.game.image,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    Container(color: Colors.grey[300]),
              ),
            ),
          ),
          const SizedBox(height: 16),

          Text(
            widget.game.title,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            "Rp ${widget.game.price.toStringAsFixed(0)}",
            style: const TextStyle(
              color: Colors.green,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            (widget.game as dynamic).description ?? 'No description available.',
            style: const TextStyle(fontSize: 14),
          ),
          const SizedBox(height: 24),

          const Text(
            'Write a Review',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _reviewController,
            maxLines: 4,
            decoration: const InputDecoration(
              hintText: 'Share your thoughts about this game...',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => {
                _submitReview(
                  _reviewController.text,
                  widget.username,
                  widget.game.id,
                ),
              },
              child: const Text('Submit Review'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReviewsTab() {
    if (_reviews.isEmpty) {
      return Center(
        child: Column(
          children: [Text('No reviews yet'), Text('Err: $errorFetch')],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: _reviews.length,
      separatorBuilder: (_, __) => const Divider(),
      itemBuilder: (context, index) {
        final review = _reviews[index];
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      review.username,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      review.date,
                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(review.review),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.game.title),
        backgroundColor: colors.primary,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.info_outline)),
            Tab(icon: Icon(Icons.rate_review)),
          ],
          labelStyle: TextStyle(color: colors.onPrimary),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [_buildGameDetailsTab(), _buildReviewsTab()],
      ),
    );
  }
}
