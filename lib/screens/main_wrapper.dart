
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'idea_listing_screen.dart';
import 'idea_submission_screen.dart';
import 'leaderboard_screen.dart';

class MainWrapper extends StatefulWidget {
  const MainWrapper({Key? key}) : super(key: key);

  @override
  State<MainWrapper> createState() => _MainWrapperState();
}

class _MainWrapperState extends State<MainWrapper> {
  int _currentIndex = 0;

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  void _onIdeaSubmitted() {
    setState(() {
      _currentIndex = 0; 
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      const IdeaListingScreen(),
      IdeaSubmissionScreen(onIdeaSubmitted: _onIdeaSubmitted),
      const LeaderboardScreen(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(FontAwesomeIcons.list),
            label: 'Ideas',
          ),
          BottomNavigationBarItem(
            icon: Icon(FontAwesomeIcons.lightbulb),
            label: 'Submit',
          ),
          BottomNavigationBarItem(
            icon: Icon(FontAwesomeIcons.trophy),
            label: 'Leaderboard',
          ),
        ],
      ),
    );
  }
}