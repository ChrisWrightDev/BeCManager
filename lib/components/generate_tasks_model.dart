import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'generate_tasks_widget.dart' show GenerateTasksWidget;
import 'package:flutter/material.dart';

class GenerateTasksModel extends FlutterFlowModel<GenerateTasksWidget> {
  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<ProjectsRecord>? activeProjects;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  PhasesRecord? currentPhaseDoc;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
