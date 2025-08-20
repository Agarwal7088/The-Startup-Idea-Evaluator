import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/idea.dart';

enum SortOption { byRating, byVotes }

class IdeaProvider with ChangeNotifier {
  List<Idea> _ideas = [];
  Set<String> _votedIdeaIds = {};
  SortOption _sortOption = SortOption.byVotes;

  List<Idea> get ideas {
    if (_sortOption == SortOption.byRating) {
      _ideas.sort((a, b) => b.aiRating.compareTo(a.aiRating));
    } else {
      _ideas.sort((a, b) => b.voteCount.compareTo(a.voteCount));
    }
    return _ideas;
  }

  List<Idea> get leaderboardIdeas {
    List<Idea> sortedIdeas = List.from(_ideas);
    sortedIdeas.sort((a, b) => b.voteCount.compareTo(a.voteCount));
    return sortedIdeas.take(5).toList();
  }

  SortOption get sortOption => _sortOption;

  IdeaProvider() {
    loadIdeas();
  }

  void setSortOption(SortOption option) {
    _sortOption = option;
    notifyListeners();
  }

  bool hasVotedFor(String ideaId) {
    return _votedIdeaIds.contains(ideaId);
  }

  Future<void> addIdea(String name, String tagline, String description) async {
    final newIdea = Idea(
      id: DateTime.now().toIso8601String(),
      name: name,
      tagline: tagline,
      description: description,
      aiRating: Random().nextInt(41) + 60, // Fun rating between 60-100
    );
    _ideas.insert(0, newIdea);
    await _saveIdeas();
    notifyListeners();
  }

  Future<void> upvoteIdea(String ideaId) async {
    if (_votedIdeaIds.contains(ideaId)) return;

    try {
      final idea = _ideas.firstWhere((idea) => idea.id == ideaId);
      idea.voteCount++;
      _votedIdeaIds.add(ideaId);
      await _saveIdeas();
      notifyListeners();
    } catch (e) {
      // Idea not found
      print("Error upvoting: $e");
    }
  }

  Future<void> _saveIdeas() async {
    final prefs = await SharedPreferences.getInstance();
    final String encodedIdeas = json.encode(_ideas.map((idea) => idea.toMap()).toList());
    await prefs.setString('ideas_list', encodedIdeas);
    await prefs.setStringList('voted_ids', _votedIdeaIds.toList());
  }

  Future<void> loadIdeas() async {
    final prefs = await SharedPreferences.getInstance();
    final extractedIdeas = prefs.getString('ideas_list');
    if (extractedIdeas == null) return;

    final List<dynamic> decodedIdeas = json.decode(extractedIdeas);
    _ideas = decodedIdeas.map((item) => Idea.fromMap(item)).toList();
    
    final extractedVotes = prefs.getStringList('voted_ids');
    if(extractedVotes != null) {
        _votedIdeaIds = extractedVotes.toSet();
    }
    notifyListeners();
  }
}