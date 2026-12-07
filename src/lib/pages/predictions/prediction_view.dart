import 'package:flutter/material.dart';
import '../../mapping/visualizer.dart' as visualizer;
import '../../mapping/heat_palette.dart';
import '../../api/api.dart' as api;
import 'package:coordinate_converter/coordinate_converter.dart' as 
  coord_converter;
import 'predictions_page.dart';
import '../../utilities/text.dart' as text;

/// A stateful widget for the prediction view page, which takes the id for the
/// current project and a prediction job object as required fields.
class PredictionView extends StatefulWidget {
  const PredictionView({
    super.key, 
    required this.project,
    required this.predictionJob,
    required this.language
  });

  /// The current project being viewed.
  final api.Project project;
  /// The prediction job currently being displayed.
  final api.PredictionJob predictionJob;
  /// User's current language.
  final String language;

  @override
  State<PredictionView> createState() => _PredictionViewState();
}

/// The mutable state of the prediction view page.
class _PredictionViewState extends State<PredictionView> {
  /// Variable to store the updated name of the prediction, should the user
  /// change it.
  String changedName = "";
  /// Variable to store the updated description of the prediction, should the 
  /// user change it.
  String changedDescription = "";
  /// 2D list to store prediction data so that it can be accessed without having
  /// to keep accessing the database.
  List<List<double>> predictionData = [];
  /// Lowest threshold probability to display on the map.
  double probabilityThreshold = 0.5;

  /// Displays a pop-up dialogue box that allows the user to set a new name for
  /// the prediction job and changes the name of the job within the appropriate
  /// project.
  void renameJob()
  {
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();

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
                      labelText: text.newName[widget.language]!,
                    ),
                    validator: (String? value) {
                      if (value == null || value.isEmpty) {
                        return text.newNameValid[widget.language]!;
                      }
                      return null;
                    },
                    onSaved: (value) async {
                      // Change the name of the corresponding prediction 
                      // job.
                      await widget.project.setPredictionJobMetadata(
                        widget.predictionJob.id,
                        name: value!,
                      );

                      setState(() {
                        changedName = value;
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
              onPressed: () {
                formKey.currentState!.save();
                setState(() {
                  widget.predictionJob.name = changedName;
                });
                Navigator.of(context).pop();
              },
            ),
          ]
        );
      }
    );
  }

  /// Displays a pop-up dialogue box that allows the user to set a new 
  /// description for the prediction job and changes the description for the job
  /// within the appropriate project.
  void changeDescription()
  {
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();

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
                      // Change the description of the corresponding 
                      // prediction job.
                      await widget.project.setPredictionJobMetadata(
                        widget.predictionJob.id,
                        description: value!,
                      );

                      setState(() {
                        changedDescription = value;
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
              onPressed: () {
                formKey.currentState!.save();
                setState(() {
                  widget.predictionJob.description = changedDescription;
                });
                Navigator.of(context).pop();
              },
            ),
          ]
        );
      }
    );
  }

  /// Loads both the image and the prediction results for display on the 
  /// prediction view page.
  Future<(List<coord_converter.UTMCoordinates>, List<double>, String)> 
    loadPredictionData() async
  {
    List<coord_converter.UTMCoordinates> predictionPoints = [];
    List<double> predictionValues = [];

    final List<List<double>> results;

    if (predictionData.isEmpty) {
      results = await widget.predictionJob.getResults(
        widget.project.id
      );
      setState(() => predictionData = results);
    }
    else {
      results = predictionData;
    }

    final String imageContents = await widget.project
      .getLayerImage(widget.predictionJob.layerId);

    if (results.isNotEmpty) {
      for (var i = 0; i < results.length; i++) {
        coord_converter.UTMCoordinates coords = coord_converter.UTMCoordinates(
          x: results[i][0], 
          y: results[i][1], 
          zoneNumber: widget.project.utmZone,
          isSouthernHemisphere: widget.project.isSouthernHemisphere
        );
        predictionPoints.add(coords);
        predictionValues.add(results[i][2]);
      }
    }

    return (predictionPoints, predictionValues, imageContents);
  }

  /// Callback function which is called when the status of a prediction job 
  /// changes and sets the state of the page using the new status.
  void callback(api.JobStatus status) async {
    final jobIndex = widget.project.predictions.indexWhere(
      (prediction) => prediction.id == widget.predictionJob.id);
    widget.project.predictions[jobIndex].setStatus(status);

    setState(() {
      widget.predictionJob.setStatus(status);
    });
  }

  /// Returns a formatted string containing all the assignments for a layer for
  /// display.
  String formatAssignments()
  {
    String assignments = "";
    
    widget.project.dataAssignments[widget.predictionJob.layerId]!.forEach(
      (unitId, dataId) {
      
      int unitIndex = 
        widget.project.units.indexWhere((unit) => unit.id == unitId);
      
      // If data has been assigned to the current unit, add it to the 
      // assignments string.
      if (dataId != null && unitIndex != -1)
      {
        api.DataSpec dataSpec = 
        widget.project.pxrfData.firstWhere((dataSpec) => dataSpec.id == dataId);
        assignments += "${widget.project.units[unitIndex].name} -"
        " ${dataSpec.fileName},";
      }
    }); 

    return assignments.substring(0, assignments.length - 1);
  }

  /// Allows the user to set the value of the probability threshold displayed
  /// for this current prediction. Additionally, validates the threshold by
  /// checking that it's both a numerical value and falls within the bounds of 
  /// 0 (inclusive) and 1 (exclusive).
  void setThreshold()
  {
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();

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
                    initialValue: probabilityThreshold.toString(),
                    decoration: InputDecoration(
                      labelText: text.probabilityThreshold[widget.language]!,
                    ),
                    validator: (String? value) {
                      if (double.tryParse(value!) == null) {
                        return text.thresholdValid[widget.language]!;
                      }
                      else if (
                        double.parse(value) >= 1 || double.parse(value) < 0
                      ) {
                        return text.thresholdRange[widget.language]!;
                      }
                      return null;
                    },
                    onSaved: (value) {
                      setState(() {
                          probabilityThreshold = double.parse(value!);
                      });
                    },
                  )
                ]
              )
            )
          ),
          actions: [
            ElevatedButton(
              child: Text(text.setThreshold[widget.language]!),
              onPressed: () {
                final isValid = formKey.currentState!.validate();
                if (isValid) {
                  formKey.currentState!.save();
                  Navigator.of(context).pop();
                }
                else {
                  return;
                }
              }
            ),
          ],
        );
      }
    );
  }

  @override
  Widget build(BuildContext context) {
    String assignments = formatAssignments();
    double thresholdInterval = (1 - probabilityThreshold) / 5;

    return DefaultTabController(
        length: 2,
        child: Scaffold(
          body: ListView(
            children: [
              Padding(
                padding: EdgeInsetsGeometry.all(5.0),
                child: FloatingActionButton(
                  onPressed: () => Navigator.push(context, MaterialPageRoute<void>(
                    builder: (context) => PredictionsPage(
                      project: widget.project, 
                      language: widget.language
                    ),
                  )),
                  child: const Icon(Icons.arrow_circle_left)
                )
              ),
              Padding(
                padding: EdgeInsetsGeometry.symmetric(vertical: 16.0),
                child: Center(
                  child: Text(
                    widget.predictionJob.name, 
                    style: TextTheme.of(context).headlineLarge?.copyWith(
                      fontWeight: FontWeight.bold
                    )
                  )
                ),
              ), 
              Row(
                children: [
                  Padding(
                    padding: EdgeInsetsGeometry.symmetric(
                      vertical: 5.0, 
                      horizontal: 20.0
                    ),
                    child: SizedBox(
                      height: 50.0,
                      width: (MediaQuery.of(context).size.width - 80) * 0.33,
                      child: FloatingActionButton(
                        tooltip: text.changeName[widget.language]!,
                        backgroundColor: Color.fromARGB(255, 84, 122, 149),
                        foregroundColor: Color.fromARGB(255, 44, 57, 71),
                        onPressed: renameJob,
                        child: ButtonContent(
                          icon: Icons.abc, 
                          text: text.changeName[widget.language]!
                        ),
                      )
                    )
                  ),
                  Padding(
                    padding: EdgeInsetsGeometry.symmetric(
                      vertical: 5.0
                    ),
                    child: SizedBox(
                      height: 50.0,
                      width: (MediaQuery.of(context).size.width - 80) * 0.33,
                      child: FloatingActionButton(
                        tooltip: text.changeDescription[widget.language]!,
                        foregroundColor: Color.fromARGB(255, 44, 57, 71),
                        backgroundColor: Color.fromARGB(255, 84, 122, 149),
                        onPressed: changeDescription,
                        child: ButtonContent(
                          icon: Icons.edit, 
                          text: text.changeDescription[widget.language]!
                        ),
                      )
                    )
                  ),
                  Padding(
                    padding: EdgeInsetsGeometry.symmetric(
                      vertical: 5.0, 
                      horizontal: 20.0
                    ),
                    child: SizedBox(
                      height: 50.0,
                      width: (MediaQuery.of(context).size.width - 80) * 0.33,
                      child: FloatingActionButton(
                        tooltip: text.setThreshold[widget.language]!,
                        foregroundColor: Color.fromARGB(255, 44, 57, 71),
                        backgroundColor: Color.fromARGB(255, 84, 122, 149),
                        onPressed: setThreshold,
                        child: ButtonContent(
                          icon: Icons.adjust, 
                          text: text.setThreshold[widget.language]!
                        ),
                      )
                    )
                  ),
                ]
              ),
              Padding(
                padding: EdgeInsetsGeometry.only(
                  left: 20.0, 
                  right: 20.0, 
                  top: 20.0
                ),
                child: Center(
                  child: Text(
                    widget.predictionJob.description,
                    style: TextStyle(fontSize: 15)
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsGeometry.symmetric(
                  vertical: 5.0, 
                  horizontal: 20.0
                ),
                child: Center(child: RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: "${text.status[widget.language]!}: ",
                        style: TextStyle(
                          fontSize: 15.0, 
                          color: Color.fromARGB(255, 44, 57, 71),
                          fontWeight: FontWeight.bold,
                        )
                      ),
                      WidgetSpan(
                        child: Icon(
                          Icons.circle, 
                          size: 16, 
                          color: api.statusColors[
                            widget.predictionJob.status.index
                          ]
                        ),
                      ),
                      TextSpan(
                        text: 
                        " ${text.statusList[widget.language]![widget.predictionJob.status.index]}",
                        style: TextStyle(
                          fontSize: 15.0, 
                          color: Color.fromARGB(255, 44, 57, 71)
                        )
                      ),
                    ],
                  ),
                )),
              ),
              Padding(
                padding: EdgeInsetsGeometry.only(
                  left: 20.0, 
                  right: 20.0, 
                  bottom: 5.0
                ),
                child: Center(
                  child: RichText(
                    text: TextSpan(
                      style: TextStyle(
                        fontSize: 15, 
                        color: Color.fromARGB(255, 44, 57, 71)
                      ),
                      children: <TextSpan>[
                        TextSpan(
                          text: text.assignedData[widget.language]!,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        TextSpan(text: assignments),
                      ]
                    )
                  )
                )
              ),
              Padding(
                padding: EdgeInsetsGeometry.only(
                  left: 20.0, 
                  right: 20.0
                ),
                child: Center(
                  child: RichText(
                    text: TextSpan(
                      style: TextStyle(
                        fontSize: 15, 
                        color: Color.fromARGB(255, 44, 57, 71)
                      ),
                      children: <TextSpan>[
                        TextSpan(
                          text: text.threshold[widget.language]!,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        TextSpan(text: probabilityThreshold.toString()),
                      ]
                    )
                  )
                )
              ),
              Padding(
                padding: EdgeInsetsGeometry.only(
                  left: 20.0, 
                  right: 20.0, 
                  top: 5.0
                ),
                child: Center(
                  child: Text(
                    text.heatmapRange[widget.language]!,
                    style: TextStyle(fontSize: 15, fontWeight: .bold),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsGeometry.only(
                  left: 20.0, 
                  right: 20.0, 
                  top: 5.0
                ),
                child: Center(child: RichText(
                  text: TextSpan(
                    children: [
                      WidgetSpan(
                        child: Icon(
                          Icons.square, 
                          size: 16, 
                          color: HeatPalette.soilColors[1]
                        ),
                      ),
                      TextSpan(
                        text: 
                        " - $probabilityThreshold ${text.to[widget.language]!} "
                        "${(probabilityThreshold + thresholdInterval).toStringAsFixed(2)}",
                        style: TextStyle(
                          fontSize: 15.0, 
                          color: Color.fromARGB(255, 44, 57, 71)
                        )
                      )
                    ]
                  )
                ))
              ),
              Padding(
                padding: EdgeInsetsGeometry.only(
                  left: 20.0, 
                  right: 20.0, 
                  top: 5.0
                ),
                child: Center(child: RichText(
                  text: TextSpan(
                    children: [
                      WidgetSpan(
                        child: Icon(
                          Icons.square, 
                          size: 16, 
                          color: HeatPalette.soilColors[2]
                        ),
                      ),
                      TextSpan(
                        text: 
                        " - ${(probabilityThreshold + thresholdInterval).toStringAsFixed(2)}"
                        " ${text.to[widget.language]!} "
                        "${(probabilityThreshold + thresholdInterval * 2).toStringAsFixed(2)}",
                        style: TextStyle(
                          fontSize: 15.0, 
                          color: Color.fromARGB(255, 44, 57, 71)
                        )
                      )
                    ]
                  )
                ))
              ),
              Padding(
                padding: EdgeInsetsGeometry.only(
                  left: 20.0, 
                  right: 20.0, 
                  top: 5.0
                ),
                child: Center(child: RichText(
                  text: TextSpan(
                    children: [
                      WidgetSpan(
                        child: Icon(
                          Icons.square, 
                          size: 16, 
                          color: HeatPalette.soilColors[3]
                        ),
                      ),
                      TextSpan(
                        text: 
                        " - ${(probabilityThreshold + thresholdInterval * 2).toStringAsFixed(2)}"
                        " ${text.to[widget.language]!} "
                        "${(probabilityThreshold + thresholdInterval * 3).toStringAsFixed(2)}",
                        style: TextStyle(
                          fontSize: 15.0, 
                          color: Color.fromARGB(255, 44, 57, 71)
                        )
                      )
                    ]
                  )
                ))
              ),
              Padding(
                padding: EdgeInsetsGeometry.only(
                  left: 20.0, 
                  right: 20.0, 
                  top: 5.0
                ),
                child: Center(child: RichText(
                  text: TextSpan(
                    children: [
                      WidgetSpan(
                        child: Icon(
                          Icons.square, 
                          size: 16, 
                          color: HeatPalette.soilColors[4]
                        ),
                      ),
                      TextSpan(
                        text: 
                        " - ${(probabilityThreshold + thresholdInterval * 3).toStringAsFixed(2)}"
                        " ${text.to[widget.language]!} "
                        "${(probabilityThreshold + thresholdInterval * 4).toStringAsFixed(2)}",
                        style: TextStyle(
                          fontSize: 15.0, 
                          color: Color.fromARGB(255, 44, 57, 71)
                        )
                      )
                    ]
                  )
                ))
              ),
              Padding(
                padding: EdgeInsetsGeometry.only(
                  left: 20.0, 
                  right: 20.0, 
                  top: 5.0
                ),
                child: Center(child: RichText(
                  text: TextSpan(
                    children: [
                      WidgetSpan(
                        child: Icon(
                          Icons.square, 
                          size: 16, 
                          color: HeatPalette.soilColors[5]
                        ),
                      ),
                      TextSpan(
                        text: 
                        " - ${(probabilityThreshold + thresholdInterval * 4).toStringAsFixed(2)}"
                        " ${text.to[widget.language]!} 1.00",
                        style: TextStyle(
                          fontSize: 15.0, 
                          color: Color.fromARGB(255, 44, 57, 71)
                        )
                      )
                    ]
                  )
                ))
              ),
              TabBar(
                tabs: [
                  Tab(text: text.mapView[widget.language]!),
                  Tab(text: text.textView[widget.language]!),
                ],
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.75,
                child: TabBarView(
                  children: [
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.75,
                      child: FutureBuilder(
                        future: loadPredictionData(),
                        builder: (
                          BuildContext ctx, 
                          AsyncSnapshot<(
                            List<coord_converter.UTMCoordinates>, 
                            List<double>, 
                            String
                          )> snapshot
                        ) 
                        => !snapshot.hasData
                          ? Center(child: Text(
                            text.errorPredictions[widget.language]!
                          ))
                          : snapshot.data!.$1.isEmpty 
                            ? Center(child: Text(
                              text.noPredictions[widget.language]!
                            ))
                            :
                              visualizer.Visualizer(
                                predictionCoords: snapshot.data!.$1,
                                predictionValues: snapshot.data!.$2, 
                                imageFile: snapshot.data!.$3,
                                corners: widget.project.corners,
                                threshold: probabilityThreshold
                              )
                      ),
                    ),
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.75,
                      child: FutureBuilder(
                        future: loadPredictionData(),
                        builder: (
                          BuildContext ctx, 
                          AsyncSnapshot<(
                            List<coord_converter.UTMCoordinates>, 
                            List<double>, 
                            String
                          )> snapshot
                        ) 
                        => !snapshot.hasData
                          ? Center(child: Text(
                            text.errorPredictions[widget.language]!
                          ))
                          : snapshot.data!.$1.isEmpty 
                            ? Center(child: Text(
                              text.noPredictions[widget.language]!
                            ))
                            : 
                              visualizer.TextDisplay(
                                predictionCoords: snapshot.data!.$1, 
                                predictionValues: snapshot.data!.$2,  
                                threshold: probabilityThreshold,
                                language: widget.language
                              )
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
  }
}


/// The content of a button, containing an icon and text phrase aligned on a 
/// row.
class ButtonContent extends StatelessWidget
{
  const ButtonContent({super.key, required this.icon, required this.text});

  /// The icon contained by the button.
  final IconData icon;
  /// The text contained by the button.
  final String text;

  @override
  Widget build(BuildContext context) 
  {
    return Padding(
      padding: const .symmetric(vertical: 10.0),
      child: SizedBox(
        height: 50,
        child: Row(
          crossAxisAlignment: .start,
          children: <Widget>[
            Padding(
                padding: const .fromLTRB(20.0, 0.0, 2.0, 25.0),
                child: Center(child: Icon(icon, size: 30))),
            Expanded(
              child: Padding(
                padding: const .fromLTRB(20.0, 0.0, 2.0, 0.0),
                child: Center(child: Text(
                  text, 
                  style: TextTheme.of(context).bodyLarge?.copyWith(
                    fontWeight: FontWeight.bold, 
                    color: Color.fromARGB(255, 194, 165, 109)
                  )
                )),
              ),
            ),
          ],
        ),
      ),
    );
  }
}