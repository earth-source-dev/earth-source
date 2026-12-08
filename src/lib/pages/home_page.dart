import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart' as cupertino;
import '../utilities/text.dart' as text;

import './help_page.dart';
import './languages_page.dart';
import './projects_page.dart';
import './settings_page.dart';

/// A page containing the navigation bar for the app from which all other pages
/// can be accessed.
class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.language});
  
  /// User's current language.
  final String language;

  @override
  State<HomePage> createState() => _HomePageState();
}

/// The mutable state of the home page.
class _HomePageState extends State<HomePage> {
  final cupertino.CupertinoTabController controller = 
    cupertino.CupertinoTabController();

  /// Tracks whether the user's language has been changed.
  bool isLanguageChanged = false;
  /// Stores the value for the updated language.
  String updatedLanguage = "";
  /// Index that the navigation controller begins at.
  int currentIndex = 2;

  /// Function to call back to when the user changes their language on the
  /// Languages page.
  void changeLanguage(String newLanguage) async 
  {
    setState(() {
      isLanguageChanged = true;
      updatedLanguage = newLanguage;
      currentIndex = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    controller.index = currentIndex;
    return cupertino.CupertinoTabScaffold(
      controller: controller,
      tabBar: cupertino.CupertinoTabBar(
        //backgroundColor: Color.fromARGB(255, 44, 57, 71),
        items:  <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            label: isLanguageChanged
              ? text.settings[updatedLanguage]
              : text.settings[widget.language],
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.language_outlined),
            label: isLanguageChanged 
              ? text.languages[updatedLanguage] 
              : text.languages[widget.language],
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: isLanguageChanged 
              ? text.home[updatedLanguage] 
              : text.home[widget.language],
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.help_outline),
            label: isLanguageChanged 
              ? text.help[updatedLanguage] 
              : text.help[widget.language],
          ),
        ],
        activeColor: Color.fromARGB(255, 84, 122, 149),
      ),
      tabBuilder: (context, index) {
        switch (index) {
          case 0:
            return cupertino.CupertinoTabView(builder: (context) {
              return cupertino.CupertinoPageScaffold(child: SettingsPage(
                language: isLanguageChanged ? updatedLanguage : widget.language, 
              ));
            });
          case 1:
            return cupertino.CupertinoTabView(builder: (context) {
              return cupertino.CupertinoPageScaffold(child: LanguagesPage(
                language: isLanguageChanged ? updatedLanguage : widget.language, 
                callback: changeLanguage
              ));
            });
          case 2:
            return cupertino.CupertinoTabView(builder: (context) {
              return cupertino.CupertinoPageScaffold(
                child: UserProjectsPage(
                  language: isLanguageChanged 
                    ? updatedLanguage 
                    : widget.language
                )
              );
            });
          case 3:
            return cupertino.CupertinoTabView(builder: (context) {
              return cupertino.CupertinoPageScaffold(child: HelpPage(
                language: isLanguageChanged ? updatedLanguage : widget.language
              ));
            });
          default:
            return const cupertino.CupertinoTabView();
        }
      },
    );
  }
}
