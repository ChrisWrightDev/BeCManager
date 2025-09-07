import '/components/generate_tasks_widget.dart';
import '/components/task_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'to_do_list_widget.dart' show ToDoListWidget;
import 'package:flutter/material.dart';

class ToDoListModel extends FlutterFlowModel<ToDoListWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for GenerateTasks component.
  late GenerateTasksModel generateTasksModel;
  // Model for TaskBar component.
  late TaskBarModel taskBarModel;

  @override
  void initState(BuildContext context) {
    generateTasksModel = createModel(context, () => GenerateTasksModel());
    taskBarModel = createModel(context, () => TaskBarModel());
  }

  @override
  void dispose() {
    generateTasksModel.dispose();
    taskBarModel.dispose();
  }
}
