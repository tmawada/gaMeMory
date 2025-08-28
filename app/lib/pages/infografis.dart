import 'package:flutter/material.dart';

class InfographicSection extends StatelessWidget {
  const InfographicSection({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(), // biar gak scroll sendiri
      padding: const EdgeInsets.all(16),
      children: const [
        _InfoCard(icon: Icons.verified, label: "Garansi Resmi"),
        _InfoCard(icon: Icons.attach_money, label: "Harga Terbaik"),
        _InfoCard(icon: Icons.local_shipping, label: "Pengiriman Cepat"),
        _InfoCard(icon: Icons.videogame_asset, label: "100% Original"),
      ],
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InfoCard({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 40, color: Colors.blueAccent),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}
