import 'package:flutter/material.dart';
import '../api/api.dart' as api;
import 'home_page.dart';
import '../utilities/text.dart' as text;

/// A stateful widget for the project settings page, with a given project id
/// as a required field.
class ProjectSettings extends StatefulWidget
{
  /// Id of the current project.
  final api.Project project;
  /// User's current language.
  final String language; 

  const ProjectSettings({
    super.key, 
    required this.project, 
    required this.language
  });

  @override
  State<ProjectSettings> createState() => _ProjectSettingsState();
}

/// The mutable state of the project settings page.
class _ProjectSettingsState extends State<ProjectSettings> 
{
  /// Displays a pop-up dialogue box that confirms if the user wants to delete
  /// the current project, and if so, returns them to the projects page.
  void deleteProject() async
  {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          scrollable: true,
          content: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(text.deleteConfirm[widget.language]!)
          ),
          actions: [
            ElevatedButton(
              child: Text(text.confirm[widget.language]!),
              onPressed: () async {
                final projectController = 
                  await api.ProjectController.getInstance();

                await projectController.deleteProject(widget.project.id);
                if (context.mounted)
                {
                  Navigator.push(context, MaterialPageRoute<void>(
                    builder: (context) => HomePage(language: widget.language),
                    ),
                  );
                }
              },
            ),
            ElevatedButton(
              child: Text(text.cancel[widget.language]!),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ]
        );
      }
    );
  }

  /// Displays a pop-up dialogue box that allows the user to set a new 
  /// description for the project.
  void changeDescription()
  {
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();

    String projectDescription = "";

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          scrollable: true,
          content: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  TextFormField(
                    decoration: InputDecoration(
                      labelText: text.newDescription[widget.language]!,
                    ),
                    validator: (String? value) {
                      if (value == null || value.isEmpty) {
                        return text.newDescriptionValid[widget.language]!;
                      }
                      return null;
                    },
                    onSaved: (value) async {
                      setState(() {
                        projectDescription = value!;
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
          actions: [
            ElevatedButton(
              child: Text(text.submit[widget.language]!),
              onPressed: () async {
                formKey.currentState!.save();
                await widget.project.setDescription(projectDescription);

                if (!context.mounted) return;
                Navigator.of(context).pop();
              },
            ),
          ]
        );
      }
    );
  }

  @override
  Widget build(BuildContext context) 
  {
    return Material(child: ListView(
      children: [
        Padding(
          padding: EdgeInsetsGeometry.symmetric(vertical: 16.0),
          child: FloatingActionButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Icon(Icons.arrow_circle_left)
          )
        ),
        Padding(
          padding: EdgeInsetsGeometry.symmetric(vertical: 16.0),
          child: Center(
            child: Text(
              text.projectSettings[widget.language]!,
              style: TextTheme.of(context).headlineLarge?.copyWith(
                fontWeight: FontWeight.bold, 
                color: Colors.indigo
              )
            )
          ),
        ),
        Padding(
          padding: EdgeInsetsGeometry.symmetric(vertical: 16.0),
          child: FloatingActionButton(
            onPressed: changeDescription,
            child: Text(text.changeProjectDescription[widget.language]!)
          )
        ), 
        Padding(
          padding: EdgeInsetsGeometry.symmetric(vertical: 16.0),
          child: FloatingActionButton(
            onPressed: deleteProject,
            child: Text(text.deleteProject[widget.language]!)
          )
        ), 
      ]
    ));
  }
}