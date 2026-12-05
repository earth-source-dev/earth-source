import 'package:flutter/material.dart';
import '../api/api.dart' as api;

/// A page allowing the user to adjust app settings.
class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

/// The mutable state of the settings page.
class _SettingsPageState extends State<SettingsPage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       body:
        ElevatedButton(
              child: const Text("Get Language"),
              onPressed: () async {
                api.NetworkService networkService = 
                  await api.NetworkService.getInstance();
                var language = await networkService.getLanguage();
                print(language);
              },
            ),
    );
    }
}