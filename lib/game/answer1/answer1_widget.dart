import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'answer1_model.dart';
export 'answer1_model.dart';

class Answer1Widget extends StatefulWidget {
  const Answer1Widget({
    super.key,
    this.lob,
    this.lobby,
  });

  final DocumentReference? lob;
  final LobbyRecord? lobby;

  static String routeName = 'answer1';
  static String routePath = '/answer1';

  @override
  State<Answer1Widget> createState() => _Answer1WidgetState();
}

class _Answer1WidgetState extends State<Answer1Widget>
    with TickerProviderStateMixin {
  late Answer1Model _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => Answer1Model());

    animationsMap.addAll({
      'containerOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          ShimmerEffect(
            curve: Curves.easeInOut,
            delay: 210.0.ms,
            duration: 970.0.ms,
            color: FlutterFlowTheme.of(context).unselectedText,
            angle: 0.524,
          ),
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 80.0.ms,
            duration: 420.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
      'textOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          ScaleEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 770.0.ms,
            begin: Offset(-3.0, -3.0),
            end: Offset(1.0, 1.0),
          ),
          ShimmerEffect(
            curve: Curves.easeInOut,
            delay: 890.0.ms,
            duration: 1010.0.ms,
            color: FlutterFlowTheme.of(context).primaryText,
            angle: 0.524,
          ),
        ],
      ),
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<LobbyRecord>(
      stream: LobbyRecord.getDocument(widget.lob!),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: FlutterFlowTheme.of(context).secondary,
            body: Center(
              child: SizedBox(
                width: 25.0,
                height: 25.0,
                child: SpinKitCircle(
                  color: FlutterFlowTheme.of(context).secondaryText,
                  size: 25.0,
                ),
              ),
            ),
          );
        }

        final answer1LobbyRecord = snapshot.data!;

        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FlutterFlowTheme.of(context).secondary,
            appBar: PreferredSize(
              preferredSize: Size.fromHeight(80.0),
              child: AppBar(
                backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
                automaticallyImplyLeading: false,
                actions: [],
                flexibleSpace: FlexibleSpaceBar(
                  title: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 0.0, 0.0),
                        child: FlutterFlowIconButton(
                          borderColor: Colors.transparent,
                          borderRadius: 30.0,
                          borderWidth: 1.0,
                          buttonSize: 50.0,
                          icon: Icon(
                            Icons.menu,
                            color: FlutterFlowTheme.of(context).primaryText,
                            size: 30.0,
                          ),
                          onPressed: () async {
                            context.pop();
                          },
                        ),
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 0.0, 0.0),
                        child: Text(
                          valueOrDefault<String>(
                            answer1LobbyRecord.gametype?.name,
                            '-',
                          ),
                          style: FlutterFlowTheme.of(context)
                              .headlineMedium
                              .override(
                                fontFamily: 'designer',
                                color: FlutterFlowTheme.of(context).primaryText,
                                fontSize: 22.0,
                                letterSpacing: 0.0,
                              ),
                        ).animateOnPageLoad(
                            animationsMap['textOnPageLoadAnimation']!),
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 10.0, 0.0),
                        child: Text(
                          'Back',
                          style: FlutterFlowTheme.of(context)
                              .headlineMedium
                              .override(
                                fontFamily: 'designer',
                                color: FlutterFlowTheme.of(context).primaryText,
                                fontSize: 16.0,
                                letterSpacing: 0.0,
                              ),
                        ),
                      ),
                    ],
                  ),
                  centerTitle: true,
                  expandedTitleScale: 1.0,
                ),
                elevation: 0.0,
              ),
            ),
            body: SafeArea(
              top: true,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      FlutterFlowTheme.of(context).primary,
                      FlutterFlowTheme.of(context).secondary
                    ],
                    stops: [0.0, 1.0],
                    begin: AlignmentDirectional(0.14, -1.0),
                    end: AlignmentDirectional(-0.14, 1.0),
                  ),
                ),
                child: SingleChildScrollView(
                  controller: _model.columnController,
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      if (answer1LobbyRecord.gameplayers.length == 4)
                        Container(
                          decoration: BoxDecoration(),
                          alignment: AlignmentDirectional(0.0, -1.0),
                          child: Align(
                            alignment: AlignmentDirectional(0.0, -1.0),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 10.0, 0.0, 0.0),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Players must pick the funniest \nanswer other than their own',
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'goldman',
                                          fontSize: 22.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w600,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      if ((answer1LobbyRecord.gametype ==
                              Gametype.StoryLines) ||
                          (answer1LobbyRecord.gametype == Gametype.BurnLines))
                        StreamBuilder<UserRecord>(
                          stream: UserRecord.getDocument(
                              answer1LobbyRecord.themeplayer!),
                          builder: (context, snapshot) {
                            // Customize what your widget looks like when it's loading.
                            if (!snapshot.hasData) {
                              return Center(
                                child: SizedBox(
                                  width: 40.0,
                                  height: 40.0,
                                  child: CircularProgressIndicator(
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      FlutterFlowTheme.of(context).primary,
                                    ),
                                  ),
                                ),
                              );
                            }

                            final containerUserRecord = snapshot.data!;

                            return Container(
                              decoration: BoxDecoration(),
                              alignment: AlignmentDirectional(0.0, -1.0),
                              child: Align(
                                alignment: AlignmentDirectional(0.0, -1.0),
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 50.0, 0.0, 0.0),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        containerUserRecord.displayName,
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'sanfran',
                                              fontSize: 18.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w600,
                                            ),
                                      ),
                                      if (answer1LobbyRecord.gametype ==
                                          Gametype.StoryLines)
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  5.0, 0.0, 0.0, 0.0),
                                          child: Text(
                                            answer1LobbyRecord.theme,
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily: 'sanfran',
                                                  fontSize: 18.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      Align(
                        alignment: AlignmentDirectional(-1.0, 0.0),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 10.0, 0.0, 0.0),
                          child: Container(
                            constraints: BoxConstraints(
                              minWidth: MediaQuery.sizeOf(context).width * 0.85,
                              minHeight: 40.0,
                              maxWidth: MediaQuery.sizeOf(context).width * 0.85,
                            ),
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context).warning,
                              borderRadius: BorderRadius.circular(8.0),
                              border: Border.all(
                                color: FlutterFlowTheme.of(context).primaryText,
                                width: 3.0,
                              ),
                            ),
                            child: Align(
                              alignment: AlignmentDirectional(-1.0, -1.0),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    10.0, 0.0, 0.0, 0.0),
                                child: Text(
                                  answer1LobbyRecord.card1,
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'Rubik',
                                        color: Color(0xFF020202),
                                        fontSize: 18.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w600,
                                      ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Align(
                            alignment: AlignmentDirectional(-1.0, 0.0),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 5.0, 0.0, 0.0),
                              child: InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  if ((answer1LobbyRecord.order
                                              .elementAtOrNull(0) ==
                                          1) &&
                                      (answer1LobbyRecord.player1 !=
                                          currentUserReference)) {
                                    await answer1LobbyRecord.reference.update({
                                      ...mapToFirestore(
                                        {
                                          'vote1': FieldValue.increment(1),
                                        },
                                      ),
                                    });
                                  } else {
                                    if ((answer1LobbyRecord.order
                                                .elementAtOrNull(0) ==
                                            2) &&
                                        (answer1LobbyRecord.player2 !=
                                            currentUserReference)) {
                                      await answer1LobbyRecord.reference
                                          .update({
                                        ...mapToFirestore(
                                          {
                                            'vote2': FieldValue.increment(1),
                                          },
                                        ),
                                      });
                                    } else {
                                      if ((answer1LobbyRecord.order
                                                  .elementAtOrNull(0) ==
                                              3) &&
                                          (answer1LobbyRecord.player3 !=
                                              currentUserReference)) {
                                        await answer1LobbyRecord.reference
                                            .update({
                                          ...mapToFirestore(
                                            {
                                              'vote3': FieldValue.increment(1),
                                            },
                                          ),
                                        });
                                      } else {
                                        if ((answer1LobbyRecord.order
                                                    .elementAtOrNull(0) ==
                                                4) &&
                                            (answer1LobbyRecord.player4 !=
                                                currentUserReference)) {
                                          await answer1LobbyRecord.reference
                                              .update({
                                            ...mapToFirestore(
                                              {
                                                'vote4':
                                                    FieldValue.increment(1),
                                              },
                                            ),
                                          });
                                        } else {
                                          await answer1LobbyRecord.reference
                                              .update({
                                            ...mapToFirestore(
                                              {
                                                'vote5':
                                                    FieldValue.increment(1),
                                              },
                                            ),
                                          });
                                        }
                                      }
                                    }
                                  }

                                  context.pushNamed(
                                    Answer2Widget.routeName,
                                    queryParameters: {
                                      'lob': serializeParam(
                                        answer1LobbyRecord.reference,
                                        ParamType.DocumentReference,
                                      ),
                                      'lobby': serializeParam(
                                        answer1LobbyRecord,
                                        ParamType.Document,
                                      ),
                                    }.withoutNulls,
                                    extra: <String, dynamic>{
                                      'lobby': answer1LobbyRecord,
                                    },
                                  );
                                },
                                child: Container(
                                  constraints: BoxConstraints(
                                    minWidth:
                                        MediaQuery.sizeOf(context).width * 0.85,
                                    minHeight: 40.0,
                                    maxWidth:
                                        MediaQuery.sizeOf(context).width * 0.85,
                                  ),
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryText,
                                    borderRadius: BorderRadius.circular(16.0),
                                    border: Border.all(
                                      color: FlutterFlowTheme.of(context)
                                          .primaryText,
                                      width: 3.0,
                                    ),
                                  ),
                                  child: Align(
                                    alignment: AlignmentDirectional(-1.0, 0.0),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          25.0, 0.0, 0.0, 0.0),
                                      child: Text(
                                        valueOrDefault<String>(
                                          answer1LobbyRecord
                                                      .gameplayers.length ==
                                                  4
                                              ? valueOrDefault<String>(
                                                  answer1LobbyRecord.order
                                                              .take(1)
                                                              .toList()
                                                              .firstOrNull ==
                                                          1
                                                      ? answer1LobbyRecord.answer1
                                                          .firstOrNull
                                                      : (answer1LobbyRecord
                                                                  .order
                                                                  .firstOrNull ==
                                                              2
                                                          ? answer1LobbyRecord
                                                              .answer2.firstOrNull
                                                          : (answer1LobbyRecord
                                                                      .order
                                                                      .firstOrNull ==
                                                                  3
                                                              ? answer1LobbyRecord
                                                                  .answer3
                                                                  .firstOrNull
                                                              : (answer1LobbyRecord
                                                                          .order
                                                                          .firstOrNull ==
                                                                      4
                                                                  ? answer1LobbyRecord
                                                                      .amswer4
                                                                      .firstOrNull
                                                                  : answer1LobbyRecord
                                                                      .amswer5
                                                                      .firstOrNull))),
                                                  '-',
                                                )
                                              : answer1LobbyRecord
                                                  .answer1.firstOrNull,
                                          '-',
                                        ),
                                        textAlign: TextAlign.start,
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'archivo',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              fontSize: 18.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w600,
                                            ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Align(
                        alignment: AlignmentDirectional(1.0, 0.0),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 10.0, 0.0, 0.0),
                          child: Container(
                            constraints: BoxConstraints(
                              minWidth: MediaQuery.sizeOf(context).width * 0.85,
                              minHeight: 40.0,
                              maxWidth: MediaQuery.sizeOf(context).width * 0.85,
                            ),
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context).warning,
                              borderRadius: BorderRadius.circular(10.0),
                              border: Border.all(
                                color: FlutterFlowTheme.of(context).primaryText,
                                width: 3.0,
                              ),
                            ),
                            child: Align(
                              alignment: AlignmentDirectional(1.0, -1.0),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    10.0, 0.0, 10.0, 0.0),
                                child: Text(
                                  answer1LobbyRecord.card2,
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'Rubik',
                                        color: Color(0xFF050C10),
                                        fontSize: 18.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w600,
                                      ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Align(
                            alignment: AlignmentDirectional(1.0, 0.0),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 5.0, 0.0, 0.0),
                              child: InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  if ((answer1LobbyRecord.order
                                              .elementAtOrNull(1) ==
                                          1) &&
                                      (answer1LobbyRecord.player1 !=
                                          currentUserReference)) {
                                    await answer1LobbyRecord.reference.update({
                                      ...mapToFirestore(
                                        {
                                          'vote1': FieldValue.increment(1),
                                        },
                                      ),
                                    });
                                  } else {
                                    if ((answer1LobbyRecord.order
                                                .elementAtOrNull(1) ==
                                            2) &&
                                        (answer1LobbyRecord.player2 !=
                                            currentUserReference)) {
                                      await answer1LobbyRecord.reference
                                          .update({
                                        ...mapToFirestore(
                                          {
                                            'vote2': FieldValue.increment(1),
                                          },
                                        ),
                                      });
                                    } else {
                                      if ((answer1LobbyRecord.order
                                                  .elementAtOrNull(1) ==
                                              3) &&
                                          (answer1LobbyRecord.player3 !=
                                              currentUserReference)) {
                                        await answer1LobbyRecord.reference
                                            .update({
                                          ...mapToFirestore(
                                            {
                                              'vote3': FieldValue.increment(1),
                                            },
                                          ),
                                        });
                                      } else {
                                        if ((answer1LobbyRecord.order
                                                    .elementAtOrNull(1) ==
                                                4) &&
                                            (answer1LobbyRecord.player4 !=
                                                currentUserReference)) {
                                          await answer1LobbyRecord.reference
                                              .update({
                                            ...mapToFirestore(
                                              {
                                                'vote4':
                                                    FieldValue.increment(1),
                                              },
                                            ),
                                          });
                                        } else {
                                          await answer1LobbyRecord.reference
                                              .update({
                                            ...mapToFirestore(
                                              {
                                                'vote5':
                                                    FieldValue.increment(1),
                                              },
                                            ),
                                          });
                                        }
                                      }
                                    }
                                  }

                                  context.pushNamed(
                                    Answer2Widget.routeName,
                                    queryParameters: {
                                      'lob': serializeParam(
                                        answer1LobbyRecord.reference,
                                        ParamType.DocumentReference,
                                      ),
                                      'lobby': serializeParam(
                                        answer1LobbyRecord,
                                        ParamType.Document,
                                      ),
                                    }.withoutNulls,
                                    extra: <String, dynamic>{
                                      'lobby': answer1LobbyRecord,
                                    },
                                  );
                                },
                                child: Container(
                                  constraints: BoxConstraints(
                                    minWidth:
                                        MediaQuery.sizeOf(context).width * 0.85,
                                    minHeight: 40.0,
                                    maxWidth:
                                        MediaQuery.sizeOf(context).width * 0.85,
                                  ),
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryText,
                                    borderRadius: BorderRadius.circular(16.0),
                                    border: Border.all(
                                      color: FlutterFlowTheme.of(context)
                                          .primaryText,
                                      width: 3.0,
                                    ),
                                  ),
                                  child: Align(
                                    alignment: AlignmentDirectional(1.0, 0.0),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 25.0, 0.0),
                                      child: Text(
                                        valueOrDefault<String>(
                                          answer1LobbyRecord
                                                      .gameplayers.length ==
                                                  4
                                              ? valueOrDefault<String>(
                                                  answer1LobbyRecord.order.elementAtOrNull(1) == 1
                                                      ? answer1LobbyRecord
                                                          .answer1
                                                          .elementAtOrNull(1)
                                                      : (answer1LobbyRecord.order.elementAtOrNull(1) == 2
                                                          ? answer1LobbyRecord
                                                              .answer2
                                                              .elementAtOrNull(
                                                                  1)
                                                          : (answer1LobbyRecord.order
                                                                      .elementAtOrNull(
                                                                          1) ==
                                                                  3
                                                              ? answer1LobbyRecord
                                                                  .answer3
                                                                  .elementAtOrNull(
                                                                      1)
                                                              : (answer1LobbyRecord.order.elementAtOrNull(1) == 4
                                                                  ? answer1LobbyRecord
                                                                      .amswer4
                                                                      .elementAtOrNull(
                                                                          1)
                                                                  : answer1LobbyRecord
                                                                      .amswer5
                                                                      .elementAtOrNull(1)))),
                                                  '-',
                                                )
                                              : answer1LobbyRecord.answer2
                                                  .elementAtOrNull(1),
                                          '-',
                                        ),
                                        textAlign: TextAlign.end,
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'archivo',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              fontSize: 18.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w600,
                                            ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Align(
                        alignment: AlignmentDirectional(-1.0, 0.0),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 10.0, 0.0, 0.0),
                          child: Container(
                            constraints: BoxConstraints(
                              minWidth: MediaQuery.sizeOf(context).width * 0.85,
                              minHeight: 40.0,
                              maxWidth: MediaQuery.sizeOf(context).width * 0.85,
                            ),
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context).warning,
                              borderRadius: BorderRadius.circular(8.0),
                              border: Border.all(
                                color: FlutterFlowTheme.of(context).primaryText,
                                width: 3.0,
                              ),
                            ),
                            child: Align(
                              alignment: AlignmentDirectional(-1.0, -1.0),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    10.0, 0.0, 10.0, 0.0),
                                child: Text(
                                  answer1LobbyRecord.card3,
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'Rubik',
                                        color: Color(0xFF111B20),
                                        fontSize: 18.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w600,
                                      ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Align(
                            alignment: AlignmentDirectional(-1.0, 0.0),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 5.0, 0.0, 0.0),
                              child: InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  if ((answer1LobbyRecord.order
                                              .elementAtOrNull(2) ==
                                          1) &&
                                      (answer1LobbyRecord.player1 !=
                                          currentUserReference)) {
                                    await answer1LobbyRecord.reference.update({
                                      ...mapToFirestore(
                                        {
                                          'vote1': FieldValue.increment(1),
                                        },
                                      ),
                                    });
                                  } else {
                                    if ((answer1LobbyRecord.order
                                                .elementAtOrNull(2) ==
                                            2) &&
                                        (answer1LobbyRecord.player2 !=
                                            currentUserReference)) {
                                      await answer1LobbyRecord.reference
                                          .update({
                                        ...mapToFirestore(
                                          {
                                            'vote2': FieldValue.increment(1),
                                          },
                                        ),
                                      });
                                    } else {
                                      if ((answer1LobbyRecord.order
                                                  .elementAtOrNull(2) ==
                                              3) &&
                                          (answer1LobbyRecord.player3 !=
                                              currentUserReference)) {
                                        await answer1LobbyRecord.reference
                                            .update({
                                          ...mapToFirestore(
                                            {
                                              'vote3': FieldValue.increment(1),
                                            },
                                          ),
                                        });
                                      } else {
                                        if ((answer1LobbyRecord.order
                                                    .elementAtOrNull(2) ==
                                                4) &&
                                            (answer1LobbyRecord.player4 !=
                                                currentUserReference)) {
                                          await answer1LobbyRecord.reference
                                              .update({
                                            ...mapToFirestore(
                                              {
                                                'vote4':
                                                    FieldValue.increment(1),
                                              },
                                            ),
                                          });
                                        } else {
                                          await answer1LobbyRecord.reference
                                              .update({
                                            ...mapToFirestore(
                                              {
                                                'vote5':
                                                    FieldValue.increment(1),
                                              },
                                            ),
                                          });
                                        }
                                      }
                                    }
                                  }

                                  context.pushNamed(
                                    Answer2Widget.routeName,
                                    queryParameters: {
                                      'lob': serializeParam(
                                        answer1LobbyRecord.reference,
                                        ParamType.DocumentReference,
                                      ),
                                      'lobby': serializeParam(
                                        answer1LobbyRecord,
                                        ParamType.Document,
                                      ),
                                    }.withoutNulls,
                                    extra: <String, dynamic>{
                                      'lobby': answer1LobbyRecord,
                                    },
                                  );
                                },
                                child: Container(
                                  constraints: BoxConstraints(
                                    minWidth:
                                        MediaQuery.sizeOf(context).width * 0.85,
                                    minHeight: 40.0,
                                    maxWidth:
                                        MediaQuery.sizeOf(context).width * 0.85,
                                  ),
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context)
                                        .primaryBackground,
                                    borderRadius: BorderRadius.circular(14.0),
                                    border: Border.all(
                                      color: FlutterFlowTheme.of(context)
                                          .primaryText,
                                      width: 3.0,
                                    ),
                                  ),
                                  child: Align(
                                    alignment: AlignmentDirectional(-1.0, 0.0),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          25.0, 0.0, 0.0, 0.0),
                                      child: Text(
                                        valueOrDefault<String>(
                                          answer1LobbyRecord
                                                      .gameplayers.length ==
                                                  4
                                              ? valueOrDefault<String>(
                                                  answer1LobbyRecord.order.elementAtOrNull(2) == 1
                                                      ? answer1LobbyRecord
                                                          .answer1
                                                          .elementAtOrNull(2)
                                                      : (answer1LobbyRecord.order.elementAtOrNull(2) == 2
                                                          ? answer1LobbyRecord
                                                              .answer2
                                                              .elementAtOrNull(
                                                                  2)
                                                          : (answer1LobbyRecord.order
                                                                      .elementAtOrNull(
                                                                          2) ==
                                                                  3
                                                              ? answer1LobbyRecord
                                                                  .answer3
                                                                  .elementAtOrNull(
                                                                      2)
                                                              : (answer1LobbyRecord.order.elementAtOrNull(2) == 4
                                                                  ? answer1LobbyRecord
                                                                      .amswer4
                                                                      .elementAtOrNull(
                                                                          2)
                                                                  : answer1LobbyRecord
                                                                      .amswer5
                                                                      .elementAtOrNull(2)))),
                                                  '-',
                                                )
                                              : (answer1LobbyRecord.player3 !=
                                                      null
                                                  ? answer1LobbyRecord.answer3
                                                      .elementAtOrNull(2)
                                                  : answer1LobbyRecord.answer1
                                                      .elementAtOrNull(2)),
                                          '-',
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'archivo',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              fontSize: 18.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w600,
                                            ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Align(
                        alignment: AlignmentDirectional(1.0, 0.0),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 10.0, 0.0, 0.0),
                          child: Container(
                            constraints: BoxConstraints(
                              minWidth: MediaQuery.sizeOf(context).width * 0.85,
                              minHeight: 40.0,
                              maxWidth: MediaQuery.sizeOf(context).width * 0.85,
                            ),
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context).warning,
                              borderRadius: BorderRadius.circular(10.0),
                              border: Border.all(
                                color: FlutterFlowTheme.of(context).primaryText,
                                width: 3.0,
                              ),
                            ),
                            child: Align(
                              alignment: AlignmentDirectional(1.0, -1.0),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    10.0, 0.0, 10.0, 0.0),
                                child: Text(
                                  answer1LobbyRecord.card4,
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'Rubik',
                                        color: Color(0xFF030404),
                                        fontSize: 18.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w600,
                                      ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Align(
                            alignment: AlignmentDirectional(1.0, 0.0),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 5.0, 0.0, 0.0),
                              child: InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  if ((answer1LobbyRecord.order
                                              .elementAtOrNull(3) ==
                                          1) &&
                                      (answer1LobbyRecord.player1 !=
                                          currentUserReference)) {
                                    await answer1LobbyRecord.reference.update({
                                      ...mapToFirestore(
                                        {
                                          'vote1': FieldValue.increment(1),
                                        },
                                      ),
                                    });
                                  } else {
                                    if ((answer1LobbyRecord.order
                                                .elementAtOrNull(3) ==
                                            2) &&
                                        (answer1LobbyRecord.player2 !=
                                            currentUserReference)) {
                                      await answer1LobbyRecord.reference
                                          .update({
                                        ...mapToFirestore(
                                          {
                                            'vote2': FieldValue.increment(1),
                                          },
                                        ),
                                      });
                                    } else {
                                      if ((answer1LobbyRecord.order
                                                  .elementAtOrNull(3) ==
                                              3) &&
                                          (answer1LobbyRecord.player3 !=
                                              currentUserReference)) {
                                        await answer1LobbyRecord.reference
                                            .update({
                                          ...mapToFirestore(
                                            {
                                              'vote3': FieldValue.increment(1),
                                            },
                                          ),
                                        });
                                      } else {
                                        if ((answer1LobbyRecord.order
                                                    .elementAtOrNull(3) ==
                                                4) &&
                                            (answer1LobbyRecord.player4 !=
                                                currentUserReference)) {
                                          await answer1LobbyRecord.reference
                                              .update({
                                            ...mapToFirestore(
                                              {
                                                'vote4':
                                                    FieldValue.increment(1),
                                              },
                                            ),
                                          });
                                        } else {
                                          await answer1LobbyRecord.reference
                                              .update({
                                            ...mapToFirestore(
                                              {
                                                'vote5':
                                                    FieldValue.increment(1),
                                              },
                                            ),
                                          });
                                        }
                                      }
                                    }
                                  }

                                  context.pushNamed(
                                    Answer2Widget.routeName,
                                    queryParameters: {
                                      'lob': serializeParam(
                                        answer1LobbyRecord.reference,
                                        ParamType.DocumentReference,
                                      ),
                                      'lobby': serializeParam(
                                        answer1LobbyRecord,
                                        ParamType.Document,
                                      ),
                                    }.withoutNulls,
                                    extra: <String, dynamic>{
                                      'lobby': answer1LobbyRecord,
                                    },
                                  );
                                },
                                child: Container(
                                  constraints: BoxConstraints(
                                    minWidth:
                                        MediaQuery.sizeOf(context).width * 0.85,
                                    minHeight: 40.0,
                                    maxWidth:
                                        MediaQuery.sizeOf(context).width * 0.85,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Color(0xFF020202),
                                    borderRadius: BorderRadius.circular(14.0),
                                    border: Border.all(
                                      color: FlutterFlowTheme.of(context)
                                          .primaryText,
                                      width: 3.0,
                                    ),
                                  ),
                                  child: Align(
                                    alignment: AlignmentDirectional(1.0, 0.0),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 25.0, 0.0),
                                      child: Text(
                                        valueOrDefault<String>(
                                          answer1LobbyRecord
                                                      .gameplayers.length ==
                                                  4
                                              ? valueOrDefault<String>(
                                                  answer1LobbyRecord.order.elementAtOrNull(3) == 1
                                                      ? answer1LobbyRecord
                                                          .answer1
                                                          .elementAtOrNull(3)
                                                      : (answer1LobbyRecord.order.elementAtOrNull(3) == 2
                                                          ? answer1LobbyRecord
                                                              .answer2
                                                              .elementAtOrNull(
                                                                  3)
                                                          : (answer1LobbyRecord.order
                                                                      .elementAtOrNull(
                                                                          3) ==
                                                                  3
                                                              ? answer1LobbyRecord
                                                                  .answer3
                                                                  .elementAtOrNull(
                                                                      3)
                                                              : (answer1LobbyRecord.order.elementAtOrNull(3) == 4
                                                                  ? answer1LobbyRecord
                                                                      .amswer4
                                                                      .elementAtOrNull(
                                                                          3)
                                                                  : answer1LobbyRecord
                                                                      .amswer5
                                                                      .elementAtOrNull(3)))),
                                                  '-',
                                                )
                                              : (answer1LobbyRecord.player4 !=
                                                      null
                                                  ? answer1LobbyRecord.amswer4
                                                      .elementAtOrNull(3)
                                                  : (answer1LobbyRecord
                                                              .player3 !=
                                                          null
                                                      ? answer1LobbyRecord
                                                          .answer1
                                                          .elementAtOrNull(3)
                                                      : answer1LobbyRecord
                                                          .answer2
                                                          .elementAtOrNull(3))),
                                          '-',
                                        ),
                                        textAlign: TextAlign.end,
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'archivo',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              fontSize: 18.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w600,
                                            ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Align(
                        alignment: AlignmentDirectional(-1.0, 0.0),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 10.0, 0.0, 0.0),
                          child: Container(
                            constraints: BoxConstraints(
                              minWidth: MediaQuery.sizeOf(context).width * 0.85,
                              minHeight: 40.0,
                              maxWidth: MediaQuery.sizeOf(context).width * 0.85,
                            ),
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context).warning,
                              borderRadius: BorderRadius.circular(8.0),
                              border: Border.all(
                                color: FlutterFlowTheme.of(context).primaryText,
                                width: 3.0,
                              ),
                            ),
                            child: Align(
                              alignment: AlignmentDirectional(-1.0, -1.0),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    10.0, 0.0, 10.0, 0.0),
                                child: Text(
                                  answer1LobbyRecord.card5,
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'Rubik',
                                        color: Color(0xFF020202),
                                        fontSize: 18.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w600,
                                      ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          if ((answer1LobbyRecord.order.elementAtOrNull(4) ==
                                  1) &&
                              (answer1LobbyRecord.player1 !=
                                  currentUserReference)) {
                            await answer1LobbyRecord.reference.update({
                              ...mapToFirestore(
                                {
                                  'vote1': FieldValue.increment(1),
                                },
                              ),
                            });
                          } else {
                            if ((answer1LobbyRecord.order.elementAtOrNull(4) ==
                                    2) &&
                                (answer1LobbyRecord.player2 !=
                                    currentUserReference)) {
                              await answer1LobbyRecord.reference.update({
                                ...mapToFirestore(
                                  {
                                    'vote2': FieldValue.increment(1),
                                  },
                                ),
                              });
                            } else {
                              if ((answer1LobbyRecord.order
                                          .elementAtOrNull(4) ==
                                      3) &&
                                  (answer1LobbyRecord.player3 !=
                                      currentUserReference)) {
                                await answer1LobbyRecord.reference.update({
                                  ...mapToFirestore(
                                    {
                                      'vote3': FieldValue.increment(1),
                                    },
                                  ),
                                });
                              } else {
                                if ((answer1LobbyRecord.order
                                            .elementAtOrNull(4) ==
                                        4) &&
                                    (answer1LobbyRecord.player4 !=
                                        currentUserReference)) {
                                  await answer1LobbyRecord.reference.update({
                                    ...mapToFirestore(
                                      {
                                        'vote4': FieldValue.increment(1),
                                      },
                                    ),
                                  });
                                } else {
                                  await answer1LobbyRecord.reference.update({
                                    ...mapToFirestore(
                                      {
                                        'vote5': FieldValue.increment(1),
                                      },
                                    ),
                                  });
                                }
                              }
                            }
                          }

                          context.pushNamed(
                            Answer2Widget.routeName,
                            queryParameters: {
                              'lob': serializeParam(
                                answer1LobbyRecord.reference,
                                ParamType.DocumentReference,
                              ),
                              'lobby': serializeParam(
                                answer1LobbyRecord,
                                ParamType.Document,
                              ),
                            }.withoutNulls,
                            extra: <String, dynamic>{
                              'lobby': answer1LobbyRecord,
                            },
                          );
                        },
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Align(
                              alignment: AlignmentDirectional(-1.0, 0.0),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 5.0, 0.0, 0.0),
                                child: Container(
                                  constraints: BoxConstraints(
                                    minWidth:
                                        MediaQuery.sizeOf(context).width * 0.85,
                                    minHeight: 40.0,
                                    maxWidth:
                                        MediaQuery.sizeOf(context).width * 0.85,
                                  ),
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context)
                                        .primaryBackground,
                                    borderRadius: BorderRadius.circular(14.0),
                                    border: Border.all(
                                      color: FlutterFlowTheme.of(context)
                                          .primaryText,
                                      width: 3.0,
                                    ),
                                  ),
                                  child: Align(
                                    alignment: AlignmentDirectional(-1.0, 0.0),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          25.0, 0.0, 0.0, 0.0),
                                      child: Text(
                                        valueOrDefault<String>(
                                          answer1LobbyRecord
                                                      .gameplayers.length ==
                                                  4
                                              ? valueOrDefault<String>(
                                                  answer1LobbyRecord.order
                                                              .elementAtOrNull(
                                                                  4) ==
                                                          1
                                                      ? answer1LobbyRecord.answer1
                                                          .lastOrNull
                                                      : (answer1LobbyRecord
                                                                  .order
                                                                  .elementAtOrNull(
                                                                      4) ==
                                                              2
                                                          ? answer1LobbyRecord
                                                              .answer2.lastOrNull
                                                          : (answer1LobbyRecord
                                                                      .order
                                                                      .elementAtOrNull(
                                                                          4) ==
                                                                  3
                                                              ? answer1LobbyRecord
                                                                  .answer3
                                                                  .lastOrNull
                                                              : (answer1LobbyRecord
                                                                          .order
                                                                          .elementAtOrNull(
                                                                              4) ==
                                                                      4
                                                                  ? answer1LobbyRecord
                                                                      .amswer4
                                                                      .lastOrNull
                                                                  : answer1LobbyRecord
                                                                      .amswer5
                                                                      .lastOrNull))),
                                                  '-',
                                                )
                                              : (answer1LobbyRecord.player5 !=
                                                      null
                                                  ? answer1LobbyRecord
                                                      .amswer5.lastOrNull
                                                  : (answer1LobbyRecord
                                                              .player4 !=
                                                          null
                                                      ? answer1LobbyRecord
                                                          .answer1.lastOrNull
                                                      : (answer1LobbyRecord
                                                                  .player3 !=
                                                              null
                                                          ? answer1LobbyRecord
                                                              .answer2
                                                              .lastOrNull
                                                          : answer1LobbyRecord
                                                              .answer1
                                                              .lastOrNull))),
                                          '-',
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'archivo',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              fontSize: 18.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w600,
                                            ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Align(
                        alignment: AlignmentDirectional(0.0, 0.0),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 25.0, 0.0, 0.0),
                          child: FFButtonWidget(
                            onPressed: () async {
                              context.pushNamed(
                                Answer2Widget.routeName,
                                queryParameters: {
                                  'lob': serializeParam(
                                    answer1LobbyRecord.reference,
                                    ParamType.DocumentReference,
                                  ),
                                  'lobby': serializeParam(
                                    widget.lobby,
                                    ParamType.Document,
                                  ),
                                }.withoutNulls,
                                extra: <String, dynamic>{
                                  'lobby': widget.lobby,
                                },
                              );
                            },
                            text: 'Next Page',
                            options: FFButtonOptions(
                              width: MediaQuery.sizeOf(context).width * 0.45,
                              height: 48.86,
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  16.0, 0.0, 16.0, 0.0),
                              iconPadding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 0.0, 0.0),
                              color: FlutterFlowTheme.of(context).alternate,
                              textStyle: FlutterFlowTheme.of(context)
                                  .titleMedium
                                  .override(
                                fontFamily: 'designer',
                                color:
                                    FlutterFlowTheme.of(context).chatBubbleBlue,
                                fontSize: 22.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.bold,
                                shadows: [
                                  Shadow(
                                    color: FlutterFlowTheme.of(context).primary,
                                    offset: Offset(2.0, 2.0),
                                    blurRadius: 2.0,
                                  ),
                                  Shadow(
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryText,
                                    offset: Offset(2.0, 2.0),
                                    blurRadius: 2.0,
                                  )
                                ],
                              ),
                              elevation: 0.0,
                              borderSide: BorderSide(
                                color: FlutterFlowTheme.of(context).accent1,
                                width: 3.0,
                              ),
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ).animateOnPageLoad(
                  animationsMap['containerOnPageLoadAnimation']!),
            ),
          ),
        );
      },
    );
  }
}
