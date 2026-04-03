import '/backend/backend.dart';
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'showskill_model.dart';
export 'showskill_model.dart';

class ShowskillWidget extends StatefulWidget {
  const ShowskillWidget({
    super.key,
    required this.interst,
    required this.user,
    this.action,
  });

  final Interests? interst;
  final DocumentReference? user;
  final Future Function(bool show)? action;

  @override
  State<ShowskillWidget> createState() => _ShowskillWidgetState();
}

class _ShowskillWidgetState extends State<ShowskillWidget> {
  late ShowskillModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ShowskillModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<InterestskilllevelRecord>>(
      stream: queryInterestskilllevelRecord(
        queryBuilder: (interestskilllevelRecord) => interestskilllevelRecord
            .where(
              'interest',
              isEqualTo: widget.interst?.serialize(),
            )
            .where(
              'user',
              isEqualTo: widget.user,
            ),
        singleRecord: true,
      ),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Center(
            child: SizedBox(
              width: 25.0,
              height: 25.0,
              child: SpinKitCircle(
                color: FlutterFlowTheme.of(context).secondaryText,
                size: 25.0,
              ),
            ),
          );
        }
        List<InterestskilllevelRecord> containerInterestskilllevelRecordList =
            snapshot.data!;
        // Return an empty Container when the item does not exist.
        if (snapshot.data!.isEmpty) {
          return Container();
        }
        final containerInterestskilllevelRecord =
            containerInterestskilllevelRecordList.isNotEmpty
                ? containerInterestskilllevelRecordList.first
                : null;

        return InkWell(
          splashColor: Colors.transparent,
          focusColor: Colors.transparent,
          hoverColor: Colors.transparent,
          highlightColor: Colors.transparent,
          onTap: () async {
            await widget.action?.call(
              true,
            );
          },
          child: Container(
            width: 299.17,
            height: 100.0,
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  blurRadius: 4.0,
                  color: FlutterFlowTheme.of(context).tertiary,
                  offset: Offset(
                    0.0,
                    2.0,
                  ),
                )
              ],
              gradient: LinearGradient(
                colors: [
                  FlutterFlowTheme.of(context).primary,
                  FlutterFlowTheme.of(context).secondary
                ],
                stops: [0.0, 1.0],
                begin: AlignmentDirectional(0.0, -1.0),
                end: AlignmentDirectional(0, 1.0),
              ),
              border: Border.all(
                color: FlutterFlowTheme.of(context).chatBubbleBlue,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  valueOrDefault<String>(
                    containerInterestskilllevelRecord?.interest?.name,
                    '-',
                  ),
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                    fontFamily: 'goldman',
                    color: FlutterFlowTheme.of(context).primaryText,
                    fontSize: 18.0,
                    letterSpacing: 0.0,
                    shadows: [
                      Shadow(
                        color: FlutterFlowTheme.of(context).secondaryText,
                        offset: Offset(2.0, 2.0),
                        blurRadius: 2.0,
                      )
                    ],
                  ),
                ),
                Text(
                  containerInterestskilllevelRecord?.skill == 0
                      ? 'Curious'
                      : (containerInterestskilllevelRecord?.skill == 1
                          ? 'Beginner'
                          : (containerInterestskilllevelRecord?.skill == 2
                              ? 'Practicing'
                              : (containerInterestskilllevelRecord?.skill == 3
                                  ? 'Competitive'
                                  : 'Pro'))),
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                    fontFamily: 'goldman',
                    color: FlutterFlowTheme.of(context).primaryText,
                    fontSize: 18.0,
                    letterSpacing: 0.0,
                    shadows: [
                      Shadow(
                        color: FlutterFlowTheme.of(context).secondaryText,
                        offset: Offset(2.0, 2.0),
                        blurRadius: 2.0,
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
