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
import 'interest_select_model.dart';
export 'interest_select_model.dart';

class InterestSelectWidget extends StatefulWidget {
  const InterestSelectWidget({
    super.key,
    this.post,
    this.posts,
    this.group,
  });

  final DocumentReference? post;
  final PostsRecord? posts;
  final DocumentReference? group;

  static String routeName = 'InterestSelect';
  static String routePath = '/interestSelect';

  @override
  State<InterestSelectWidget> createState() => _InterestSelectWidgetState();
}

class _InterestSelectWidgetState extends State<InterestSelectWidget> {
  late InterestSelectModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => InterestSelectModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.show = false;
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
                        scaffoldKey.currentState!.openDrawer();
                      },
                    ),
                  ),
                  Text(
                    'Crew Connect',
                    style: FlutterFlowTheme.of(context).headlineMedium.override(
                      fontFamily: 'super',
                      color: FlutterFlowTheme.of(context).accent1,
                      fontSize: 24.0,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.bold,
                      shadows: [
                        Shadow(
                          color: FlutterFlowTheme.of(context).warning,
                          offset: Offset(2.0, 2.0),
                          blurRadius: 2.0,
                        )
                      ],
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(4.0, 0.0, 20.0, 0.0),
                    child: InkWell(
                      splashColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () async {
                        context.safePop();
                      },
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
          child: SingleChildScrollView(
            controller: _model.columnController1,
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                if (_model.show == false)
                  Container(
                    width: 396.6,
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).primaryBackground,
                    ),
                    child: SingleChildScrollView(
                      primary: false,
                      controller: _model.columnController2,
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Padding(
                            padding: EdgeInsets.all(16.0),
                            child: Text(
                              'Pick Your Interests',
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                fontFamily: 'goldman',
                                color: FlutterFlowTheme.of(context).primaryText,
                                fontSize: 24.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.w600,
                                shadows: [
                                  Shadow(
                                    color: FlutterFlowTheme.of(context).line,
                                    offset: Offset(2.0, 2.0),
                                    blurRadius: 2.0,
                                  )
                                ],
                              ),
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
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.Mechanics) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Mechanics
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest =
                                                  Interests.Mechanics;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Mechanics',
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
                                                            .Mechanics) ==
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
                                                        Interests.Painting) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Painting
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest =
                                                  Interests.Painting;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Painting',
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
                                      10.0, 0.0, 0.0, 10.0),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      AuthUserStreamWidget(
                                        builder: (context) => FFButtonWidget(
                                          onPressed: () async {
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.Gardening) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Gardening
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest =
                                                  Interests.Gardening;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Gardening',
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
                                                            .Gardening) ==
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
                                                        Interests.Dancing) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Dancing
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest =
                                                  Interests.Dancing;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Dancing',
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
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(Interests
                                                        .Woodworking) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Woodworking
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest =
                                                  Interests.Woodworking;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Woodworking',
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
                                                            .Woodworking) ==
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
                                                        Interests.Hiking) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Hiking
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest =
                                                  Interests.Hiking;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Hiking',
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
                                                            Interests.Hiking) ==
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
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.Travelling) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Travelling
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest =
                                                  Interests.Travelling;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Travel',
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
                                                            .Travelling) ==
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
                                                        Interests.Hunting) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Hunting
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest =
                                                  Interests.Hunting;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Hunting',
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
                                                            .Hunting) ==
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
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.Camping) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Camping
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest =
                                                  Interests.Camping;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Camping',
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
                                                            .Camping) ==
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
                                                        Interests.Music) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Music
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest = Interests.Music;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Music',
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
                                                            Interests.Music) ==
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
                                            await currentUserReference!.update({
                                              ...mapToFirestore(
                                                {
                                                  'interests':
                                                      FieldValue.arrayUnion([
                                                    Interests.Astrology
                                                        .serialize()
                                                  ]),
                                                },
                                              ),
                                            });
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.Astrology) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Astrology
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest =
                                                  Interests.Astrology;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Astrology',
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
                                                            .Astrology) ==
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
                                                        Interests.Offroading) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Offroading
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest =
                                                  Interests.Offroading;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Offroading',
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
                                                            .Offroading) ==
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
                            child: InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                await currentUserReference!.update({
                                  ...mapToFirestore(
                                    {
                                      'interests': FieldValue.arrayUnion(
                                          [Interests.Crafting.serialize()]),
                                    },
                                  ),
                                });
                              },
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
                                                          Interests.cars) ==
                                                  true) {
                                                await currentUserReference!
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'interests': FieldValue
                                                          .arrayRemove([
                                                        Interests.cars
                                                            .serialize()
                                                      ]),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                _model.interest =
                                                    Interests.cars;
                                                _model.show = true;
                                                safeSetState(() {});
                                              }
                                            },
                                            text: 'Cars',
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
                                                          .contains(
                                                              Interests.cars) ==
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
                                                          .conspiracytheories) ==
                                                  true) {
                                                await currentUserReference!
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'interests': FieldValue
                                                          .arrayRemove([
                                                        Interests
                                                            .conspiracytheories
                                                            .serialize()
                                                      ]),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                _model.interest = Interests
                                                    .conspiracytheories;
                                                _model.show = true;
                                                safeSetState(() {});
                                              }
                                            },
                                            text: 'Conspiracies',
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
                                                              .conspiracytheories) ==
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
                                                          Interests.partying) ==
                                                  true) {
                                                await currentUserReference!
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'interests': FieldValue
                                                          .arrayRemove([
                                                        Interests.partying
                                                            .serialize()
                                                      ]),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                _model.interest =
                                                    Interests.partying;
                                                _model.show = true;
                                                safeSetState(() {});
                                              }
                                            },
                                            text: 'Partying',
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
                                                              .partying) ==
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
                                                          Interests.drinking) ==
                                                  true) {
                                                await currentUserReference!
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'interests': FieldValue
                                                          .arrayRemove([
                                                        Interests.drinking
                                                            .serialize()
                                                      ]),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                _model.interest =
                                                    Interests.drinking;
                                                _model.show = true;
                                                safeSetState(() {});
                                              }
                                            },
                                            text: 'Drinking',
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
                                                              .drinking) ==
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
                          ),
                          Container(
                            decoration: BoxDecoration(),
                            child: InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                await currentUserReference!.update({
                                  ...mapToFirestore(
                                    {
                                      'interests': FieldValue.arrayUnion(
                                          [Interests.Crafting.serialize()]),
                                    },
                                  ),
                                });
                              },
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
                                                          .Board_Games) ==
                                                  true) {
                                                await currentUserReference!
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'interests': FieldValue
                                                          .arrayRemove([
                                                        Interests.Board_Games
                                                            .serialize()
                                                      ]),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                _model.interest =
                                                    Interests.Board_Games;
                                                _model.show = true;
                                                safeSetState(() {});
                                              }
                                            },
                                            text: 'Board Games',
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
                                                              .Board_Games) ==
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
                                                          .Antiquing) ==
                                                  true) {
                                                await currentUserReference!
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'interests': FieldValue
                                                          .arrayRemove([
                                                        Interests.Antiquing
                                                            .serialize()
                                                      ]),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                _model.interest =
                                                    Interests.Antiquing;
                                                _model.show = true;
                                                safeSetState(() {});
                                              }
                                            },
                                            text: 'Antiiquing',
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
                                                              .Antiquing) ==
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
                                                          .Thrifting) ==
                                                  true) {
                                                await currentUserReference!
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'interests': FieldValue
                                                          .arrayRemove([
                                                        Interests.Thrifting
                                                            .serialize()
                                                      ]),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                _model.interest =
                                                    Interests.Thrifting;
                                                _model.show = true;
                                                safeSetState(() {});
                                              }
                                            },
                                            text: 'Thrifting',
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
                                                              .Thrifting) ==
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
                                                          Interests.Crafting) ==
                                                  true) {
                                                await currentUserReference!
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'interests': FieldValue
                                                          .arrayRemove([
                                                        Interests.Crafting
                                                            .serialize()
                                                      ]),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                _model.interest =
                                                    Interests.Crafting;
                                                _model.show = true;
                                                safeSetState(() {});
                                              }
                                            },
                                            text: 'Crafting',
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
                                                              .Crafting) ==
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
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.Fishing) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Fishing
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest =
                                                  Interests.Fishing;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Fishing',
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
                                                            .Fishing) ==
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
                                                        Interests.Kareoke) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Kareoke
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest =
                                                  Interests.Kareoke;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Kareoke',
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
                                                            .Kareoke) ==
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
                                      10.0, 0.0, 0.0, 0.0),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            10.0, 0.0, 0.0, 10.0),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            AuthUserStreamWidget(
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Cooking) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests.Cooking
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest =
                                                        Interests.Cooking;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'Cooking',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(Interests
                                                                  .Cooking) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondary,
                                                ),
                                              ),
                                            ),
                                            AuthUserStreamWidget(
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Video_Games) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests
                                                                    .Video_Games
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest =
                                                        Interests.Video_Games;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'Video Games',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(Interests
                                                                  .Video_Games) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondary,
                                                ),
                                              ),
                                            ),
                                          ].divide(SizedBox(width: 10.0)),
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
                            child: InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                await currentUserReference!.update({
                                  ...mapToFirestore(
                                    {
                                      'interests': FieldValue.arrayUnion(
                                          [Interests.Crafting.serialize()]),
                                    },
                                  ),
                                });
                              },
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
                                                          .gemstones) ==
                                                  true) {
                                                await currentUserReference!
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'interests': FieldValue
                                                          .arrayRemove([
                                                        Interests.gemstones
                                                            .serialize()
                                                      ]),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                _model.interest =
                                                    Interests.gemstones;
                                                _model.show = true;
                                                safeSetState(() {});
                                              }
                                            },
                                            text: 'Gemstones',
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
                                                              .gemstones) ==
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
                                                          Interests.poker) ==
                                                  true) {
                                                await currentUserReference!
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'interests': FieldValue
                                                          .arrayRemove([
                                                        Interests.poker
                                                            .serialize()
                                                      ]),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                _model.interest =
                                                    Interests.poker;
                                                _model.show = true;
                                                safeSetState(() {});
                                              }
                                            },
                                            text: 'Poker',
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
                                                              .poker) ==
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
                                                          Interests.bowling) ==
                                                  true) {
                                                await currentUserReference!
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'interests': FieldValue
                                                          .arrayRemove([
                                                        Interests.bowling
                                                            .serialize()
                                                      ]),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                _model.interest =
                                                    Interests.bowling;
                                                _model.show = true;
                                                safeSetState(() {});
                                              }
                                            },
                                            text: 'Bowling',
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
                                                              .bowling) ==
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
                                                          Interests.crib) ==
                                                  true) {
                                                await currentUserReference!
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'interests': FieldValue
                                                          .arrayRemove([
                                                        Interests.crib
                                                            .serialize()
                                                      ]),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                _model.interest =
                                                    Interests.crib;
                                                _model.show = true;
                                                safeSetState(() {});
                                              }
                                            },
                                            text: 'Crib',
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
                                                          .contains(
                                                              Interests.crib) ==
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
                          ),
                          Container(
                            decoration: BoxDecoration(),
                            child: InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                await currentUserReference!.update({
                                  ...mapToFirestore(
                                    {
                                      'interests': FieldValue.arrayUnion(
                                          [Interests.Crafting.serialize()]),
                                    },
                                  ),
                                });
                              },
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
                                                          Interests.dating) ==
                                                  true) {
                                                await currentUserReference!
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'interests': FieldValue
                                                          .arrayRemove([
                                                        Interests.dating
                                                            .serialize()
                                                      ]),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                _model.interest =
                                                    Interests.dating;
                                                _model.show = true;
                                                safeSetState(() {});
                                              }
                                            },
                                            text: 'Dating',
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
                                                              .dating) ==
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
                                                          Interests.jokes) ==
                                                  true) {
                                                await currentUserReference!
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'interests': FieldValue
                                                          .arrayRemove([
                                                        Interests.jokes
                                                            .serialize()
                                                      ]),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                _model.interest =
                                                    Interests.jokes;
                                                _model.show = true;
                                                safeSetState(() {});
                                              }
                                            },
                                            text: 'Jokes',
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
                                                              .jokes) ==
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
                                                          .gettinghigh) ==
                                                  true) {
                                                await currentUserReference!
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'interests': FieldValue
                                                          .arrayRemove([
                                                        Interests.gettinghigh
                                                            .serialize()
                                                      ]),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                _model.interest =
                                                    Interests.gettinghigh;
                                                _model.show = true;
                                                safeSetState(() {});
                                              }
                                            },
                                            text: 'Getting High',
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
                                                              .gettinghigh) ==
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
                                                          Interests.military) ==
                                                  true) {
                                                await currentUserReference!
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'interests': FieldValue
                                                          .arrayRemove([
                                                        Interests.military
                                                            .serialize()
                                                      ]),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                _model.interest =
                                                    Interests.military;
                                                _model.show = true;
                                                safeSetState(() {});
                                              }
                                            },
                                            text: 'Military',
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
                                                              .military) ==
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
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.Rodeo) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Rodeo
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest = Interests.Rodeo;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Rodeo',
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
                                                            Interests.Rodeo) ==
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
                                                    .contains(Interests
                                                        .Engineering) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Engineering
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest =
                                                  Interests.Engineering;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Engineering',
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
                                                            .Engineering) ==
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
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(Interests
                                                        .Snowboarding) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Snowboarding
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest =
                                                  Interests.Snowboarding;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Snowboarding',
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
                                                            .Snowboarding) ==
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
                                                        Interests.Concerts) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Concerts
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest =
                                                  Interests.Concerts;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Concerts',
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
                                                            .Concerts) ==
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
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.Festivals) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Festivals
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest =
                                                  Interests.Festivals;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Festivals',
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
                                                            .Festivals) ==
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
                                                        Interests.Foodie) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Foodie
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest =
                                                  Interests.Foodie;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Foodie',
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
                                                            Interests.Foodie) ==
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
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.Shopping) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Shopping
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest =
                                                  Interests.Shopping;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Shopping',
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
                                                            .Shopping) ==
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
                                                    .contains(Interests
                                                        .Weightlifting) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Weightlifting
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest =
                                                  Interests.Weightlifting;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Weightlifting',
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
                                                            .Weightlifting) ==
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
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.Movies) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Movies
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest =
                                                  Interests.Movies;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Movies',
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
                                                            Interests.Movies) ==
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
                                                        Interests.Surfing) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Surfing
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest =
                                                  Interests.Surfing;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Surfing',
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
                                                            .Surfing) ==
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
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(Interests
                                                        .Rock_Climbing) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Rock_Climbing
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest =
                                                  Interests.Rock_Climbing;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Rock Climbing',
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
                                                            .Rock_Climbing) ==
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
                                                    .contains(Interests
                                                        .homesteading) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.homesteading
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest =
                                                  Interests.homesteading;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Homesteading',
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
                                                            .homesteading) ==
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
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(Interests.work) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.work
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest = Interests.work;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Work',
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
                                                            Interests.work) ==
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
                                                        Interests.welding) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.welding
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest =
                                                  Interests.welding;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Welding',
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
                                                            .welding) ==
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
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.politics) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.politics
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest =
                                                  Interests.politics;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Politics',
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
                                                            .politics) ==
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
                                                        Interests.parody) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.parody
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest =
                                                  Interests.parody;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Parody',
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
                                                            Interests.parody) ==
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
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(Interests
                                                        .Watersports) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Watersports
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest =
                                                  Interests.Watersports;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Watersports',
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
                                                            .Watersports) ==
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
                                                    .contains(Interests
                                                        .MatrialArts) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.MatrialArts
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest =
                                                  Interests.MatrialArts;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Martial Arts',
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
                                                            .MatrialArts) ==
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
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.Rec_Teams) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Rec_Teams
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest =
                                                  Interests.Rec_Teams;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Rec Teams',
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
                                                            .Rec_Teams) ==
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
                                                        Interests.Archery) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Archery
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest =
                                                  Interests.Archery;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Archery',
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
                                                            .Archery) ==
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
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.Cosplaying) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Cosplaying
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest =
                                                  Interests.Cosplaying;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Cosplaying',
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
                                                            .Cosplaying) ==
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
                                                        Interests.Plays) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Plays
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest = Interests.Plays;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Plays',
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
                                                            Interests.Plays) ==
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
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.Comedy) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Comedy
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest =
                                                  Interests.Comedy;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Comedy',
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
                                                            Interests.Comedy) ==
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
                                                        Interests.Trading) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Trading
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest =
                                                  Interests.Trading;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Trading',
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
                                                            .Trading) ==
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
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.Distiliing) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Distiliing
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest =
                                                  Interests.Distiliing;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Distilling',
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
                                                            .Distiliing) ==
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
                                                        Interests.Firearms) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Firearms
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest =
                                                  Interests.Firearms;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Guns',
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
                                                            .Firearms) ==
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
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(Interests
                                                        .Glassblowing) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Glassblowing
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest =
                                                  Interests.Glassblowing;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Glassblowing',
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
                                                            .Glassblowing) ==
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
                                                    .contains(Interests
                                                        .Blacksmithing) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Blacksmithing
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.interest =
                                                  Interests.Blacksmithing;
                                              _model.show = true;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Blacksmithing',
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
                                                            .Blacksmithing) ==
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
                          Column(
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
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          AuthUserStreamWidget(
                                            builder: (context) =>
                                                FFButtonWidget(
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
                                                  _model.interest =
                                                      Interests.Photography;
                                                  _model.show = true;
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
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Photography) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                            builder: (context) =>
                                                FFButtonWidget(
                                              onPressed: () async {
                                                if ((currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .Writing) ==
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
                                                  _model.interest =
                                                      Interests.Writing;
                                                  _model.show = true;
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
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Writing) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                            builder: (context) =>
                                                FFButtonWidget(
                                              onPressed: () async {
                                                if ((currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .drawing) ==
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
                                                  _model.interest =
                                                      Interests.drawing;
                                                  _model.show = true;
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
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .drawing) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                            builder: (context) =>
                                                FFButtonWidget(
                                              onPressed: () async {
                                                if ((currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(
                                                            Interests.Magic) ==
                                                    true) {
                                                  await currentUserReference!
                                                      .update({
                                                    ...mapToFirestore(
                                                      {
                                                        'interests': FieldValue
                                                            .arrayRemove([
                                                          Interests.Magic
                                                              .serialize()
                                                        ]),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  _model.interest =
                                                      Interests.Magic;
                                                  _model.show = true;
                                                  safeSetState(() {});
                                                }
                                              },
                                              text: 'Magic',
                                              options: FFButtonOptions(
                                                width: 160.0,
                                                height: 35.0,
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        16.0, 0.0, 16.0, 0.0),
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Magic) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          AuthUserStreamWidget(
                                            builder: (context) =>
                                                FFButtonWidget(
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
                                                  _model.interest = Interests
                                                      .Character_Design;
                                                  _model.show = true;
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
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Character_Design) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                            builder: (context) =>
                                                FFButtonWidget(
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
                                                          Interests
                                                                  .Screenwriting
                                                              .serialize()
                                                        ]),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  _model.interest =
                                                      Interests.Screenwriting;
                                                  _model.show = true;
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
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Screenwriting) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                            builder: (context) =>
                                                FFButtonWidget(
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
                                                          Interests
                                                                  .Video_editing
                                                              .serialize()
                                                        ]),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  _model.interest =
                                                      Interests.Video_editing;
                                                  _model.show = true;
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
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Video_editing) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                            builder: (context) =>
                                                FFButtonWidget(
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
                                                          Interests
                                                                  .Live_streaming
                                                              .serialize()
                                                        ]),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  _model.interest =
                                                      Interests.Live_streaming;
                                                  _model.show = true;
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
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Live_streaming) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          AuthUserStreamWidget(
                                            builder: (context) =>
                                                FFButtonWidget(
                                              onPressed: () async {
                                                if ((currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .tattoos) ==
                                                    true) {
                                                  await currentUserReference!
                                                      .update({
                                                    ...mapToFirestore(
                                                      {
                                                        'interests': FieldValue
                                                            .arrayRemove([
                                                          Interests.tattoos
                                                              .serialize()
                                                        ]),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  _model.interest =
                                                      Interests.tattoos;
                                                  _model.show = true;
                                                  safeSetState(() {});
                                                }
                                              },
                                              text: 'Tattoos',
                                              options: FFButtonOptions(
                                                width: 160.0,
                                                height: 35.0,
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        16.0, 0.0, 16.0, 0.0),
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .tattoos) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                            builder: (context) =>
                                                FFButtonWidget(
                                              onPressed: () async {
                                                if ((currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .tarotcards) ==
                                                    true) {
                                                  await currentUserReference!
                                                      .update({
                                                    ...mapToFirestore(
                                                      {
                                                        'interests': FieldValue
                                                            .arrayRemove([
                                                          Interests.tarotcards
                                                              .serialize()
                                                        ]),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  _model.interest =
                                                      Interests.tarotcards;
                                                  _model.show = true;
                                                  safeSetState(() {});
                                                }
                                              },
                                              text: 'Tarot Cards',
                                              options: FFButtonOptions(
                                                width: 160.0,
                                                height: 35.0,
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        16.0, 0.0, 16.0, 0.0),
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Screenwriting) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                            builder: (context) =>
                                                FFButtonWidget(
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
                                                          Interests
                                                                  .Video_editing
                                                              .serialize()
                                                        ]),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  _model.interest =
                                                      Interests.Video_editing;
                                                  _model.show = true;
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
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Video_editing) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                            builder: (context) =>
                                                FFButtonWidget(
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
                                                          Interests
                                                                  .Live_streaming
                                                              .serialize()
                                                        ]),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  _model.interest =
                                                      Interests.Live_streaming;
                                                  _model.show = true;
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
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Live_streaming) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          AuthUserStreamWidget(
                                            builder: (context) =>
                                                FFButtonWidget(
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
                                                  _model.interest =
                                                      Interests.Peotry;
                                                  _model.show = true;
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
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Peotry) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                            builder: (context) =>
                                                FFButtonWidget(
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
                                                  _model.interest =
                                                      Interests.Songwriting;
                                                  _model.show = true;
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
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Songwriting) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                            builder: (context) =>
                                                FFButtonWidget(
                                              onPressed: () async {
                                                if ((currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .Signing) ==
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
                                                  _model.interest =
                                                      Interests.Signing;
                                                  _model.show = true;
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
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Signing) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                            builder: (context) =>
                                                FFButtonWidget(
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
                                                  _model.interest =
                                                      Interests.Acting;
                                                  _model.show = true;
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
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Acting) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          AuthUserStreamWidget(
                                            builder: (context) =>
                                                FFButtonWidget(
                                              onPressed: () async {
                                                if ((currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .Stand_up) ==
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
                                                  _model.interest =
                                                      Interests.Stand_up;
                                                  _model.show = true;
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
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Stand_up) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                            builder: (context) =>
                                                FFButtonWidget(
                                              onPressed: () async {
                                                if ((currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .Dancing) ==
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
                                                  _model.interest =
                                                      Interests.Dancing;
                                                  _model.show = true;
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
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Dancing) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                            builder: (context) =>
                                                FFButtonWidget(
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
                                                  _model.interest =
                                                      Interests.Game_Design;
                                                  _model.show = true;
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
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Game_Design) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                            builder: (context) =>
                                                FFButtonWidget(
                                              onPressed: () async {
                                                if ((currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .Theater) ==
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
                                                  _model.interest =
                                                      Interests.Theater;
                                                  _model.show = true;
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
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Theater) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                          Column(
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
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          AuthUserStreamWidget(
                                            builder: (context) =>
                                                FFButtonWidget(
                                              onPressed: () async {
                                                if ((currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(
                                                            Interests.Soccer) ==
                                                    true) {
                                                  await currentUserReference!
                                                      .update({
                                                    ...mapToFirestore(
                                                      {
                                                        'interests': FieldValue
                                                            .arrayRemove([
                                                          Interests.Soccer
                                                              .serialize()
                                                        ]),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  _model.interest =
                                                      Interests.Soccer;
                                                  _model.show = true;
                                                  safeSetState(() {});
                                                }
                                              },
                                              text: 'Soccer',
                                              options: FFButtonOptions(
                                                width: 160.0,
                                                height: 35.0,
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        16.0, 0.0, 16.0, 0.0),
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Soccer) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                            builder: (context) =>
                                                FFButtonWidget(
                                              onPressed: () async {
                                                if ((currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(
                                                            Interests.Hockey) ==
                                                    true) {
                                                  await currentUserReference!
                                                      .update({
                                                    ...mapToFirestore(
                                                      {
                                                        'interests': FieldValue
                                                            .arrayRemove([
                                                          Interests.Hockey
                                                              .serialize()
                                                        ]),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  _model.interest =
                                                      Interests.Hockey;
                                                  _model.show = true;
                                                  safeSetState(() {});
                                                }
                                              },
                                              text: 'Hockey',
                                              options: FFButtonOptions(
                                                width: 160.0,
                                                height: 35.0,
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        16.0, 0.0, 16.0, 0.0),
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Hockey) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                            builder: (context) =>
                                                FFButtonWidget(
                                              onPressed: () async {
                                                if ((currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .Basketball) ==
                                                    true) {
                                                  await currentUserReference!
                                                      .update({
                                                    ...mapToFirestore(
                                                      {
                                                        'interests': FieldValue
                                                            .arrayRemove([
                                                          Interests.Basketball
                                                              .serialize()
                                                        ]),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  _model.interest =
                                                      Interests.Basketball;
                                                  _model.show = true;
                                                  safeSetState(() {});
                                                }
                                              },
                                              text: 'Basketball',
                                              options: FFButtonOptions(
                                                width: 160.0,
                                                height: 35.0,
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        16.0, 0.0, 16.0, 0.0),
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Basketball) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                            builder: (context) =>
                                                FFButtonWidget(
                                              onPressed: () async {
                                                if ((currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .Baseball) ==
                                                    true) {
                                                  await currentUserReference!
                                                      .update({
                                                    ...mapToFirestore(
                                                      {
                                                        'interests': FieldValue
                                                            .arrayRemove([
                                                          Interests.Baseball
                                                              .serialize()
                                                        ]),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  _model.interest =
                                                      Interests.Baseball;
                                                  _model.show = true;
                                                  safeSetState(() {});
                                                }
                                              },
                                              text: 'Baseball',
                                              options: FFButtonOptions(
                                                width: 160.0,
                                                height: 35.0,
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        16.0, 0.0, 16.0, 0.0),
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Baseball) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          AuthUserStreamWidget(
                                            builder: (context) =>
                                                FFButtonWidget(
                                              onPressed: () async {
                                                if ((currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(
                                                            Interests.Rugby) ==
                                                    true) {
                                                  await currentUserReference!
                                                      .update({
                                                    ...mapToFirestore(
                                                      {
                                                        'interests': FieldValue
                                                            .arrayRemove([
                                                          Interests.Rugby
                                                              .serialize()
                                                        ]),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  _model.interest =
                                                      Interests.Rugby;
                                                  _model.show = true;
                                                  safeSetState(() {});
                                                }
                                              },
                                              text: 'Rugby',
                                              options: FFButtonOptions(
                                                width: 160.0,
                                                height: 35.0,
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        16.0, 0.0, 16.0, 0.0),
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Rugby) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                            builder: (context) =>
                                                FFButtonWidget(
                                              onPressed: () async {
                                                if ((currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .Volleyball) ==
                                                    true) {
                                                  await currentUserReference!
                                                      .update({
                                                    ...mapToFirestore(
                                                      {
                                                        'interests': FieldValue
                                                            .arrayRemove([
                                                          Interests.Volleyball
                                                              .serialize()
                                                        ]),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  _model.interest =
                                                      Interests.Volleyball;
                                                  _model.show = true;
                                                  safeSetState(() {});
                                                }
                                              },
                                              text: 'Volleyball',
                                              options: FFButtonOptions(
                                                width: 160.0,
                                                height: 35.0,
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        16.0, 0.0, 16.0, 0.0),
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Volleyball) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                            builder: (context) =>
                                                FFButtonWidget(
                                              onPressed: () async {
                                                if ((currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .Cricket) ==
                                                    true) {
                                                  await currentUserReference!
                                                      .update({
                                                    ...mapToFirestore(
                                                      {
                                                        'interests': FieldValue
                                                            .arrayRemove([
                                                          Interests.Cricket
                                                              .serialize()
                                                        ]),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  _model.interest =
                                                      Interests.Cricket;
                                                  _model.show = true;
                                                  safeSetState(() {});
                                                }
                                              },
                                              text: 'Cricket',
                                              options: FFButtonOptions(
                                                width: 160.0,
                                                height: 35.0,
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        16.0, 0.0, 16.0, 0.0),
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Cricket) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                            builder: (context) =>
                                                FFButtonWidget(
                                              onPressed: () async {
                                                if ((currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(
                                                            Interests.Tennis) ==
                                                    true) {
                                                  await currentUserReference!
                                                      .update({
                                                    ...mapToFirestore(
                                                      {
                                                        'interests': FieldValue
                                                            .arrayRemove([
                                                          Interests.Tennis
                                                              .serialize()
                                                        ]),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  _model.interest =
                                                      Interests.Tennis;
                                                  _model.show = true;
                                                  safeSetState(() {});
                                                }
                                              },
                                              text: 'Tennis',
                                              options: FFButtonOptions(
                                                width: 160.0,
                                                height: 35.0,
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        16.0, 0.0, 16.0, 0.0),
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Tennis) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          AuthUserStreamWidget(
                                            builder: (context) =>
                                                FFButtonWidget(
                                              onPressed: () async {
                                                if ((currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(
                                                            Interests.Track) ==
                                                    true) {
                                                  await currentUserReference!
                                                      .update({
                                                    ...mapToFirestore(
                                                      {
                                                        'interests': FieldValue
                                                            .arrayRemove([
                                                          Interests.Track
                                                              .serialize()
                                                        ]),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  _model.interest =
                                                      Interests.Track;
                                                  _model.show = true;
                                                  safeSetState(() {});
                                                }
                                              },
                                              text: 'Track',
                                              options: FFButtonOptions(
                                                width: 160.0,
                                                height: 35.0,
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        16.0, 0.0, 16.0, 0.0),
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Track) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                            builder: (context) =>
                                                FFButtonWidget(
                                              onPressed: () async {
                                                if ((currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .Football) ==
                                                    true) {
                                                  await currentUserReference!
                                                      .update({
                                                    ...mapToFirestore(
                                                      {
                                                        'interests': FieldValue
                                                            .arrayRemove([
                                                          Interests.Football
                                                              .serialize()
                                                        ]),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  _model.interest =
                                                      Interests.Football;
                                                  _model.show = true;
                                                  safeSetState(() {});
                                                }
                                              },
                                              text: 'Football',
                                              options: FFButtonOptions(
                                                width: 160.0,
                                                height: 35.0,
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        16.0, 0.0, 16.0, 0.0),
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Football) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                            builder: (context) =>
                                                FFButtonWidget(
                                              onPressed: () async {
                                                if ((currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .Badminton) ==
                                                    true) {
                                                  await currentUserReference!
                                                      .update({
                                                    ...mapToFirestore(
                                                      {
                                                        'interests': FieldValue
                                                            .arrayRemove([
                                                          Interests.Badminton
                                                              .serialize()
                                                        ]),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  _model.interest =
                                                      Interests.Badminton;
                                                  _model.show = true;
                                                  safeSetState(() {});
                                                }
                                              },
                                              text: 'Badminton',
                                              options: FFButtonOptions(
                                                width: 160.0,
                                                height: 35.0,
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        16.0, 0.0, 16.0, 0.0),
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Badminton) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                            builder: (context) =>
                                                FFButtonWidget(
                                              onPressed: () async {
                                                if ((currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .MatrialArts) ==
                                                    true) {
                                                  await currentUserReference!
                                                      .update({
                                                    ...mapToFirestore(
                                                      {
                                                        'interests': FieldValue
                                                            .arrayRemove([
                                                          Interests.MatrialArts
                                                              .serialize()
                                                        ]),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  _model.interest =
                                                      Interests.MatrialArts;
                                                  _model.show = true;
                                                  safeSetState(() {});
                                                }
                                              },
                                              text: 'Martial Arts',
                                              options: FFButtonOptions(
                                                width: 160.0,
                                                height: 35.0,
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        16.0, 0.0, 16.0, 0.0),
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .MatrialArts) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          AuthUserStreamWidget(
                                            builder: (context) =>
                                                FFButtonWidget(
                                              onPressed: () async {
                                                if ((currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .Swimming) ==
                                                    true) {
                                                  await currentUserReference!
                                                      .update({
                                                    ...mapToFirestore(
                                                      {
                                                        'interests': FieldValue
                                                            .arrayRemove([
                                                          Interests.Swimming
                                                              .serialize()
                                                        ]),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  _model.interest =
                                                      Interests.Swimming;
                                                  _model.show = true;
                                                  safeSetState(() {});
                                                }
                                              },
                                              text: 'Swimming',
                                              options: FFButtonOptions(
                                                width: 160.0,
                                                height: 35.0,
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        16.0, 0.0, 16.0, 0.0),
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Swimming) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                            builder: (context) =>
                                                FFButtonWidget(
                                              onPressed: () async {
                                                if ((currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .Running) ==
                                                    true) {
                                                  await currentUserReference!
                                                      .update({
                                                    ...mapToFirestore(
                                                      {
                                                        'interests': FieldValue
                                                            .arrayRemove([
                                                          Interests.Swimming
                                                              .serialize()
                                                        ]),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  _model.interest =
                                                      Interests.Swimming;
                                                  _model.show = true;
                                                  safeSetState(() {});
                                                }
                                              },
                                              text: 'Running',
                                              options: FFButtonOptions(
                                                width: 160.0,
                                                height: 35.0,
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        16.0, 0.0, 16.0, 0.0),
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Running) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                            builder: (context) =>
                                                FFButtonWidget(
                                              onPressed: () async {
                                                if ((currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .Running) ==
                                                    true) {
                                                  await currentUserReference!
                                                      .update({
                                                    ...mapToFirestore(
                                                      {
                                                        'interests': FieldValue
                                                            .arrayRemove([
                                                          Interests.Running
                                                              .serialize()
                                                        ]),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  _model.interest =
                                                      Interests.Running;
                                                  _model.show = true;
                                                  safeSetState(() {});
                                                }
                                              },
                                              text: 'Lacrosse',
                                              options: FFButtonOptions(
                                                width: 160.0,
                                                height: 35.0,
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        16.0, 0.0, 16.0, 0.0),
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Lacrosse) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                            builder: (context) =>
                                                FFButtonWidget(
                                              onPressed: () async {
                                                if ((currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(
                                                            Interests.Boxing) ==
                                                    true) {
                                                  await currentUserReference!
                                                      .update({
                                                    ...mapToFirestore(
                                                      {
                                                        'interests': FieldValue
                                                            .arrayRemove([
                                                          Interests.Boxing
                                                              .serialize()
                                                        ]),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  _model.interest =
                                                      Interests.Boxing;
                                                  _model.show = true;
                                                  safeSetState(() {});
                                                }
                                              },
                                              text: 'Boxing',
                                              options: FFButtonOptions(
                                                width: 160.0,
                                                height: 35.0,
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        16.0, 0.0, 16.0, 0.0),
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Boxing) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          AuthUserStreamWidget(
                                            builder: (context) =>
                                                FFButtonWidget(
                                              onPressed: () async {
                                                if ((currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(
                                                            Interests.Golf) ==
                                                    true) {
                                                  await currentUserReference!
                                                      .update({
                                                    ...mapToFirestore(
                                                      {
                                                        'interests': FieldValue
                                                            .arrayRemove([
                                                          Interests.Golf
                                                              .serialize()
                                                        ]),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  _model.interest =
                                                      Interests.Golf;
                                                  _model.show = true;
                                                  safeSetState(() {});
                                                }
                                              },
                                              text: 'Golf',
                                              options: FFButtonOptions(
                                                width: 160.0,
                                                height: 35.0,
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        16.0, 0.0, 16.0, 0.0),
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Golf) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                            builder: (context) =>
                                                FFButtonWidget(
                                              onPressed: () async {
                                                if ((currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .Softball) ==
                                                    true) {
                                                  await currentUserReference!
                                                      .update({
                                                    ...mapToFirestore(
                                                      {
                                                        'interests': FieldValue
                                                            .arrayRemove([
                                                          Interests.Softball
                                                              .serialize()
                                                        ]),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  _model.interest =
                                                      Interests.Softball;
                                                  _model.show = true;
                                                  safeSetState(() {});
                                                }
                                              },
                                              text: 'Softball',
                                              options: FFButtonOptions(
                                                width: 160.0,
                                                height: 35.0,
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        16.0, 0.0, 16.0, 0.0),
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Softball) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                            builder: (context) =>
                                                FFButtonWidget(
                                              onPressed: () async {
                                                if ((currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .Skateboarding) ==
                                                    true) {
                                                  await currentUserReference!
                                                      .update({
                                                    ...mapToFirestore(
                                                      {
                                                        'interests': FieldValue
                                                            .arrayRemove([
                                                          Interests
                                                                  .Skateboarding
                                                              .serialize()
                                                        ]),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  _model.interest =
                                                      Interests.Skateboarding;
                                                  _model.show = true;
                                                  safeSetState(() {});
                                                }
                                              },
                                              text: 'Skateboarding',
                                              options: FFButtonOptions(
                                                width: 160.0,
                                                height: 35.0,
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        16.0, 0.0, 16.0, 0.0),
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Skateboarding) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                            builder: (context) =>
                                                FFButtonWidget(
                                              onPressed: () async {
                                                if ((currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .Pickelball) ==
                                                    true) {
                                                  await currentUserReference!
                                                      .update({
                                                    ...mapToFirestore(
                                                      {
                                                        'interests': FieldValue
                                                            .arrayRemove([
                                                          Interests.Pickelball
                                                              .serialize()
                                                        ]),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  _model.interest =
                                                      Interests.Pickelball;
                                                  _model.show = true;
                                                  safeSetState(() {});
                                                }
                                              },
                                              text: 'Picketball',
                                              options: FFButtonOptions(
                                                width: 160.0,
                                                height: 35.0,
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        16.0, 0.0, 16.0, 0.0),
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Pickelball) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          AuthUserStreamWidget(
                                            builder: (context) =>
                                                FFButtonWidget(
                                              onPressed: () async {
                                                if ((currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(
                                                            Interests.Rodeo) ==
                                                    true) {
                                                  await currentUserReference!
                                                      .update({
                                                    ...mapToFirestore(
                                                      {
                                                        'interests': FieldValue
                                                            .arrayRemove([
                                                          Interests.Rodeo
                                                              .serialize()
                                                        ]),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  _model.interest =
                                                      Interests.Rodeo;
                                                  _model.show = true;
                                                  safeSetState(() {});
                                                }
                                              },
                                              text: 'Rodeo',
                                              options: FFButtonOptions(
                                                width: 160.0,
                                                height: 35.0,
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        16.0, 0.0, 16.0, 0.0),
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Rodeo) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                            builder: (context) =>
                                                FFButtonWidget(
                                              onPressed: () async {
                                                if ((currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .Rock_Climbing) ==
                                                    true) {
                                                  await currentUserReference!
                                                      .update({
                                                    ...mapToFirestore(
                                                      {
                                                        'interests': FieldValue
                                                            .arrayRemove([
                                                          Interests
                                                                  .Rock_Climbing
                                                              .serialize()
                                                        ]),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  _model.interest =
                                                      Interests.Rock_Climbing;
                                                  _model.show = true;
                                                  safeSetState(() {});
                                                }
                                              },
                                              text: 'Rock Climbing',
                                              options: FFButtonOptions(
                                                width: 160.0,
                                                height: 35.0,
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        16.0, 0.0, 16.0, 0.0),
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Rock_Climbing) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                            builder: (context) =>
                                                FFButtonWidget(
                                              onPressed: () async {
                                                if ((currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .Rec_Teams) ==
                                                    true) {
                                                  await currentUserReference!
                                                      .update({
                                                    ...mapToFirestore(
                                                      {
                                                        'interests': FieldValue
                                                            .arrayRemove([
                                                          Interests.Rec_Teams
                                                              .serialize()
                                                        ]),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  _model.interest =
                                                      Interests.Rec_Teams;
                                                  _model.show = true;
                                                  safeSetState(() {});
                                                }
                                              },
                                              text: 'Rec Teams',
                                              options: FFButtonOptions(
                                                width: 160.0,
                                                height: 35.0,
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        16.0, 0.0, 16.0, 0.0),
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Rec_Teams) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                            builder: (context) =>
                                                FFButtonWidget(
                                              onPressed: () async {
                                                if ((currentUserDocument
                                                                ?.interests
                                                                .toList() ??
                                                            [])
                                                        .contains(Interests
                                                            .Archery) ==
                                                    true) {
                                                  await currentUserReference!
                                                      .update({
                                                    ...mapToFirestore(
                                                      {
                                                        'interests': FieldValue
                                                            .arrayRemove([
                                                          Interests.Archery
                                                              .serialize()
                                                        ]),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  _model.interest =
                                                      Interests.Archery;
                                                  _model.show = true;
                                                  safeSetState(() {});
                                                }
                                              },
                                              text: 'Archery',
                                              options: FFButtonOptions(
                                                width: 160.0,
                                                height: 35.0,
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        16.0, 0.0, 16.0, 0.0),
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: (currentUserDocument
                                                                    ?.interests
                                                                    .toList() ??
                                                                [])
                                                            .contains(Interests
                                                                .Archery) ==
                                                        true
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondary
                                                    : FlutterFlowTheme.of(
                                                            context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            AuthUserStreamWidget(
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .WebDev) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests.WebDev
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest =
                                                        Interests.WebDev;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'Web Development',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(Interests
                                                                  .WebDev) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondary,
                                                ),
                                              ),
                                            ),
                                            AuthUserStreamWidget(
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Appdev) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests.Appdev
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest =
                                                        Interests.Appdev;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'App Development',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(Interests
                                                                  .Appdev) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Programmer) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests.Programmer
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest =
                                                        Interests.Programmer;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'Programmer',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(Interests
                                                                  .Programmer) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondary,
                                                ),
                                              ),
                                            ),
                                            AuthUserStreamWidget(
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Robotics) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests.Robotics
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest =
                                                        Interests.Robotics;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'Robotics',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(Interests
                                                                  .Robotics) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            AuthUserStreamWidget(
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  await currentUserReference!
                                                      .update({
                                                    ...mapToFirestore(
                                                      {
                                                        'interests': FieldValue
                                                            .arrayUnion([
                                                          Interests.Aiart
                                                              .serialize()
                                                        ]),
                                                      },
                                                    ),
                                                  });
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Aiart) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests.Aiart
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest =
                                                        Interests.Aiart;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'Ai Art',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(
                                                                  Interests
                                                                      .Aiart) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondary,
                                                ),
                                              ),
                                            ),
                                            AuthUserStreamWidget(
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .VRGaming) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests.VRGaming
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest =
                                                        Interests.VRGaming;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'VR Gaming',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(Interests
                                                                  .VRGaming) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Hacking) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests.Hacking
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest =
                                                        Interests.Hacking;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'Hacking',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(Interests
                                                                  .Hacking) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondary,
                                                ),
                                              ),
                                            ),
                                            AuthUserStreamWidget(
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Audioprogramming) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests
                                                                    .Audioprogramming
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest = Interests
                                                        .Audioprogramming;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'Audio Programming',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(Interests
                                                                  .Audioprogramming) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            AuthUserStreamWidget(
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Gadgets) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests.Gadgets
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest =
                                                        Interests.Gadgets;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'Gadgets',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(Interests
                                                                  .Gadgets) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondary,
                                                ),
                                              ),
                                            ),
                                            AuthUserStreamWidget(
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Socialmedia) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests
                                                                    .Socialmedia
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest =
                                                        Interests.Socialmedia;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'Social Media',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(Interests
                                                                  .Socialmedia) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Stereos) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests.Stereos
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest =
                                                        Interests.Stereos;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'Stereos',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(Interests
                                                                  .Stereos) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondary,
                                                ),
                                              ),
                                            ),
                                            AuthUserStreamWidget(
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Electrical) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests.Stereos
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest =
                                                        Interests.Stereos;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'Electrical',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(Interests
                                                                  .Electrical) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            AuthUserStreamWidget(
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Troubleshooting) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests
                                                                    .Troubleshooting
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest = Interests
                                                        .Troubleshooting;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'Troubleshooting',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(Interests
                                                                  .Troubleshooting) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondary,
                                                ),
                                              ),
                                            ),
                                            AuthUserStreamWidget(
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Computernerds) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests
                                                                    .Computernerds
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest =
                                                        Interests.Computernerds;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'Computer Mods',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(Interests
                                                                  .Computernerds) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Coding) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests.Coding
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest =
                                                        Interests.Coding;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'Coding',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(Interests
                                                                  .Coding) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondary,
                                                ),
                                              ),
                                            ),
                                            AuthUserStreamWidget(
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Gaming) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests.Gaming
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest =
                                                        Interests.Gaming;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'Gaming',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(Interests
                                                                  .Gaming) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            AuthUserStreamWidget(
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(
                                                              Interests.Yoga) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests.Yoga
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest =
                                                        Interests.Yoga;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'Yoga',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(
                                                                  Interests
                                                                      .Yoga) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondary,
                                                ),
                                              ),
                                            ),
                                            AuthUserStreamWidget(
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Pilates) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests.Pilates
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest =
                                                        Interests.Pilates;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'Pilates',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(Interests
                                                                  .Pilates) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Jogging) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests.Jogging
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest =
                                                        Interests.Jogging;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'Jogging',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(Interests
                                                                  .Jogging) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondary,
                                                ),
                                              ),
                                            ),
                                            AuthUserStreamWidget(
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Meditation) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests.Meditation
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest =
                                                        Interests.Meditation;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'Meditation',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(Interests
                                                                  .Meditation) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            AuthUserStreamWidget(
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Physiotherapy) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests
                                                                    .Physiotherapy
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest =
                                                        Interests.Physiotherapy;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'Physiotherapy',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(Interests
                                                                  .Physiotherapy) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondary,
                                                ),
                                              ),
                                            ),
                                            AuthUserStreamWidget(
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Journaling) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests.Journaling
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest =
                                                        Interests.Journaling;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'Journaling',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(Interests
                                                                  .Journaling) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Frequencies) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests
                                                                    .Frequencies
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest =
                                                        Interests.Frequencies;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'Frequencies',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(Interests
                                                                  .Frequencies) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondary,
                                                ),
                                              ),
                                            ),
                                            AuthUserStreamWidget(
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Motivation) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests.Motivation
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest =
                                                        Interests.Motivation;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'Motivation',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(Interests
                                                                  .Motivation) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            AuthUserStreamWidget(
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Reflection) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests.Reflection
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest =
                                                        Interests.Reflection;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'Reflection',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(Interests
                                                                  .Reflection) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondary,
                                                ),
                                              ),
                                            ),
                                            AuthUserStreamWidget(
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Massage) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests.Massage
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest =
                                                        Interests.Massage;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'Massage',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(Interests
                                                                  .Massage) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Chiropractic) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests
                                                                    .Chiropractic
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest =
                                                        Interests.Chiropractic;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'Chiropractic',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(Interests
                                                                  .Chiropractic) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondary,
                                                ),
                                              ),
                                            ),
                                            AuthUserStreamWidget(
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Coldplunges) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests
                                                                    .Coldplunges
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest =
                                                        Interests.Coldplunges;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'Coldplunges',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(Interests
                                                                  .Coldplunges) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            AuthUserStreamWidget(
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Nutrition) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests.Nutrition
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest =
                                                        Interests.Nutrition;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'Nutrition',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(Interests
                                                                  .Nutrition) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondary,
                                                ),
                                              ),
                                            ),
                                            AuthUserStreamWidget(
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Herbal) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests.Herbal
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest =
                                                        Interests.Herbal;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'Herbal',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(Interests
                                                                  .Herbal) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Suppliments) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests
                                                                    .Suppliments
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest =
                                                        Interests.Suppliments;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'Suppliments',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(Interests
                                                                  .Suppliments) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondary,
                                                ),
                                              ),
                                            ),
                                            AuthUserStreamWidget(
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Self_care) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests.Self_care
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest =
                                                        Interests.Self_care;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'Self-care',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(Interests
                                                                  .Self_care) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            AuthUserStreamWidget(
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Reiki) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests.Reiki
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest =
                                                        Interests.Reiki;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'Reiki',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(
                                                                  Interests
                                                                      .Reiki) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondary,
                                                ),
                                              ),
                                            ),
                                            AuthUserStreamWidget(
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Manifestation) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests
                                                                    .Manifestation
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest =
                                                        Interests.Manifestation;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'Manifestation',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(Interests
                                                                  .Manifestation) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Addiction) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests.Addiction
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest =
                                                        Interests.Addiction;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'Addictions',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(Interests
                                                                  .Addiction) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondary,
                                                ),
                                              ),
                                            ),
                                            AuthUserStreamWidget(
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Support) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests.Support
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest =
                                                        Interests.Support;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'Support',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(Interests
                                                                  .Support) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            AuthUserStreamWidget(
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .survivalist) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests
                                                                .survivalist
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest =
                                                        Interests.survivalist;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'Survivalist',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(Interests
                                                                  .survivalist) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondary,
                                                ),
                                              ),
                                            ),
                                            AuthUserStreamWidget(
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  if ((currentUserDocument
                                                                  ?.interests
                                                                  .toList() ??
                                                              [])
                                                          .contains(Interests
                                                              .Volunteering) ==
                                                      true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'interests':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            Interests
                                                                    .Volunteering
                                                                .serialize()
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    _model.interest =
                                                        Interests.Volunteering;
                                                    _model.show = true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                text: 'Volunteering',
                                                options: FFButtonOptions(
                                                  width: 160.0,
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: (currentUserDocument
                                                                      ?.interests
                                                                      .toList() ??
                                                                  [])
                                                              .contains(Interests
                                                                  .Volunteering) ==
                                                          true
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .secondary
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  elevation: 3.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .chatBubbleBlue,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                  hoverColor:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                        ],
                      ),
                    ),
                  ),
                if (_model.show == true)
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
                              _model.inter =
                                  InterestskilllevelRecord.getDocumentFromData(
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
                                                        Skill.intermediate.name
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
                                    'interestskilllevel': FieldValue.arrayUnion(
                                        [_model.inter?.reference]),
                                  },
                                ),
                              });
                              safeSetState(() {
                                _model.radioButtonValueController?.reset();
                              });
                              _model.show = false;
                              safeSetState(() {});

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
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 30.0),
                  child: FFButtonWidget(
                    onPressed: () async {
                      context.pushNamed(HomeWidget.routeName);
                    },
                    text: 'Done',
                    options: FFButtonOptions(
                      width: 170.0,
                      height: 50.0,
                      padding:
                          EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                      iconPadding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                      color: FlutterFlowTheme.of(context).accent1,
                      textStyle:
                          FlutterFlowTheme.of(context).titleSmall.override(
                        fontFamily: 'goldman',
                        color: FlutterFlowTheme.of(context).warning,
                        fontSize: 20.0,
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
                        color: FlutterFlowTheme.of(context).warning,
                        width: 3.0,
                      ),
                      borderRadius: BorderRadius.circular(8.0),
                      hoverColor: FlutterFlowTheme.of(context).accent1,
                      hoverTextColor: FlutterFlowTheme.of(context).primaryText,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
