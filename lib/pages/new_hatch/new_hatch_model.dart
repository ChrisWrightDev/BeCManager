import '/backend/backend.dart';
import '/components/task_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'new_hatch_widget.dart' show NewHatchWidget;
import 'package:flutter/material.dart';

class NewHatchModel extends FlutterFlowModel<NewHatchWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  DateTime? datePicked;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  MatedPairsRecord? matedPairDoc;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  ProjectsRecord? projectDocument;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  PhasesRecord? lastPhase;
  // Model for TaskBar component.
  late TaskBarModel taskBarModel;

  @override
  void initState(BuildContext context) {
    taskBarModel = createModel(context, () => TaskBarModel());
  }

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();

    taskBarModel.dispose();
  }
}
