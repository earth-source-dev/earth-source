import 'package:archaeo_sight_2/pages/login_page.dart';
import 'package:flutter/material.dart';
import '../api/api.dart' as api;
import '../utilities/text.dart' as text;

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key, required this.language});
  /// User's current language.
  final String language;

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(children: [
        Padding(
          padding: EdgeInsetsGeometry.symmetric(vertical: 16.0),
          child: Center(
            child: Text(text.settings[widget.language]!,
              //dataSpec.fileName, 
              style: TextTheme.of(context).headlineLarge?.copyWith(
                fontWeight: FontWeight.bold
              )
            )
          ), //Icon
        ),
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: ElevatedButton(
            onPressed: () async {
              final networkService = await api.NetworkService.getInstance();
              await networkService.logout();

              if (!context.mounted) return;
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute<void>(builder: (context) => LoginPage()),
                (Route<dynamic> route) => false, // remove all previous routes
              );
            },
            child: Padding(
              padding: EdgeInsetsGeometry.symmetric(vertical: 5.0),
              child: Text(text.logout[widget.language]!),
            ),
          )
        )
      ]),
    );
  }
}