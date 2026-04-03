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
import 'tech_model.dart';
export 'tech_model.dart';

class TechWidget extends StatefulWidget {
  const TechWidget({
    super.key,
    this.signup,
    this.help,
  });

  final bool? signup;
  final DocumentReference? help;

  static String routeName = 'tech';
  static String routePath = '/tech';

  @override
  State<TechWidget> createState() => _TechWidgetState();
}

class _TechWidgetState extends State<TechWidget> {
  late TechModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TechModel());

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
                    padding: EdgeInsets.all(14.0),
                    child: Text(
                      'What are you into?',
                      textAlign: TextAlign.center,
                      style: FlutterFlowTheme.of(context).displaySmall.override(
                            fontFamily: 'goldman',
                            fontSize: 32.0,
                            letterSpacing: 0.0,
                          ),
                    ),
                  ),
                  if (_model.skill == false)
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
                                                    .contains(
                                                        Interests.WebDev) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.WebDev
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skill = true;
                                              _model.interest =
                                                  Interests.WebDev;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Web Development',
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
                                                            Interests.WebDev) ==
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
                                            _model.skill = true;
                                            _model.interest = Interests.Appdev;
                                            safeSetState(() {});
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.Appdev) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.WebDev
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skill = true;
                                              _model.interest =
                                                  Interests.Appdev;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'App Development',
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
                                                            Interests.Appdev) ==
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
                                            _model.skill = true;
                                            _model.interest =
                                                Interests.Programmer;
                                            safeSetState(() {});
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.WebDev) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.WebDev
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skill = true;
                                              _model.interest =
                                                  Interests.WebDev;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Programmer',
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
                                                            .Programmer) ==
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
                                            _model.skill = true;
                                            _model.interest =
                                                Interests.Robotics;
                                            safeSetState(() {});
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.WebDev) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.WebDev
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skill = true;
                                              _model.interest =
                                                  Interests.WebDev;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Robotics',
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
                                                            .Robotics) ==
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
                                            _model.skill = true;
                                            _model.interest = Interests.Aiart;
                                            safeSetState(() {});
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.WebDev) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.WebDev
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skill = true;
                                              _model.interest =
                                                  Interests.WebDev;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Ai Art',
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
                                                            Interests.Aiart) ==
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
                                            _model.skill = true;
                                            _model.interest =
                                                Interests.VRGaming;
                                            safeSetState(() {});
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.WebDev) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.WebDev
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skill = true;
                                              _model.interest =
                                                  Interests.WebDev;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'VR Gaming',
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
                                                            .VRGaming) ==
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
                                            _model.skill = true;
                                            _model.interest = Interests.Hacking;
                                            safeSetState(() {});
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.WebDev) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.WebDev
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skill = true;
                                              _model.interest =
                                                  Interests.WebDev;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Hacking',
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
                                                            .Hacking) ==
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
                                            _model.skill = true;
                                            _model.interest =
                                                Interests.Audioprogramming;
                                            safeSetState(() {});
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.WebDev) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.WebDev
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skill = true;
                                              _model.interest =
                                                  Interests.WebDev;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Audio Programming',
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
                                                            .Audioprogramming) ==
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
                                            _model.skill = true;
                                            _model.interest = Interests.Gadgets;
                                            safeSetState(() {});
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.WebDev) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.WebDev
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skill = true;
                                              _model.interest =
                                                  Interests.WebDev;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Gadgets',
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
                                                            .Gadgets) ==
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
                                            _model.skill = true;
                                            _model.interest =
                                                Interests.Socialmedia;
                                            safeSetState(() {});
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.WebDev) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.WebDev
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skill = true;
                                              _model.interest =
                                                  Interests.WebDev;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Social Media',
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
                                                            .Socialmedia) ==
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
                                            _model.skill = true;
                                            _model.interest = Interests.Stereos;
                                            safeSetState(() {});
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.WebDev) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.WebDev
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skill = true;
                                              _model.interest =
                                                  Interests.WebDev;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Stereos',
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
                                                            .Stereos) ==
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
                                            _model.skill = true;
                                            _model.interest =
                                                Interests.Electrical;
                                            safeSetState(() {});
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.WebDev) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.WebDev
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skill = true;
                                              _model.interest =
                                                  Interests.WebDev;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Electrical',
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
                                                            .Electrical) ==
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
                                            _model.skill = true;
                                            _model.interest =
                                                Interests.Troubleshooting;
                                            safeSetState(() {});
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.WebDev) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.WebDev
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skill = true;
                                              _model.interest =
                                                  Interests.WebDev;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Troubleshooting',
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
                                                            .Troubleshooting) ==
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
                                            _model.skill = true;
                                            _model.interest =
                                                Interests.Computernerds;
                                            safeSetState(() {});
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.WebDev) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.WebDev
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skill = true;
                                              _model.interest =
                                                  Interests.WebDev;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Computer Mods',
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
                                                            .Computernerds) ==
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
                                            _model.skill = true;
                                            _model.interest = Interests.Coding;
                                            safeSetState(() {});
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.WebDev) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.WebDev
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skill = true;
                                              _model.interest =
                                                  Interests.WebDev;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Coding',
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
                                                            Interests.Coding) ==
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
                                            _model.skill = true;
                                            _model.interest = Interests.Gaming;
                                            safeSetState(() {});
                                            if ((currentUserDocument?.interests
                                                            .toList() ??
                                                        [])
                                                    .contains(
                                                        Interests.WebDev) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.WebDev
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skill = true;
                                              _model.interest =
                                                  Interests.WebDev;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Gaming',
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
                                                            Interests.Gaming) ==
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
                                    WellnessWidget.routeName,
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
                    padding: EdgeInsets.all(12.0),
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
