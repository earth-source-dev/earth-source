import 'package:flutter/material.dart';
import '../api/api.dart' as api;

/// A page enabling the user to change between languages.
class LanguagesPage extends StatefulWidget {
  const LanguagesPage({super.key, required this.language});

  final String language;

  @override
  State<LanguagesPage> createState() => _LanguagesPageState();
}

/// The mutable state of the languages page.
class _LanguagesPageState extends State<LanguagesPage> {

  List<String> languages = ["English", "Espanol"];

  String currentLanguage = "English";

  bool languageChanged = false;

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
                    child: Text("Select language:")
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
              child: const Text("Set Language"),
              onPressed: () async {
                formKey.currentState!.save();

                api.NetworkService networkService = 
                  await api.NetworkService.getInstance();
                
                networkService.setLanguage(currentLanguage!);
              },
            ),
      ]),
    );
    }
}