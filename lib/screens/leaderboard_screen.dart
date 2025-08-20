import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/idea_provider.dart';
import '../widgets/leaderboard_card.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final topIdeas = context.watch<IdeaProvider>().leaderboardIdeas;

    return Scaffold(
      appBar: AppBar(
        title: const Text('🏆 Leaderboard'),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
        
              Theme.of(context).primaryColor.withOpacity(0.1),
              Theme.of(context).scaffoldBackgroundColor,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: topIdeas.isEmpty
            ? Center(
                child: Text(
                  'Vote for ideas to see them rise!',
                  style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 16),
                itemCount: topIdeas.length,
                itemBuilder: (ctx, i) {
                  return LeaderboardCard(idea: topIdeas[i], rank: i + 1);
                },
              ),
      ),
    );
  }
}