import 'package:flutter/material.dart';
import '../models/idea.dart';

class LeaderboardCard extends StatelessWidget {
  final Idea idea;
  final int rank;

  const LeaderboardCard({super.key, required this.idea, required this.rank});

  Map<String, dynamic> _getRankStyling() {
    switch (rank) {
      case 1:
        return {
          'medal': '🥇',
          'color': Colors.amber,
          'glow': Colors.amber.withOpacity(0.5)
        };
      case 2:
        return {
          'medal': '🥈',
          'color': Colors.grey[400]!,
          'glow': Colors.grey.withOpacity(0.5)
        };
      case 3:
        return {
          'medal': '🥉',
          'color': const Color(0xFFCD7F32),
          'glow': const Color(0xFFCD7F32).withOpacity(0.5)
        };
      default:
        return {
          'medal': '$rank',
          'color': Colors.transparent,
          'glow': Colors.transparent
        };
    }
  }

  @override
  Widget build(BuildContext context) {
    final styling = _getRankStyling();

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      // NEW: Adding a glowing effect for top ranks
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: styling['glow'],
            blurRadius: 12,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Card(
        shape: RoundedRectangleBorder(
          side: BorderSide(color: styling['color'], width: 2),
          borderRadius: BorderRadius.circular(16),
        ),
        child: ListTile(
          contentPadding:
              const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          leading: Text(styling['medal'], style: const TextStyle(fontSize: 32)),
          title: Text(idea.name,
              style:
                  const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          subtitle: Text(idea.tagline, style: const TextStyle(fontSize: 14)),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('${idea.voteCount}',
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 20)),
              const Text('Votes'),
            ],
          ),
        ),
      ),
    );
  }
}