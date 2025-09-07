import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'generate_tasks_model.dart';
export 'generate_tasks_model.dart';

class GenerateTasksWidget extends StatefulWidget {
  const GenerateTasksWidget({super.key});

  @override
  State<GenerateTasksWidget> createState() => _GenerateTasksWidgetState();
}

class _GenerateTasksWidgetState extends State<GenerateTasksWidget> {
  late GenerateTasksModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => GenerateTasksModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Container(
      decoration: BoxDecoration(),
      child: FFButtonWidget(
        onPressed: () async {
          _model.activeProjects = await queryProjectsRecordOnce(
            queryBuilder: (projectsRecord) => projectsRecord.where(
              'completed',
              isEqualTo: false,
            ),
          );
          for (int loop1Index = 0;
              loop1Index < _model.activeProjects!.length;
              loop1Index++) {
            final currentLoop1Item = _model.activeProjects![loop1Index];
            if (currentLoop1Item.currentPhase != null ? true : false) {
              _model.currentPhaseDoc = await PhasesRecord.getDocumentOnce(
                  currentLoop1Item.currentPhase!);
              for (int loop2Index = 0;
                  loop2Index < _model.currentPhaseDoc!.tasks.length;
                  loop2Index++) {
                final currentLoop2Item =
                    _model.currentPhaseDoc!.tasks[loop2Index];
                if (currentLoop2Item.frequency.timeUnit == 'Day') {
                  if (currentLoop2Item.frequency.numberOfTimeUnits == 1) {
                    FFAppState().loopcount = 0;
                    safeSetState(() {});
                    while (FFAppState().loopcount <
                        currentLoop2Item.frequency.cycles) {
                      if (currentLoop2Item.frequency.cycles == 1) {
                        FFAppState().selectedDateTime =
                            functions.getDateTime(12);
                      } else {
                        if (currentLoop2Item.frequency.cycles == 2) {
                          if (FFAppState().loopcount == 0) {
                            FFAppState().selectedDateTime =
                                functions.getDateTime(8);
                          } else {
                            FFAppState().selectedDateTime =
                                functions.getDateTime(20);
                          }
                        } else {
                          if (currentLoop2Item.frequency.cycles == 3) {
                            if (FFAppState().loopcount == 0) {
                              FFAppState().selectedDateTime =
                                  functions.getDateTime(8);
                            } else {
                              if (FFAppState().loopcount == 1) {
                                FFAppState().selectedDateTime =
                                    functions.getDateTime(14);
                              } else {
                                FFAppState().selectedDateTime =
                                    functions.getDateTime(20);
                              }
                            }
                          } else {
                            if (FFAppState().loopcount == 0) {
                              FFAppState().selectedDateTime =
                                  functions.getDateTime(8);
                            } else {
                              if (FFAppState().loopcount == 1) {
                                FFAppState().selectedDateTime =
                                    functions.getDateTime(12);
                              } else {
                                if (FFAppState().loopcount == 2) {
                                  FFAppState().selectedDateTime =
                                      functions.getDateTime(16);
                                } else {
                                  FFAppState().selectedDateTime =
                                      functions.getDateTime(20);
                                }
                              }
                            }
                          }
                        }
                      }

                      await TasksRecord.collection
                          .doc()
                          .set(createTasksRecordData(
                            title: currentLoop2Item.title,
                            details: currentLoop2Item.details,
                            phaseRef: _model.currentPhaseDoc?.reference,
                            isComplete: false,
                            excludeFromDailies:
                                currentLoop2Item.excludeFromDailies,
                            timeSensitive:
                                (currentLoop2Item.timeSensitive != null) &&
                                    currentLoop2Item.timeSensitive,
                            dueBy: FFAppState().selectedDateTime,
                          ));
                      await showDialog(
                        context: context,
                        builder: (alertDialogContext) {
                          return AlertDialog(
                            title: Text('post save'),
                            content: Text(
                                'Loop #${FFAppState().loopcount.toString()}'),
                            actions: [
                              TextButton(
                                onPressed: () =>
                                    Navigator.pop(alertDialogContext),
                                child: Text('Ok'),
                              ),
                            ],
                          );
                        },
                      );
                      FFAppState().loopcount = FFAppState().loopcount + 1;
                    }
                  } else {
                    await showDialog(
                      context: context,
                      builder: (alertDialogContext) {
                        return AlertDialog(
                          title: Text('Number of units'),
                          content: Text('not 1'),
                          actions: [
                            TextButton(
                              onPressed: () =>
                                  Navigator.pop(alertDialogContext),
                              child: Text('Ok'),
                            ),
                          ],
                        );
                      },
                    );
                  }
                } else {
                  await showDialog(
                    context: context,
                    builder: (alertDialogContext) {
                      return AlertDialog(
                        title: Text('Day test Failed'),
                        content: Text('time uhnit is not day'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(alertDialogContext),
                            child: Text('Ok'),
                          ),
                        ],
                      );
                    },
                  );
                }
              }
            } else {
              await showDialog(
                context: context,
                builder: (alertDialogContext) {
                  return AlertDialog(
                    title: Text('False value'),
                    content: Text('Project doesn\'t have a current phase'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(alertDialogContext),
                        child: Text('Ok'),
                      ),
                    ],
                  );
                },
              );
            }
          }

          safeSetState(() {});
        },
        text: 'Generate Today\'s Tasks',
        options: FFButtonOptions(
          height: 40.0,
          padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
          iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
          color: FlutterFlowTheme.of(context).primary,
          textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                font: GoogleFonts.inter(
                  fontWeight:
                      FlutterFlowTheme.of(context).titleSmall.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                ),
                color: Colors.white,
                letterSpacing: 0.0,
                fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
              ),
          elevation: 0.0,
          borderRadius: BorderRadius.circular(8.0),
        ),
      ),
    );
  }
}
