import 'package:flutter/material.dart';
import '../utilities/text.dart' as text;

/// List of images of app pages to accompany text for the user guide.
const List<String> helpImages = [
  "Project_Creation.png", "Project_Dashboard.png", "Layer_Creation.png",
  "Unit_Creation.png", "Data_Spec_Page.png", "AirDroid_Modal.png", 
  "AirDroid_Connections.png", "Data_Assignment.png", "Predictions.png",
  "Prediction_Creation.png", "Prediction_Page.png", "Map_View.png"
];

/// A page providing a guide to using the app, documentation, troubleshooting
/// tips, and contact information.
class HelpPage extends StatefulWidget {
  const HelpPage({super.key, required this.language});
  /// User's current language.
  final String language;

  @override
  State<HelpPage> createState() => _HelpPageState();
}

/// The mutable state of the help page.
class _HelpPageState extends State<HelpPage> {

  @override
  Widget build(BuildContext context) {
    return Material(child:ListView(
      children: [
        Padding(
          padding: EdgeInsetsGeometry.symmetric(vertical: 16.0),
          child: Center(
            child: Text(text.help[widget.language]!,
              //dataSpec.fileName, 
              style: TextTheme.of(context).headlineLarge?.copyWith(
                fontWeight: FontWeight.bold
              )
            )
          ), //Icon
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0),
          child: Center(
            child: Text(
              text.howToUse[widget.language]!, 
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold, color: Colors.indigo
              )
            )
          )
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0),
          child: Center(
            child: Text(
              text.projectCreation[widget.language]!, 
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold
              )
            )
          )
        ),
        ListView.builder(
          shrinkWrap: true,
          physics: ClampingScrollPhysics(),
          itemCount: 4, 
          itemBuilder: (BuildContext context, int index) {
            return Card(
              child: SizedBox(
                child: Padding(
                  padding: EdgeInsets.all(20.0),
                  child: 
                    Row(
                        children: [
                          Flexible(
                            child: Image.asset(
                                "assets/${helpImages[index]}",
                                height: 400
                              ),
                            ),
                            Flexible(child:
                            Padding(
                              padding: EdgeInsets.all(20.0),
                              child: 
                              Column(children:[
                                Text(
                                  "${text.step[widget.language]!} ${index + 1}",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold
                                  )
                                ),
                                Text(text.helpText[widget.language]![index]),
                              ]),
                            ),
                          ),
                        ],
                      ),
                  ),
                ),
              );
          }
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0),
          child: Center(
            child: Text(
              text.pxrfDataUpload[widget.language]!, 
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold
              )
            )
          )
        ),
        ListView.builder(
          shrinkWrap: true,
          physics: ClampingScrollPhysics(),
          itemCount: 4, 
          itemBuilder: (BuildContext context, int index) {
            return Card(
              child: SizedBox(
                child: Padding(
                  padding: EdgeInsets.all(20.0),
                  child: 
                    Row(
                        children: [
                          Flexible(
                            child: Image.asset(
                                "assets/${helpImages[index + 4]}",
                                height: 400
                              ),
                            ),
                            Flexible(child:
                            Padding(
                              padding: EdgeInsets.all(20.0),
                              child: 
                              Column(children:[
                                Text(
                                  "${text.step[widget.language]!} ${index + 1}",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold
                                  )
                                ),
                                Text(
                                  text.helpText[widget.language]![index + 4]
                                ),
                              ]),
                            ),
                          ),
                        ],
                      ),
                  ),
                ),
              );
          }
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0),
          child: Center(
            child: Text(
              text.runningPredictions[widget.language]!, 
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold
              )
            )
          )
        ),
        ListView.builder(
          shrinkWrap: true,
          physics: ClampingScrollPhysics(),
          itemCount: 4, 
          itemBuilder: (BuildContext context, int index) {
            return Card(
              child: SizedBox(
                child: Padding(
                  padding: EdgeInsets.all(20.0),
                  child: 
                    Row(
                        children: [
                          Flexible(
                            child: Image.asset(
                                "assets/${helpImages[index + 8]}",
                                height: 400
                              ),
                            ),
                            Flexible(child:
                            Padding(
                              padding: EdgeInsets.all(20.0),
                              child: 
                              Column(children:[
                                Text(
                                  "${text.step[widget.language]!} ${index + 1}",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold
                                  )
                                ),
                                Text(
                                  text.helpText[widget.language]![index + 8]
                                ),
                              ]),
                            ),
                          ),
                        ],
                      ),
                  ),
                ),
              );
          }
        ),
      ]
    ));
  }
} 