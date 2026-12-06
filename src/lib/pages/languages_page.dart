import 'package:flutter/material.dart';
import '../api/api.dart' as api;
import '../utilities/text.dart' as text;

/// A page enabling the user to change between languages.
class LanguagesPage extends StatefulWidget {
  const LanguagesPage({
    super.key, 
    required this.language, 
    required this.callback
  });

  /// User's current language.
  final String language;
  /// Function to call back to to ensure the change in language is reflected
  /// in the nav bar.
  final Function callback;

  @override
  State<LanguagesPage> createState() => _LanguagesPageState();
}

/// The mutable state of the languages page.
class _LanguagesPageState extends State<LanguagesPage> {
  
  /// List of languages to choose from.
  List<String> languages = ["English", "Espanol", "Deutsch", "Italiano"];
  /// Variable to store the language selected from the dropdown menu.
  String currentLanguage = "English";

  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();

    return Scaffold(
      body:
      Column(children: [
        Form(
              key: formKey,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 16.0),
                    child: Text(text.selectLanguage[widget.language]!)
                  ),
                  DropdownButton(
                    value: currentLanguage,
                    icon: const Icon(Icons.keyboard_arrow_down),
                    items: languages
                      .map<DropdownMenuItem<String>>((language) {
                        return DropdownMenuItem<String>(
                          value: language,
                          child: Text(language),
                        );
                      })
                      .toList(),
                    onChanged: (String? newValue) async {
                      setState(() => currentLanguage = newValue!);
                    },
                  )
                ],
              ),
            ),
            ElevatedButton(
              child: Text(text.setLanguage[widget.language]!),
              onPressed: () async {
                formKey.currentState!.save();

                api.NetworkService networkService = 
                  await api.NetworkService.getInstance();
                
                networkService.setLanguage(currentLanguage);

                widget.callback(currentLanguage);
              },
            ),
      ]),
    );
    }
}