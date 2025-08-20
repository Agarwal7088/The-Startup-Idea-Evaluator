import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import '../models/idea.dart';
import '../providers/idea_provider.dart';

class IdeaCard extends StatelessWidget {
  final Idea idea;
  const IdeaCard({super.key, required this.idea});

  @override
  Widget build(BuildContext context) {
    final ideaProvider = context.watch<IdeaProvider>();
    final hasVoted = ideaProvider.hasVotedFor(idea.id);
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    idea.name,
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
                Chip(
                  label: Text('${idea.aiRating}/100',
                      style: const TextStyle(
                          color: Colors.white, fontWeight: FontWeight.bold)),
                  backgroundColor: Colors.deepPurple,
                  avatar: const Icon(FontAwesomeIcons.robot,
                      color: Colors.white, size: 16),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              idea.tagline,
              style: TextStyle(
                fontSize: 16,
                fontStyle: FontStyle.italic,
                color: isDarkMode ? Colors.grey[400] : Colors.grey[700],
              ),
            ),
            const Divider(height: 32),
            ExpansionTile(
              title: const Text('Read More',
                  style: TextStyle(fontWeight: FontWeight.w600)),
              childrenPadding:
                  const EdgeInsets.only(bottom: 16, left: 16, right: 16),
              children: [
                Text(idea.description, textAlign: TextAlign.justify),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(FontAwesomeIcons.fire, color: Colors.amber),
                    const SizedBox(width: 8),
                    Text('${idea.voteCount} Votes',
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(FontAwesomeIcons.shareNodes),
                      onPressed: () {
                        Share.share(
                            'Check out this startup idea: ${idea.name}\n\nTagline: ${idea.tagline}');
                      },
                    ),
                    ElevatedButton.icon(
                      // FIX: Changed FontAwesomeIcons.solidCheck to solidCircleCheck
                      icon: Icon(hasVoted
                          ? FontAwesomeIcons.solidCircleCheck
                          : FontAwesomeIcons.arrowUp),
                      label: Text(hasVoted ? 'Voted' : 'Upvote'),
                      onPressed: hasVoted
                          ? null
                          : () {
                              context.read<IdeaProvider>().upvoteIdea(idea.id);
                              Fluttertoast.showToast(
                                  msg: "You've upvoted ${idea.name}!");
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: hasVoted
                            ? Colors.grey
                            : Theme.of(context).colorScheme.secondary,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ],
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}