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
import 'art_model.dart';
export 'art_model.dart';

class ArtWidget extends StatefulWidget {
  const ArtWidget({
    super.key,
    this.signup,
    this.help,
  });

  final bool? signup;
  final DocumentReference? help;

  static String routeName = 'art';
  static String routePath = '/art';

  @override
  State<ArtWidget> createState() => _ArtWidgetState();
}

class _ArtWidgetState extends State<ArtWidget> {
  late ArtModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ArtModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.skill = false;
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
              controller: _model.columnController,
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Text(
                      'Pick a creative interest you like',
                      textAlign: TextAlign.center,
                      style: FlutterFlowTheme.of(context).displaySmall.override(
                            fontFamily: 'goldman',
                            fontSize: 32.0,
                            letterSpacing: 0.0,
                          ),
                    ),
                  ),
                  if (_model.skill == false)
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 20.0),
                      child: Container(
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
                                              if ((currentUserDocument
                                                              ?.interests
                                                              .toList() ??
                                                          [])
                                                      .contains(Interests
                                                          .Photography) ==
                                                  true) {
                                                await currentUserReference!
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'interests': FieldValue
                                                          .arrayRemove([
                                                        Interests.Photography
                                                            .serialize()
                                                      ]),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                _model.skill = true;
                                                _model.interest =
                                                    Interests.Photography;
                                                safeSetState(() {});
                                              }
                                            },
                                            text: 'Photography',
                                            options: FFButtonOptions(
                                              width: 160.0,
                                              height: 35.0,
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      16.0, 0.0, 16.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: (currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Photography) ==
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
                                              if ((currentUserDocument
                                                              ?.interests
                                                              .toList() ??
                                                          [])
                                                      .contains(
                                                          Interests.Writing) ==
                                                  true) {
                                                await currentUserReference!
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'interests': FieldValue
                                                          .arrayRemove([
                                                        Interests.Writing
                                                            .serialize()
                                                      ]),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                _model.skill = true;
                                                _model.interest =
                                                    Interests.Writing;
                                                safeSetState(() {});
                                              }
                                            },
                                            text: 'Writing',
                                            options: FFButtonOptions(
                                              width: 160.0,
                                              height: 35.0,
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      16.0, 0.0, 16.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: (currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Writing) ==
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
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        AuthUserStreamWidget(
                                          builder: (context) => FFButtonWidget(
                                            onPressed: () async {
                                              if ((currentUserDocument
                                                              ?.interests
                                                              .toList() ??
                                                          [])
                                                      .contains(
                                                          Interests.Painting) ==
                                                  true) {
                                                await currentUserReference!
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'interests': FieldValue
                                                          .arrayRemove([
                                                        Interests.Painting
                                                            .serialize()
                                                      ]),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                _model.skill = true;
                                                _model.interest =
                                                    Interests.Painting;
                                                safeSetState(() {});
                                              }
                                            },
                                            text: 'Painting',
                                            options: FFButtonOptions(
                                              width: 160.0,
                                              height: 35.0,
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      16.0, 0.0, 16.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: (currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Painting) ==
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
                                              if ((currentUserDocument
                                                              ?.interests
                                                              .toList() ??
                                                          [])
                                                      .contains(
                                                          Interests.drawing) ==
                                                  true) {
                                                await currentUserReference!
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'interests': FieldValue
                                                          .arrayRemove([
                                                        Interests.drawing
                                                            .serialize()
                                                      ]),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                _model.skill = true;
                                                _model.interest =
                                                    Interests.drawing;
                                                safeSetState(() {});
                                              }
                                            },
                                            text: 'Drawing',
                                            options: FFButtonOptions(
                                              width: 160.0,
                                              height: 35.0,
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      16.0, 0.0, 16.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: (currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .drawing) ==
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
                                              if ((currentUserDocument
                                                              ?.interests
                                                              .toList() ??
                                                          [])
                                                      .contains(Interests
                                                          .Character_Design) ==
                                                  true) {
                                                await currentUserReference!
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'interests': FieldValue
                                                          .arrayRemove([
                                                        Interests
                                                                .Character_Design
                                                            .serialize()
                                                      ]),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                _model.skill = true;
                                                _model.interest =
                                                    Interests.Character_Design;
                                                safeSetState(() {});
                                              }
                                            },
                                            text: 'Character Design',
                                            options: FFButtonOptions(
                                              width: 160.0,
                                              height: 35.0,
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      16.0, 0.0, 16.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: (currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Character_Design) ==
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
                                              if ((currentUserDocument
                                                              ?.interests
                                                              .toList() ??
                                                          [])
                                                      .contains(Interests
                                                          .Screenwriting) ==
                                                  true) {
                                                await currentUserReference!
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'interests': FieldValue
                                                          .arrayRemove([
                                                        Interests.Screenwriting
                                                            .serialize()
                                                      ]),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                _model.skill = true;
                                                _model.interest =
                                                    Interests.Screenwriting;
                                                safeSetState(() {});
                                              }
                                            },
                                            text: 'Screenwriting',
                                            options: FFButtonOptions(
                                              width: 160.0,
                                              height: 35.0,
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      16.0, 0.0, 16.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: (currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Screenwriting) ==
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
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        AuthUserStreamWidget(
                                          builder: (context) => FFButtonWidget(
                                            onPressed: () async {
                                              if ((currentUserDocument
                                                              ?.interests
                                                              .toList() ??
                                                          [])
                                                      .contains(Interests
                                                          .Video_editing) ==
                                                  true) {
                                                await currentUserReference!
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'interests': FieldValue
                                                          .arrayRemove([
                                                        Interests.Video_editing
                                                            .serialize()
                                                      ]),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                _model.skill = true;
                                                _model.interest =
                                                    Interests.Video_editing;
                                                safeSetState(() {});
                                              }
                                            },
                                            text: 'Video Editing',
                                            options: FFButtonOptions(
                                              width: 160.0,
                                              height: 35.0,
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      16.0, 0.0, 16.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: (currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Video_editing) ==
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
                                              if ((currentUserDocument
                                                              ?.interests
                                                              .toList() ??
                                                          [])
                                                      .contains(Interests
                                                          .Live_streaming) ==
                                                  true) {
                                                await currentUserReference!
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'interests': FieldValue
                                                          .arrayRemove([
                                                        Interests.Video_editing
                                                            .serialize()
                                                      ]),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                _model.skill = true;
                                                _model.interest =
                                                    Interests.Live_streaming;
                                                safeSetState(() {});
                                              }
                                            },
                                            text: 'Livestreaming',
                                            options: FFButtonOptions(
                                              width: 160.0,
                                              height: 35.0,
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      16.0, 0.0, 16.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: (currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Live_streaming) ==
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
                                              if ((currentUserDocument
                                                              ?.interests
                                                              .toList() ??
                                                          [])
                                                      .contains(
                                                          Interests.Peotry) ==
                                                  true) {
                                                await currentUserReference!
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'interests': FieldValue
                                                          .arrayRemove([
                                                        Interests.Peotry
                                                            .serialize()
                                                      ]),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                _model.skill = true;
                                                _model.interest =
                                                    Interests.Peotry;
                                                safeSetState(() {});
                                              }
                                            },
                                            text: 'Poetry',
                                            options: FFButtonOptions(
                                              width: 160.0,
                                              height: 35.0,
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      16.0, 0.0, 16.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: (currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Peotry) ==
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
                                              if ((currentUserDocument
                                                              ?.interests
                                                              .toList() ??
                                                          [])
                                                      .contains(Interests
                                                          .Songwriting) ==
                                                  true) {
                                                await currentUserReference!
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'interests': FieldValue
                                                          .arrayRemove([
                                                        Interests.Songwriting
                                                            .serialize()
                                                      ]),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                _model.skill = true;
                                                _model.interest =
                                                    Interests.Songwriting;
                                                safeSetState(() {});
                                              }
                                            },
                                            text: 'Songwriting',
                                            options: FFButtonOptions(
                                              width: 160.0,
                                              height: 35.0,
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      16.0, 0.0, 16.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: (currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Songwriting) ==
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
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        AuthUserStreamWidget(
                                          builder: (context) => FFButtonWidget(
                                            onPressed: () async {
                                              if ((currentUserDocument
                                                              ?.interests
                                                              .toList() ??
                                                          [])
                                                      .contains(
                                                          Interests.Signing) ==
                                                  true) {
                                                await currentUserReference!
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'interests': FieldValue
                                                          .arrayRemove([
                                                        Interests.Signing
                                                            .serialize()
                                                      ]),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                _model.skill = true;
                                                _model.interest =
                                                    Interests.Signing;
                                                safeSetState(() {});
                                              }
                                            },
                                            text: 'Signing',
                                            options: FFButtonOptions(
                                              width: 160.0,
                                              height: 35.0,
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      16.0, 0.0, 16.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: (currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Signing) ==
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
                                              if ((currentUserDocument
                                                              ?.interests
                                                              .toList() ??
                                                          [])
                                                      .contains(
                                                          Interests.Acting) ==
                                                  true) {
                                                await currentUserReference!
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'interests': FieldValue
                                                          .arrayRemove([
                                                        Interests.Acting
                                                            .serialize()
                                                      ]),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                _model.skill = true;
                                                _model.interest =
                                                    Interests.Acting;
                                                safeSetState(() {});
                                              }
                                            },
                                            text: 'Acting',
                                            options: FFButtonOptions(
                                              width: 160.0,
                                              height: 35.0,
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      16.0, 0.0, 16.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: (currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Acting) ==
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
                                              if ((currentUserDocument
                                                              ?.interests
                                                              .toList() ??
                                                          [])
                                                      .contains(
                                                          Interests.Stand_up) ==
                                                  true) {
                                                await currentUserReference!
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'interests': FieldValue
                                                          .arrayRemove([
                                                        Interests.Stand_up
                                                            .serialize()
                                                      ]),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                _model.skill = true;
                                                _model.interest =
                                                    Interests.Stand_up;
                                                safeSetState(() {});
                                              }
                                            },
                                            text: 'Stand-up',
                                            options: FFButtonOptions(
                                              width: 160.0,
                                              height: 35.0,
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      16.0, 0.0, 16.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: (currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Stand_up) ==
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
                                              if ((currentUserDocument
                                                              ?.interests
                                                              .toList() ??
                                                          [])
                                                      .contains(
                                                          Interests.Dancing) ==
                                                  true) {
                                                await currentUserReference!
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'interests': FieldValue
                                                          .arrayRemove([
                                                        Interests.Dancing
                                                            .serialize()
                                                      ]),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                _model.skill = true;
                                                _model.interest =
                                                    Interests.Dancing;
                                                safeSetState(() {});
                                              }
                                            },
                                            text: 'Dancing',
                                            options: FFButtonOptions(
                                              width: 160.0,
                                              height: 35.0,
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      16.0, 0.0, 16.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: (currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Dancing) ==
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
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        AuthUserStreamWidget(
                                          builder: (context) => FFButtonWidget(
                                            onPressed: () async {
                                              if ((currentUserDocument
                                                              ?.interests
                                                              .toList() ??
                                                          [])
                                                      .contains(Interests
                                                          .Game_Design) ==
                                                  true) {
                                                await currentUserReference!
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'interests': FieldValue
                                                          .arrayRemove([
                                                        Interests.Game_Design
                                                            .serialize()
                                                      ]),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                _model.skill = true;
                                                _model.interest =
                                                    Interests.Game_Design;
                                                safeSetState(() {});
                                              }
                                            },
                                            text: 'Game Design',
                                            options: FFButtonOptions(
                                              width: 160.0,
                                              height: 35.0,
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      16.0, 0.0, 16.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: (currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Game_Design) ==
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
                                              if ((currentUserDocument
                                                              ?.interests
                                                              .toList() ??
                                                          [])
                                                      .contains(
                                                          Interests.Theater) ==
                                                  true) {
                                                await currentUserReference!
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'interests': FieldValue
                                                          .arrayRemove([
                                                        Interests.Theater
                                                            .serialize()
                                                      ]),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                _model.skill = true;
                                                _model.interest =
                                                    Interests.Theater;
                                                safeSetState(() {});
                                              }
                                            },
                                            text: 'Theatre',
                                            options: FFButtonOptions(
                                              width: 160.0,
                                              height: 35.0,
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      16.0, 0.0, 16.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: (currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Theater) ==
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
                            ),
                          ],
                        ),
                      ),
                    ),
                  if (_model.skill == true)
                    Material(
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
                                _model.inter = InterestskilllevelRecord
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
                                                          Skill
                                                              .intermediate.name
                                                      ? 3
                                                      : (_model.radioButtonValue ==
                                                              Skill.experienced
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
                                              [_model.inter?.reference]),
                                    },
                                  ),
                                });
                                safeSetState(() {
                                  _model.radioButtonValueController?.reset();
                                });
                                _model.skill = false;
                                safeSetState(() {});
                                if (widget.signup == true) {
                                  context.pushNamed(
                                    HobbylistWidget.routeName,
                                    queryParameters: {
                                      'signup': serializeParam(
                                        true,
                                        ParamType.bool,
                                      ),
                                    }.withoutNulls,
                                  );
                                }

                                safeSetState(() {});
                              },
                              controller: _model.radioButtonValueController ??=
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
                  Padding(
                    padding: EdgeInsets.all(10.0),
                    child: FFButtonWidget(
                      onPressed: () async {
                        context.pushNamed(ProfileuserWidget.routeName);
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
