import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/schema/enums/enums.dart';
import '/components/menu_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_radio_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'wellness_model.dart';
export 'wellness_model.dart';

class WellnessWidget extends StatefulWidget {
  const WellnessWidget({
    super.key,
    this.signup,
    this.help,
  });

  final bool? signup;
  final DocumentReference? help;

  static String routeName = 'wellness';
  static String routePath = '/wellness';

  @override
  State<WellnessWidget> createState() => _WellnessWidgetState();
}

class _WellnessWidgetState extends State<WellnessWidget> {
  late WellnessModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => WellnessModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.skillhiude = false;
      safeSetState(() {});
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
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        drawer: Drawer(
          elevation: 16.0,
          child: wrapWithModel(
            model: _model.menuModel,
            updateCallback: () => safeSetState(() {}),
            child: MenuWidget(),
          ),
        ),
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(80.0),
          child: AppBar(
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            automaticallyImplyLeading: false,
            leading: FlutterFlowIconButton(
              borderColor: Colors.transparent,
              borderRadius: 30.0,
              borderWidth: 1.0,
              buttonSize: 60.0,
              icon: Icon(
                Icons.menu,
                color: FlutterFlowTheme.of(context).primaryText,
                size: 30.0,
              ),
              onPressed: () async {
                scaffoldKey.currentState!.openDrawer();
              },
            ),
            actions: [],
            elevation: 0.0,
          ),
        ),
        body: SafeArea(
          top: true,
          child: Container(
            decoration: BoxDecoration(),
            child: SingleChildScrollView(
              primary: false,
              controller: _model.columnController1,
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Container(
                    decoration: BoxDecoration(),
                    child: SingleChildScrollView(
                      controller: _model.columnController2,
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 20.0, 0.0, 20.0),
                            child: Container(
                              decoration: BoxDecoration(),
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Text(
                                    'Wellness ',
                                    textAlign: TextAlign.center,
                                    style: FlutterFlowTheme.of(context)
                                        .displaySmall
                                        .override(
                                          fontFamily: 'goldman',
                                          fontSize: 32.0,
                                          letterSpacing: 0.0,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (_model.skillhiude == false)
                    Container(
                      decoration: BoxDecoration(),
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Container(
                            decoration: BoxDecoration(),
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 10.0, 10.0),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      AuthUserStreamWidget(
                                        builder: (context) => FFButtonWidget(
                                          onPressed: () async {
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(Interests.Yoga) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Yoga
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skillhiude = true;
                                              _model.interest = Interests.Yoga;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Yoga',
                                          options: FFButtonOptions(
                                            width: 160.0,
                                            height: 35.0,
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    16.0, 0.0, 16.0, 0.0),
                                            iconPadding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 0.0),
                                            color: (currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(
                                                            Interests.Yoga) ==
                                                    true
                                                ? FlutterFlowTheme.of(context)
                                                    .secondary
                                                : FlutterFlowTheme.of(context)
                                                    .primary,
                                            textStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .override(
                                                      fontFamily: 'goldman',
                                                      color: Colors.white,
                                                      letterSpacing: 0.0,
                                                    ),
                                            elevation: 3.0,
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .chatBubbleBlue,
                                              width: 3.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(20.0),
                                            hoverColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondary,
                                          ),
                                        ),
                                      ),
                                      AuthUserStreamWidget(
                                        builder: (context) => FFButtonWidget(
                                          onPressed: () async {
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.Pilates) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Pilates
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skillhiude = true;
                                              _model.interest =
                                                  Interests.Pilates;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Pilates',
                                          options: FFButtonOptions(
                                            width: 160.0,
                                            height: 35.0,
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    16.0, 0.0, 16.0, 0.0),
                                            iconPadding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 0.0),
                                            color: (currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .Pilates) ==
                                                    true
                                                ? FlutterFlowTheme.of(context)
                                                    .secondary
                                                : FlutterFlowTheme.of(context)
                                                    .primary,
                                            textStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .override(
                                                      fontFamily: 'goldman',
                                                      color: Colors.white,
                                                      letterSpacing: 0.0,
                                                    ),
                                            elevation: 3.0,
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .chatBubbleBlue,
                                              width: 3.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(20.0),
                                            hoverColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondary,
                                          ),
                                        ),
                                      ),
                                    ].divide(SizedBox(width: 10.0)),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      10.0, 0.0, 0.0, 10.0),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      AuthUserStreamWidget(
                                        builder: (context) => FFButtonWidget(
                                          onPressed: () async {
                                            _model.skillhiude = true;
                                            _model.interest = Interests.Jogging;
                                            safeSetState(() {});
                                          },
                                          text: 'Jogging',
                                          options: FFButtonOptions(
                                            width: 160.0,
                                            height: 35.0,
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    16.0, 0.0, 16.0, 0.0),
                                            iconPadding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 0.0),
                                            color: (currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .Jogging) ==
                                                    true
                                                ? FlutterFlowTheme.of(context)
                                                    .secondary
                                                : FlutterFlowTheme.of(context)
                                                    .primary,
                                            textStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .override(
                                                      fontFamily: 'goldman',
                                                      color: Colors.white,
                                                      letterSpacing: 0.0,
                                                    ),
                                            elevation: 3.0,
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .chatBubbleBlue,
                                              width: 3.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(20.0),
                                            hoverColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondary,
                                          ),
                                        ),
                                      ),
                                      AuthUserStreamWidget(
                                        builder: (context) => FFButtonWidget(
                                          onPressed: () async {
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.Meditation) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Meditation
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skillhiude = true;
                                              _model.interest =
                                                  Interests.Meditation;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Meditation',
                                          options: FFButtonOptions(
                                            width: 160.0,
                                            height: 35.0,
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    16.0, 0.0, 16.0, 0.0),
                                            iconPadding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 0.0),
                                            color: (currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .Meditation) ==
                                                    true
                                                ? FlutterFlowTheme.of(context)
                                                    .secondary
                                                : FlutterFlowTheme.of(context)
                                                    .primary,
                                            textStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .override(
                                                      fontFamily: 'goldman',
                                                      color: Colors.white,
                                                      letterSpacing: 0.0,
                                                    ),
                                            elevation: 3.0,
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .chatBubbleBlue,
                                              width: 3.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(20.0),
                                            hoverColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondary,
                                          ),
                                        ),
                                      ),
                                    ].divide(SizedBox(width: 10.0)),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(),
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 10.0, 10.0),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      AuthUserStreamWidget(
                                        builder: (context) => FFButtonWidget(
                                          onPressed: () async {
                                            _model.skillhiude = true;
                                            _model.interest =
                                                Interests.Physiotherapy;
                                            safeSetState(() {});
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.Pilates) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Pilates
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skillhiude = true;
                                              _model.interest =
                                                  Interests.Pilates;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Physiotherapy',
                                          options: FFButtonOptions(
                                            width: 160.0,
                                            height: 35.0,
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    16.0, 0.0, 16.0, 0.0),
                                            iconPadding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 0.0),
                                            color: (currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .Physiotherapy) ==
                                                    true
                                                ? FlutterFlowTheme.of(context)
                                                    .secondary
                                                : FlutterFlowTheme.of(context)
                                                    .primary,
                                            textStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .override(
                                                      fontFamily: 'goldman',
                                                      color: Colors.white,
                                                      letterSpacing: 0.0,
                                                    ),
                                            elevation: 3.0,
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .chatBubbleBlue,
                                              width: 3.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(20.0),
                                            hoverColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondary,
                                          ),
                                        ),
                                      ),
                                      AuthUserStreamWidget(
                                        builder: (context) => FFButtonWidget(
                                          onPressed: () async {
                                            _model.skillhiude = true;
                                            _model.interest =
                                                Interests.Journaling;
                                            safeSetState(() {});
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.Pilates) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Pilates
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skillhiude = true;
                                              _model.interest =
                                                  Interests.Pilates;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Journaling',
                                          options: FFButtonOptions(
                                            width: 160.0,
                                            height: 35.0,
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    16.0, 0.0, 16.0, 0.0),
                                            iconPadding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 0.0),
                                            color: (currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .Journaling) ==
                                                    true
                                                ? FlutterFlowTheme.of(context)
                                                    .secondary
                                                : FlutterFlowTheme.of(context)
                                                    .primary,
                                            textStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .override(
                                                      fontFamily: 'goldman',
                                                      color: Colors.white,
                                                      letterSpacing: 0.0,
                                                    ),
                                            elevation: 3.0,
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .chatBubbleBlue,
                                              width: 3.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(20.0),
                                            hoverColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondary,
                                          ),
                                        ),
                                      ),
                                    ].divide(SizedBox(width: 10.0)),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      10.0, 0.0, 0.0, 10.0),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      AuthUserStreamWidget(
                                        builder: (context) => FFButtonWidget(
                                          onPressed: () async {
                                            _model.skillhiude = true;
                                            _model.interest =
                                                Interests.Frequencies;
                                            safeSetState(() {});
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.Pilates) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Pilates
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skillhiude = true;
                                              _model.interest =
                                                  Interests.Pilates;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Frequencies',
                                          options: FFButtonOptions(
                                            width: 160.0,
                                            height: 35.0,
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    16.0, 0.0, 16.0, 0.0),
                                            iconPadding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 0.0),
                                            color: (currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .Frequencies) ==
                                                    true
                                                ? FlutterFlowTheme.of(context)
                                                    .secondary
                                                : FlutterFlowTheme.of(context)
                                                    .primary,
                                            textStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .override(
                                                      fontFamily: 'goldman',
                                                      color: Colors.white,
                                                      letterSpacing: 0.0,
                                                    ),
                                            elevation: 3.0,
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .chatBubbleBlue,
                                              width: 3.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(20.0),
                                            hoverColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondary,
                                          ),
                                        ),
                                      ),
                                      AuthUserStreamWidget(
                                        builder: (context) => FFButtonWidget(
                                          onPressed: () async {
                                            _model.skillhiude = true;
                                            _model.interest =
                                                Interests.Motivation;
                                            safeSetState(() {});
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.Pilates) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Pilates
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skillhiude = true;
                                              _model.interest =
                                                  Interests.Pilates;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Communication',
                                          options: FFButtonOptions(
                                            width: 160.0,
                                            height: 35.0,
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    16.0, 0.0, 16.0, 0.0),
                                            iconPadding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 0.0),
                                            color: (currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .Motivation) ==
                                                    true
                                                ? FlutterFlowTheme.of(context)
                                                    .secondary
                                                : FlutterFlowTheme.of(context)
                                                    .primary,
                                            textStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .override(
                                                      fontFamily: 'goldman',
                                                      color: Colors.white,
                                                      letterSpacing: 0.0,
                                                    ),
                                            elevation: 3.0,
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .chatBubbleBlue,
                                              width: 3.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(20.0),
                                            hoverColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondary,
                                          ),
                                        ),
                                      ),
                                    ].divide(SizedBox(width: 10.0)),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(),
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 10.0, 10.0),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      FFButtonWidget(
                                        onPressed: () async {
                                          _model.skillhiude = true;
                                          _model.interest =
                                              Interests.Reflection;
                                          safeSetState(() {});
                                          if ((currentUserDocument?.interests
                                                          .toList() ??
                                                      [])
                                                  .contains(
                                                      Interests.Pilates) ==
                                              true) {
                                            await currentUserReference!.update({
                                              ...mapToFirestore(
                                                {
                                                  'interests':
                                                      FieldValue.arrayRemove([
                                                    Interests.Pilates
                                                        .serialize()
                                                  ]),
                                                },
                                              ),
                                            });
                                          } else {
                                            _model.skillhiude = true;
                                            _model.interest = Interests.Pilates;
                                            safeSetState(() {});
                                          }
                                        },
                                        text: 'Reflection',
                                        options: FFButtonOptions(
                                          width: 160.0,
                                          height: 35.0,
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  16.0, 0.0, 16.0, 0.0),
                                          iconPadding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 0.0),
                                          color: FlutterFlowTheme.of(context)
                                              .primary,
                                          textStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .override(
                                                    fontFamily: 'goldman',
                                                    color: Colors.white,
                                                    letterSpacing: 0.0,
                                                  ),
                                          elevation: 3.0,
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .chatBubbleBlue,
                                            width: 3.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(20.0),
                                          hoverColor:
                                              FlutterFlowTheme.of(context)
                                                  .secondary,
                                        ),
                                      ),
                                      AuthUserStreamWidget(
                                        builder: (context) => FFButtonWidget(
                                          onPressed: () async {
                                            _model.skillhiude = true;
                                            _model.interest = Interests.Massage;
                                            safeSetState(() {});
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.Pilates) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Pilates
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skillhiude = true;
                                              _model.interest =
                                                  Interests.Pilates;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Massage',
                                          options: FFButtonOptions(
                                            width: 160.0,
                                            height: 35.0,
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    16.0, 0.0, 16.0, 0.0),
                                            iconPadding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 0.0),
                                            color: (currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .Massage) ==
                                                    true
                                                ? FlutterFlowTheme.of(context)
                                                    .secondary
                                                : FlutterFlowTheme.of(context)
                                                    .primary,
                                            textStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .override(
                                                      fontFamily: 'goldman',
                                                      color: Colors.white,
                                                      letterSpacing: 0.0,
                                                    ),
                                            elevation: 3.0,
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .chatBubbleBlue,
                                              width: 3.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(20.0),
                                            hoverColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondary,
                                          ),
                                        ),
                                      ),
                                    ].divide(SizedBox(width: 10.0)),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      10.0, 0.0, 0.0, 10.0),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      AuthUserStreamWidget(
                                        builder: (context) => FFButtonWidget(
                                          onPressed: () async {
                                            _model.skillhiude = true;
                                            _model.interest =
                                                Interests.Chiropractic;
                                            safeSetState(() {});
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.Pilates) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Pilates
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skillhiude = true;
                                              _model.interest =
                                                  Interests.Pilates;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Chiropractic',
                                          options: FFButtonOptions(
                                            width: 160.0,
                                            height: 35.0,
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    16.0, 0.0, 16.0, 0.0),
                                            iconPadding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 0.0),
                                            color: (currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .Chiropractic) ==
                                                    true
                                                ? FlutterFlowTheme.of(context)
                                                    .secondary
                                                : FlutterFlowTheme.of(context)
                                                    .primary,
                                            textStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .override(
                                                      fontFamily: 'goldman',
                                                      color: Colors.white,
                                                      letterSpacing: 0.0,
                                                    ),
                                            elevation: 3.0,
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .chatBubbleBlue,
                                              width: 3.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(20.0),
                                            hoverColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondary,
                                          ),
                                        ),
                                      ),
                                      AuthUserStreamWidget(
                                        builder: (context) => FFButtonWidget(
                                          onPressed: () async {
                                            _model.skillhiude = true;
                                            _model.interest =
                                                Interests.Coldplunges;
                                            safeSetState(() {});
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.Pilates) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Pilates
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skillhiude = true;
                                              _model.interest =
                                                  Interests.Pilates;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Coldplunges',
                                          options: FFButtonOptions(
                                            width: 160.0,
                                            height: 35.0,
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    16.0, 0.0, 16.0, 0.0),
                                            iconPadding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 0.0),
                                            color: (currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .Coldplunges) ==
                                                    true
                                                ? FlutterFlowTheme.of(context)
                                                    .secondary
                                                : FlutterFlowTheme.of(context)
                                                    .primary,
                                            textStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .override(
                                                      fontFamily: 'goldman',
                                                      color: Colors.white,
                                                      letterSpacing: 0.0,
                                                    ),
                                            elevation: 3.0,
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .chatBubbleBlue,
                                              width: 3.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(20.0),
                                            hoverColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondary,
                                          ),
                                        ),
                                      ),
                                    ].divide(SizedBox(width: 10.0)),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(),
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 10.0, 10.0),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      AuthUserStreamWidget(
                                        builder: (context) => FFButtonWidget(
                                          onPressed: () async {
                                            _model.skillhiude = true;
                                            _model.interest =
                                                Interests.Nutrition;
                                            safeSetState(() {});
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.Pilates) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Pilates
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skillhiude = true;
                                              _model.interest =
                                                  Interests.Pilates;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Nutrition',
                                          options: FFButtonOptions(
                                            width: 160.0,
                                            height: 35.0,
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    16.0, 0.0, 16.0, 0.0),
                                            iconPadding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 0.0),
                                            color: (currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .Nutrition) ==
                                                    true
                                                ? FlutterFlowTheme.of(context)
                                                    .secondary
                                                : FlutterFlowTheme.of(context)
                                                    .primary,
                                            textStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .override(
                                                      fontFamily: 'goldman',
                                                      color: Colors.white,
                                                      letterSpacing: 0.0,
                                                    ),
                                            elevation: 3.0,
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .chatBubbleBlue,
                                              width: 3.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(20.0),
                                            hoverColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondary,
                                          ),
                                        ),
                                      ),
                                      AuthUserStreamWidget(
                                        builder: (context) => FFButtonWidget(
                                          onPressed: () async {
                                            _model.skillhiude = true;
                                            _model.interest = Interests.Herbal;
                                            safeSetState(() {});
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.Pilates) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Pilates
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skillhiude = true;
                                              _model.interest =
                                                  Interests.Pilates;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Herbal',
                                          options: FFButtonOptions(
                                            width: 160.0,
                                            height: 35.0,
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    16.0, 0.0, 16.0, 0.0),
                                            iconPadding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 0.0),
                                            color: (currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(
                                                            Interests.Herbal) ==
                                                    true
                                                ? FlutterFlowTheme.of(context)
                                                    .secondary
                                                : FlutterFlowTheme.of(context)
                                                    .primary,
                                            textStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .override(
                                                      fontFamily: 'goldman',
                                                      color: Colors.white,
                                                      letterSpacing: 0.0,
                                                    ),
                                            elevation: 3.0,
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .chatBubbleBlue,
                                              width: 3.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(20.0),
                                            hoverColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondary,
                                          ),
                                        ),
                                      ),
                                    ].divide(SizedBox(width: 10.0)),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      10.0, 0.0, 0.0, 10.0),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      AuthUserStreamWidget(
                                        builder: (context) => FFButtonWidget(
                                          onPressed: () async {
                                            _model.skillhiude = true;
                                            _model.interest =
                                                Interests.Suppliments;
                                            safeSetState(() {});
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.Pilates) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Pilates
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skillhiude = true;
                                              _model.interest =
                                                  Interests.Pilates;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Suppliments',
                                          options: FFButtonOptions(
                                            width: 160.0,
                                            height: 35.0,
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    16.0, 0.0, 16.0, 0.0),
                                            iconPadding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 0.0),
                                            color: (currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .Suppliments) ==
                                                    true
                                                ? FlutterFlowTheme.of(context)
                                                    .secondary
                                                : FlutterFlowTheme.of(context)
                                                    .primary,
                                            textStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .override(
                                                      fontFamily: 'goldman',
                                                      color: Colors.white,
                                                      letterSpacing: 0.0,
                                                    ),
                                            elevation: 3.0,
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .chatBubbleBlue,
                                              width: 3.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(20.0),
                                            hoverColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondary,
                                          ),
                                        ),
                                      ),
                                      AuthUserStreamWidget(
                                        builder: (context) => FFButtonWidget(
                                          onPressed: () async {
                                            _model.skillhiude = true;
                                            _model.interest =
                                                Interests.Self_care;
                                            safeSetState(() {});
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.Pilates) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Pilates
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skillhiude = true;
                                              _model.interest =
                                                  Interests.Pilates;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Self-care',
                                          options: FFButtonOptions(
                                            width: 160.0,
                                            height: 35.0,
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    16.0, 0.0, 16.0, 0.0),
                                            iconPadding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 0.0),
                                            color: (currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .Self_care) ==
                                                    true
                                                ? FlutterFlowTheme.of(context)
                                                    .secondary
                                                : FlutterFlowTheme.of(context)
                                                    .primary,
                                            textStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .override(
                                                      fontFamily: 'goldman',
                                                      color: Colors.white,
                                                      letterSpacing: 0.0,
                                                    ),
                                            elevation: 3.0,
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .chatBubbleBlue,
                                              width: 3.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(20.0),
                                            hoverColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondary,
                                          ),
                                        ),
                                      ),
                                    ].divide(SizedBox(width: 10.0)),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(),
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 10.0, 10.0),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      AuthUserStreamWidget(
                                        builder: (context) => FFButtonWidget(
                                          onPressed: () async {
                                            _model.skillhiude = true;
                                            _model.interest = Interests.Reiki;
                                            safeSetState(() {});
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.Pilates) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Pilates
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skillhiude = true;
                                              _model.interest =
                                                  Interests.Pilates;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Reiki',
                                          options: FFButtonOptions(
                                            width: 160.0,
                                            height: 35.0,
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    16.0, 0.0, 16.0, 0.0),
                                            iconPadding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 0.0),
                                            color: (currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(
                                                            Interests.Reiki) ==
                                                    true
                                                ? FlutterFlowTheme.of(context)
                                                    .secondary
                                                : FlutterFlowTheme.of(context)
                                                    .primary,
                                            textStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .override(
                                                      fontFamily: 'goldman',
                                                      color: Colors.white,
                                                      letterSpacing: 0.0,
                                                    ),
                                            elevation: 3.0,
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .chatBubbleBlue,
                                              width: 3.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(20.0),
                                            hoverColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondary,
                                          ),
                                        ),
                                      ),
                                      AuthUserStreamWidget(
                                        builder: (context) => FFButtonWidget(
                                          onPressed: () async {
                                            _model.skillhiude = true;
                                            _model.interest =
                                                Interests.Manifestation;
                                            safeSetState(() {});
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.Pilates) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Pilates
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skillhiude = true;
                                              _model.interest =
                                                  Interests.Pilates;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Manifestation',
                                          options: FFButtonOptions(
                                            width: 160.0,
                                            height: 35.0,
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    16.0, 0.0, 16.0, 0.0),
                                            iconPadding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 0.0),
                                            color: (currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .Manifestation) ==
                                                    true
                                                ? FlutterFlowTheme.of(context)
                                                    .secondary
                                                : FlutterFlowTheme.of(context)
                                                    .primary,
                                            textStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .override(
                                                      fontFamily: 'goldman',
                                                      color: Colors.white,
                                                      letterSpacing: 0.0,
                                                    ),
                                            elevation: 3.0,
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .chatBubbleBlue,
                                              width: 3.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(20.0),
                                            hoverColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondary,
                                          ),
                                        ),
                                      ),
                                    ].divide(SizedBox(width: 10.0)),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      10.0, 0.0, 0.0, 10.0),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      AuthUserStreamWidget(
                                        builder: (context) => FFButtonWidget(
                                          onPressed: () async {
                                            _model.skillhiude = true;
                                            _model.interest =
                                                Interests.Addiction;
                                            safeSetState(() {});
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.Pilates) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Pilates
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skillhiude = true;
                                              _model.interest =
                                                  Interests.Pilates;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Addictions',
                                          options: FFButtonOptions(
                                            width: 160.0,
                                            height: 35.0,
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    16.0, 0.0, 16.0, 0.0),
                                            iconPadding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 0.0),
                                            color: (currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .Addiction) ==
                                                    true
                                                ? FlutterFlowTheme.of(context)
                                                    .secondary
                                                : FlutterFlowTheme.of(context)
                                                    .primary,
                                            textStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .override(
                                                      fontFamily: 'goldman',
                                                      color: Colors.white,
                                                      letterSpacing: 0.0,
                                                    ),
                                            elevation: 3.0,
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .chatBubbleBlue,
                                              width: 3.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(20.0),
                                            hoverColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondary,
                                          ),
                                        ),
                                      ),
                                      AuthUserStreamWidget(
                                        builder: (context) => FFButtonWidget(
                                          onPressed: () async {
                                            _model.skillhiude = true;
                                            _model.interest = Interests.Support;
                                            safeSetState(() {});
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.Pilates) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Pilates
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skillhiude = true;
                                              _model.interest =
                                                  Interests.Pilates;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Support',
                                          options: FFButtonOptions(
                                            width: 160.0,
                                            height: 35.0,
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    16.0, 0.0, 16.0, 0.0),
                                            iconPadding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 0.0),
                                            color: (currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .Support) ==
                                                    true
                                                ? FlutterFlowTheme.of(context)
                                                    .secondary
                                                : FlutterFlowTheme.of(context)
                                                    .primary,
                                            textStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .override(
                                                      fontFamily: 'goldman',
                                                      color: Colors.white,
                                                      letterSpacing: 0.0,
                                                    ),
                                            elevation: 3.0,
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .chatBubbleBlue,
                                              width: 3.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(20.0),
                                            hoverColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondary,
                                          ),
                                        ),
                                      ),
                                    ].divide(SizedBox(width: 10.0)),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  if (_model.skillhiude == true)
                    Align(
                      alignment: AlignmentDirectional(0.0, 0.0),
                      child: Material(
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
                              color:
                                  FlutterFlowTheme.of(context).chatBubbleBlue,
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
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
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
                                  var interestskilllevelRecordReference =
                                      InterestskilllevelRecord.collection.doc();
                                  await interestskilllevelRecordReference
                                      .set(createInterestskilllevelRecordData(
                                    interest: _model.interest,
                                    user: currentUserReference,
                                    skill: _model.radioButtonValue ==
                                            Skill.curious.name
                                        ? 1
                                        : (_model.radioButtonValue ==
                                                Skill.beginner.name
                                            ? 2
                                            : (_model.radioButtonValue ==
                                                    Skill.intermediate.name
                                                ? 3
                                                : (_model.radioButtonValue ==
                                                        Skill.experienced.name
                                                    ? 4
                                                    : 5))),
                                  ));
                                  _model.intyerr = InterestskilllevelRecord
                                      .getDocumentFromData(
                                          createInterestskilllevelRecordData(
                                            interest: _model.interest,
                                            user: currentUserReference,
                                            skill: _model.radioButtonValue ==
                                                    Skill.curious.name
                                                ? 1
                                                : (_model.radioButtonValue ==
                                                        Skill.beginner.name
                                                    ? 2
                                                    : (_model.radioButtonValue ==
                                                            Skill.intermediate
                                                                .name
                                                        ? 3
                                                        : (_model.radioButtonValue ==
                                                                Skill
                                                                    .experienced
                                                                    .name
                                                            ? 4
                                                            : 5))),
                                          ),
                                          interestskilllevelRecordReference);

                                  await currentUserReference!.update({
                                    ...mapToFirestore(
                                      {
                                        'interests': FieldValue.arrayUnion(
                                            [_model.interest?.serialize()]),
                                        'interestskilllevel':
                                            FieldValue.arrayUnion(
                                                [_model.intyerr?.reference]),
                                      },
                                    ),
                                  });
                                  safeSetState(() {
                                    _model.radioButtonValueController?.reset();
                                  });
                                  _model.skillhiude = false;
                                  safeSetState(() {});
                                  if (widget.signup == true) {
                                    context.pushNamed(HomeWidget.routeName);
                                  }

                                  safeSetState(() {});
                                },
                                controller:
                                    _model.radioButtonValueController ??=
                                        FormFieldController<String>(null),
                                optionHeight: 40.0,
                                optionWidth: 220.0,
                                textStyle: FlutterFlowTheme.of(context)
                                    .titleMedium
                                    .override(
                                      fontFamily: 'Rubik',
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w600,
                                    ),
                                selectedTextStyle: FlutterFlowTheme.of(context)
                                    .titleMedium
                                    .override(
                                      fontFamily: 'Rubik',
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w600,
                                    ),
                                buttonPosition: RadioButtonPosition.left,
                                direction: Axis.vertical,
                                radioButtonColor:
                                    FlutterFlowTheme.of(context).secondary,
                                inactiveRadioButtonColor:
                                    FlutterFlowTheme.of(context).primaryText,
                                toggleable: false,
                                horizontalAlignment: WrapAlignment.start,
                                verticalAlignment: WrapCrossAlignment.start,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  Padding(
                    padding: EdgeInsets.all(10.0),
                    child: FFButtonWidget(
                      onPressed: () async {
                        context.pushNamed(HomeWidget.routeName);
                      },
                      text: 'Done',
                      options: FFButtonOptions(
                        width: 120.0,
                        height: 40.0,
                        padding: EdgeInsetsDirectional.fromSTEB(
                            16.0, 0.0, 16.0, 0.0),
                        iconPadding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        color: FlutterFlowTheme.of(context).chatBubbleGray,
                        textStyle:
                            FlutterFlowTheme.of(context).titleSmall.override(
                          fontFamily: 'goldman',
                          color: Colors.white,
                          fontSize: 22.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w600,
                          shadows: [
                            Shadow(
                              color: FlutterFlowTheme.of(context).secondaryText,
                              offset: Offset(2.0, 2.0),
                              blurRadius: 2.0,
                            )
                          ],
                        ),
                        elevation: 0.0,
                        borderSide: BorderSide(
                          color: FlutterFlowTheme.of(context).error,
                          width: 3.0,
                        ),
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
