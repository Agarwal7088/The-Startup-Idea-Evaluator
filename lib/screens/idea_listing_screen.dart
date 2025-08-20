import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/idea_provider.dart';
import '../providers/theme_provider.dart';
import '../widgets/idea_card.dart';

class IdeaListingScreen extends StatelessWidget {
  const IdeaListingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ideaProvider = context.watch<IdeaProvider>();
    final themeProvider = context.watch<ThemeProvider>();
    final ideas = ideaProvider.ideas;
    final isDark = themeProvider.themeMode == ThemeMode.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ai- Voting App'),
        actions: [

          IconButton(
            icon: Icon(isDark ? Icons.brightness_7 : Icons.brightness_4),
            onPressed: () {
              themeProvider.toggleTheme(!isDark);
            },
          ),
          PopupMenuButton<SortOption>(
            onSelected: (option) => ideaProvider.setSortOption(option),
            icon: const Icon(Icons.sort),
            itemBuilder: (BuildContext context) => <PopupMenuEntry<SortOption>>[
              const PopupMenuItem<SortOption>(
                value: SortOption.byVotes,
                child: Text('Sort by Votes'),
              ),
              const PopupMenuItem<SortOption>(
                value: SortOption.byRating,
                child: Text('Sort by AI Rating'),
              ),
            ],
          ),
        ],
      ),
      body: ideas.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.lightbulb_outline,
                      size: 100, color: Colors.grey[300]),
                  const SizedBox(height: 24),
                  const Text(
                    'The Void of Ideas',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Be the first to ignite a spark.\nSubmit your startup idea now!',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                  ),
                ],
              ),
            )
          : RefreshIndicator(
              onRefresh: () => ideaProvider.loadIdeas(),
              child: ListView.builder(
                padding: const EdgeInsets.only(top: 8),
                itemCount: ideas.length,
                itemBuilder: (ctx, i) => IdeaCard(idea: ideas[i]),
              ),
            ),
    );
  }
}