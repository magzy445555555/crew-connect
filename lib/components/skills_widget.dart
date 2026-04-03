import '/backend/schema/enums/enums.dart';
import '/flutter_flow/flutter_flow_radio_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'package:flutter/material.dart';
import 'skills_model.dart';
export 'skills_model.dart';

class SkillsWidget extends StatefulWidget {
  const SkillsWidget({
    super.key,
    this.action,
  });

  final Future Function(int choices)? action;

  @override
  State<SkillsWidget> createState() => _SkillsWidgetState();
}

class _SkillsWidgetState extends State<SkillsWidget> {
  late SkillsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SkillsModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      elevation: 3.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18.0),
      ),
      child: Container(
        width: 352.8,
        height: 281.4,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).primary,
          borderRadius: BorderRadius.circular(18.0),
          border: Border.all(
            color: FlutterFlowTheme.of(context).chatBubbleBlue,
            width: 3.0,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Padding(
              padding: EdgeInsets.all(10.0),
              child: Text(
                'What\'s your skill level?',
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      fontFamily: 'lato',
                      fontSize: 26.0,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
            FlutterFlowRadioButton(
              options: [
                Skill.curious.name,
                Skill.beginner.name,
                Skill.intermediate.name,
                Skill.experienced.name,
                Skill.master.name
              ].toList(),
              onChanged: (val) async {
                safeSetState(() {});
                _model.choice = _model.radioButtonValue == Skill.curious.name
                    ? 1
                    : (_model.radioButtonValue == Skill.beginner.name
                        ? 2
                        : (_model.radioButtonValue == Skill.intermediate.name
                            ? 3
                            : (_model.radioButtonValue == Skill.experienced.name
                                ? 4
                                : 5)));
                safeSetState(() {});
                await widget.action?.call(
                  _model.radioButtonValue == Skill.curious.name
                      ? 1
                      : (_model.radioButtonValue == Skill.beginner.name
                          ? 2
                          : (_model.radioButtonValue == Skill.intermediate.name
                              ? 3
                              : (_model.radioButtonValue ==
                                      Skill.experienced.name
                                  ? 4
                                  : 5))),
                );
              },
              controller: _model.radioButtonValueController ??=
                  FormFieldController<String>(null),
              optionHeight: 40.0,
              optionWidth: 220.0,
              textStyle: FlutterFlowTheme.of(context).titleMedium.override(
                    fontFamily: 'Rubik',
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.w600,
                  ),
              selectedTextStyle:
                  FlutterFlowTheme.of(context).titleMedium.override(
                        fontFamily: 'Rubik',
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w600,
                      ),
              buttonPosition: RadioButtonPosition.left,
              direction: Axis.vertical,
              radioButtonColor: FlutterFlowTheme.of(context).secondary,
              inactiveRadioButtonColor:
                  FlutterFlowTheme.of(context).primaryText,
              toggleable: false,
              horizontalAlignment: WrapAlignment.start,
              verticalAlignment: WrapCrossAlignment.start,
            ),
          ],
        ),
      ),
    );
  }
}
