import 'package:flutter/material.dart';
import '../../api/api.dart' as api;
import 'prediction_view.dart';
import '../project_dashboard.dart';
import '../../utilities/text.dart' as text;

/// A stateful widget for the project predictions page, which takes the id for 
/// the current project as a required field.
class PredictionsPage extends StatefulWidget 
{
  const PredictionsPage({
    super.key, 
    required this.project, 
    required this.language
  });

  /// The current project being viewed.
  final api.Project project;
  /// User's current language.
  final String language;

  @override
  State<PredictionsPage> createState() => _PredictionsPageState();
}

/// The mutable state of the project predictions page.
class _PredictionsPageState extends State<PredictionsPage> 
{
  /// Tracks whether a job is currently running but has not yet been created.
  bool isJobRunning = false;
  /// Tracks whether a job has failed to be created.
  bool hasJobFailed = false;

  /// Stores the name of the current prediction for display.
  String currentPrediction = "";
  /// Stores the error message to display in the case of an exception being 
  /// thrown.
  String errorMessage = "";

  /// Stores the latest version of the predictions being run.
  List<api.PredictionJob> predictions = [];
  /// Stores the latest version of the current project.
  late api.Project project;

  /// Initialize predictions and project variables when state is first created.
  @override void initState() 
  {
    super.initState();

    predictions = widget.project.predictions;
    project = widget.project;
  }

  /// Attempts to run a prediction job when given a name, description, and ID
  /// for the corresponding job layer.
  Future<void> runJob(
    String jobName, 
    String jobDescription, 
    String layerId
  ) async
  {
    setState(() => currentPrediction = jobName);
    setState(() => isJobRunning = true);

    try 
    {
      await widget.project.runPredictionJob(
        jobName,
        jobDescription,
        layerId,
        null,
        widget.language
      );
    }
    catch (error) {
      print(error);
      setState(() {
        hasJobFailed = true; 
        isJobRunning = false;
        currentPrediction = jobName;
        errorMessage = error.toString();
      });
    }

    setState(() { 
      predictions = widget.project.predictions;
      isJobRunning = false;
      currentPrediction = jobName;
    });
  }

  /// Displays a modal that allows the user to generate a prediction and select
  /// a layer to run the prediction over if assigned data is available to run
  /// predictions on - if not, displays an appropriate message to the user and
  /// takes them back to the predictions page.
  void addPrediction() async
  {
    setState(() => hasJobFailed = false);

    String jobName = "";
    String jobDescription = "";
    String layerId;

    List<api.Layer> layersWithData = [];

    // Find all the layers in the project that currently have data assigned to
    // them and add them to a list for display.
    widget.project.dataAssignments.forEach((layerId, unitAssignment) 
    {
      unitAssignment.forEach((unitId, dataSpecId)
      {
        if (dataSpecId != null)
        {
          api.Layer currentLayer = widget.project.layers.firstWhere((layer) => 
            layer.id == layerId);
          if (!layersWithData.contains(currentLayer))
          {
            layersWithData.add(currentLayer);
          }
        }
      });
    });

    // Check if either the project lacks layers/units or no data has been 
    // assigned to any layers and display appropriate user message.
    if (widget.project.layers.isEmpty || widget.project.units.isEmpty || 
    layersWithData.isEmpty)
    {
      String userDialogue;

      if (widget.project.layers.isEmpty) {
        userDialogue = text.layerPredictions[widget.language]!;
      }
      else if (widget.project.units.isEmpty) {
        userDialogue = text.unitPredictions[widget.language]!;
      }
      else {
        userDialogue = text.assignPredictions[widget.language]!;
      }

      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            scrollable: true,
            content: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(userDialogue)
            ),
            actions: [
              ElevatedButton(
                child: Text(text.predictionsReturn[widget.language]!),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ]
          );
        }
      );
    }

    else {
      final GlobalKey<FormState> formKey = GlobalKey<FormState>();
      final dropdownStateLayer = GlobalKey<FormFieldState>();

      // Set starting layer ID to first layer found with assigned data.
      layerId = layersWithData[0].id;

      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            scrollable: true,
            content: Form(
              key: formKey,
              child: Column(
                children: <Widget>[
                  TextFormField(
                    decoration: InputDecoration(
                      hintText: text.predictionName[widget.language]!
                    ),
                    validator: (String? value) {
                    if (value == null || value.isEmpty) {
                        return text.predictionNameValid[widget.language]!;
                      }
                      return null;
                    },
                    onSaved: (value) {
                      setState(() {
                        jobName = value!;
                      });
                    },
                  ),
                  TextFormField(
                    decoration: InputDecoration(
                      hintText: text.predictionDescription[widget.language]!
                    ),
                    onSaved: (value) {
                      setState(() {
                        jobDescription = value!;
                      });
                    },
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 16.0),
                    child: Text(text.selectLayer[widget.language]!)
                  ),
                  DropdownButtonFormField(
                    key: dropdownStateLayer,
                    initialValue: layerId,
                    icon: const Icon(Icons.keyboard_arrow_down),
                    items: layersWithData
                      .map<DropdownMenuItem<String>>((layer) {
                        return DropdownMenuItem<String>(
                          value: layer.id,
                          child: Text(layer.name)
                        );
                      })
                      .toList(),
                    onChanged: (String? newValue) {
                      setState(() {
                        layerId = newValue!;
                      });
                    },
                  )
                ]
              )
            ),
            actions: [
              ElevatedButton(
                child: Text(text.runJob[widget.language]!),
                onPressed: () async {
                  formKey.currentState!.save();
                  runJob(jobName, jobDescription, layerId);
                  if (context.mounted) Navigator.of(context).pop();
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
  }

  /// Displays a pop-up dialogue box that confirms if the user wants to delete
  /// their prediction, and if so, returns them to the main page.
  void deletePrediction(String predictionJobId) async
  {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          scrollable: true,
          content: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(text.confirmDeletePrediction[widget.language]!)
          ),
          actions: [
            ElevatedButton(
              child: Text(text.confirm[widget.language]!),
              onPressed: () async {
                // Delete the corresponding prediction job.
                await widget.project.deletePredictionJob(predictionJobId);

                if (context.mounted) {
                  setState(() => predictions = widget.project.predictions);
                  Navigator.of(context).pop();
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

  /// Refreshes the current page data by updating the project in accordance with
  /// its latest changes.
  void refreshPredictions() async
  {
    api.ProjectController projectController = 
      await api.ProjectController.getInstance();

    api.Project updatedProject = 
      await projectController.getProjectById(widget.project.id, true);

    setState(() { 
      predictions = updatedProject.predictions;
      project = updatedProject;
    });
  }

  @override
  Widget build(BuildContext context) 
  {
    return Material(child: Column(
      children: [
        Padding(
          padding: EdgeInsetsGeometry.symmetric(
            vertical: 16.0, 
            horizontal: 20.0
          ),
          child: FloatingActionButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute<void>(
              builder:
                (context) => ProjectDashboard(
                  project: project, 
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
              text.predictions[widget.language]!, 
              style: TextTheme.of(context).headlineLarge?.copyWith(
                fontWeight: FontWeight.bold
              )
            )
          ), //Icon
        ), 
        Padding(
          padding: EdgeInsetsGeometry.all(16.0),
          child: FloatingActionButton(
            onPressed: () => addPrediction(),
            child: const Icon(Icons.add)
          )
        ),
        Padding(
          padding: EdgeInsetsGeometry.all(16.0),
          child: FloatingActionButton(
            onPressed: () => refreshPredictions(),
            child: const Icon(Icons.refresh)
          )
        ),
        !isJobRunning
        ?
          Center()
        :
          Padding(
            padding: EdgeInsetsGeometry.symmetric(vertical: 10.0), 
            child: Center(
              child: Text(
                "${text.runningJob[widget.language]!} $currentPrediction - "
                "${text.appearBelow[widget.language]!}"
              )
            )
          ),
        !hasJobFailed
        ?
          Center()
        :
          Padding(
            padding: EdgeInsetsGeometry.symmetric(vertical: 10.0), 
            child: Center(
              child: Text(errorMessage)
            )
          ),
        Center(
          child: Container(
            width: MediaQuery.of(context).size.width, // match the window width
            height: MediaQuery.of(context).size.height - 390,
            margin: const EdgeInsets.symmetric(horizontal: 15.0),
            child:
            predictions.isEmpty
            ?
              Center(child: Text(text.noPredictions[widget.language]!))
            :
              ListView.builder(
                shrinkWrap: true,
                physics: ClampingScrollPhysics(),
                itemCount: predictions.length, 
                itemBuilder: (BuildContext context, int index) {
                  return GestureDetector(
                    onTap: () {
                      if (predictions[index].status == .complete)
                      {
                        Navigator.push(context, MaterialPageRoute<void>(
                          builder: (context) => PredictionView(
                            project: project, 
                            predictionJob: predictions[index],
                            language: widget.language
                          )
                        ));
                      }
                    },
                    child: Card(
                      margin: EdgeInsetsGeometry.only(
                        top: 20.0, 
                        left: 20.0, 
                        right: 20.0
                      ),
                      color: 
                      predictions[index].status == .complete
                      ? Color.fromARGB(255, 206, 253, 200)
                      : Color.fromARGB(255, 232, 237, 242),
                      surfaceTintColor: Color.fromARGB(255, 84, 122, 149),
                      child:Stack(
                        alignment: AlignmentGeometry.bottomRight,
                        children: [
                        Align(
                          alignment: Alignment.topLeft,
                          child:
                       Padding(
                        padding: const .all(10.0),
                        child: SizedBox(
                          height: 176, 
                          child: JobFields(
                            name: predictions[index].name,
                            description: 
                              predictions[index].description,
                            timeCreated: 
                              predictions[index].createdAt
                              .toString(),
                            timeUpdated: 
                              predictions[index].lastUpdated
                              .toString(),
                            status: predictions[index].status,
                            layerName: widget.project.layers.firstWhere(
                              (layer) => layer.id == 
                              predictions[index].layerId).name,
                            language: widget.language
                          ),
                        )
                      ),),
                      Padding(
                            padding: EdgeInsetsGeometry.only(
                              top: 16.0, 
                              left: 20.0, 
                              right: 20.0,
                              bottom: 16.0,
                            ),
                            child: IconButton(
                              icon: Icon(Icons.delete),
                              color: Color.fromARGB(255, 232, 237, 242),
                              style: IconButton.styleFrom(
                                backgroundColor: Color.fromARGB(
                                  255, 84, 122, 149
                                )
                              ),
                              onPressed: () => 
                                deletePrediction(predictions[index].id),
                              )
                          ),
                        ]
                      )
                    )
                  );
                }
              )
            )
          )
        ],
      )
    );
  }
}


/// Widget containing the text-based fields for a job.
class JobFields extends StatelessWidget {
  const JobFields({
    super.key,
    required this.name,
    required this.description,
    required this.status,
    required this.timeCreated,
    required this.timeUpdated,
    required this.layerName,
    required this.language
  });

  /// Name of the job.
  final String name;
  /// Description of the job.
  final String description;
  /// Status of the job.
  final api.JobStatus status;
  /// Time at which the job was created.
  final String timeCreated;
  /// Time at which the job was last updated.
  final String timeUpdated;
  /// Layer over which the job is run.
  final String layerName;

  final String language;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: <Widget>[
        Text(
          name,
          maxLines: 1,
          overflow: .ellipsis,
          style: const TextStyle(fontWeight: .bold, fontSize: 22.0),
        ),
        const Padding(padding: .only(bottom: 2.0)),
        Expanded(
          child: Text(
            description,
            maxLines: 1,
            overflow: .ellipsis,
            style: const TextStyle(
              fontSize: 15.0, 
              color: Color.fromARGB(255, 84, 122, 149)
            ),
          ),
        ),
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: "${text.status[language]!}: ",
                style: TextStyle(
                  fontSize: 15.0, 
                  color: Color.fromARGB(255, 44, 57, 71)
                )
              ),
              WidgetSpan(
                child: Icon(
                  Icons.circle, 
                  size: 16, 
                  color: api.statusColors[status.index]
                ),
              ),
            ],
          ),
        ),
        Text(
          "${text.createdAt[language]!}: $timeCreated",
          maxLines: 1,
          overflow: .ellipsis,
          style: const TextStyle(fontSize: 15.0),
        ),
        Text(
          "${text.lastModified[language]!}: $timeUpdated",
          maxLines: 1,
          overflow: .ellipsis,
          style: const TextStyle(fontSize: 15.0),
        ),
        Text(
          "${text.predictionLayer[language]!} $layerName",
          maxLines: 1,
          overflow: .ellipsis,
          style: const TextStyle(fontSize: 15.0),
        ),
        Text(""),
        Text(""),
      ],
    );
  }
}