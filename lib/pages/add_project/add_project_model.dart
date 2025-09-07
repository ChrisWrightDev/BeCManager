import '/components/task_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'add_project_widget.dart' show AddProjectWidget;
import 'package:flutter/material.dart';

class AddProjectModel extends FlutterFlowModel<AddProjectWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for TaskBar component.
  late TaskBarModel taskBarModel;

  @override
  void initState(BuildContext context) {
    taskBarModel = createModel(context, () => TaskBarModel());
  }

  @override
  void dispose() {
    taskBarModel.dispose();
  }
}
