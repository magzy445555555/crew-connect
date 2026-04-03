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
import 'sport_model.dart';
export 'sport_model.dart';

class SportWidget extends StatefulWidget {
  const SportWidget({
    super.key,
    this.siugnup,
    this.help,
  });

  final bool? siugnup;
  final DocumentReference? help;

  static String routeName = 'Sport';
  static String routePath = '/sport';

  @override
  State<SportWidget> createState() => _SportWidgetState();
}

class _SportWidgetState extends State<SportWidget> {
  late SportModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SportModel());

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
              controller: _model.columnController,
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Padding(
                    padding: EdgeInsets.all(14.0),
                    child: Container(
                      decoration: BoxDecoration(),
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Text(
                            'Pick a sport you like',
                            textAlign: TextAlign.center,
                            style: FlutterFlowTheme.of(context)
                                .displaySmall
                                .override(
                                  fontFamily: 'goldman',
                                  fontSize: 32.0,
                                  letterSpacing: 0.0,
                                ),
                          ),
                          if (widget.siugnup != null)
                            Text(
                              'You can add more later',
                              textAlign: TextAlign.center,
                              style: FlutterFlowTheme.of(context)
                                  .displaySmall
                                  .override(
                                    fontFamily: 'goldman',
                                    fontSize: 28.0,
                                    letterSpacing: 0.0,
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
                                                    .contains(
                                                        Interests.Soccer) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Soccer
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skillhiude = true;
                                              _model.interest =
                                                  Interests.Soccer;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Soccer',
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
                                                            Interests.Soccer) ==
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
                                                        Interests.Hockey) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Hockey
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skillhiude = true;
                                              _model.interest =
                                                  Interests.Hockey;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Hockey',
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
                                                            Interests.Hockey) ==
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
                                                        Interests.Basketball) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Basketball
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skillhiude = true;
                                              _model.interest =
                                                  Interests.Basketball;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Basketball',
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
                                                            .Basketball) ==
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
                                                        Interests.Baseball) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Baseball
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skillhiude = true;
                                              _model.interest =
                                                  Interests.Baseball;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Baseball',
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
                                                            .Baseball) ==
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
                                                        Interests.Rugby) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Rugby
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skillhiude = true;
                                              _model.interest = Interests.Rugby;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Rugby',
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
                                                            Interests.Rugby) ==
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
                                                        Interests.Volleyball) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Volleyball
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skillhiude = true;
                                              _model.interest =
                                                  Interests.Volleyball;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Volleyball',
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
                                                            .Volleyball) ==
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
                                                        Interests.Cricket) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Cricket
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skillhiude = true;
                                              _model.interest =
                                                  Interests.Cricket;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Cricket',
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
                                                            .Cricket) ==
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
                                                        Interests.Tennis) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Tennis
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skillhiude = true;
                                              _model.interest =
                                                  Interests.Tennis;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Tennis',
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
                                                            Interests.Tennis) ==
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
                                                        Interests.Track) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Track
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skillhiude = true;
                                              _model.interest = Interests.Track;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Track',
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
                                                            Interests.Track) ==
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
                                                        Interests.Football) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Football
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skillhiude = true;
                                              _model.interest =
                                                  Interests.Football;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Football',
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
                                                            .Football) ==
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
                                                        Interests.Badminton) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Badminton
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skillhiude = true;
                                              _model.interest =
                                                  Interests.Badminton;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Badminton',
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
                                                            .Badminton) ==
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
                                              _model.skillhiude = true;
                                              _model.interest =
                                                  Interests.MatrialArts;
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
                                                        Interests.Swimming) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Swimming
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skillhiude = true;
                                              _model.interest =
                                                  Interests.Swimming;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Swimming',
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
                                                            .Swimming) ==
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
                                                        Interests.Swimming) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Swimming
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skillhiude = true;
                                              _model.interest =
                                                  Interests.Running;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Running',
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
                                                            .Running) ==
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
                                                        Interests.Lacrosse) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Lacrosse
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skillhiude = true;
                                              _model.interest =
                                                  Interests.Lacrosse;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Lacrosse',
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
                                                            .Lacrosse) ==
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
                                                        Interests.Boxing) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Boxing
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skillhiude = true;
                                              _model.interest =
                                                  Interests.Boxing;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Boxing',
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
                                                            Interests.Boxing) ==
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
                                                    .contains(Interests.Golf) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Golf
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skillhiude = true;
                                              _model.interest = Interests.Golf;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Golf',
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
                                                            Interests.Golf) ==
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
                                                        Interests.Softball) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Softball
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skillhiude = true;
                                              _model.interest =
                                                  Interests.Softball;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Softball',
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
                                                            .Softball) ==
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
                                                        .Skateboarding) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Skateboarding
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skillhiude = true;
                                              _model.interest =
                                                  Interests.Skateboarding;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Skateboarding',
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
                                                            .Skateboarding) ==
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
                                                        Interests.Pickelball) ==
                                                true) {
                                              await currentUserReference!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'interests':
                                                        FieldValue.arrayRemove([
                                                      Interests.Pickelball
                                                          .serialize()
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              _model.skillhiude = true;
                                              _model.interest =
                                                  Interests.Pickelball;
                                              safeSetState(() {});
                                            }
                                          },
                                          text: 'Picketball',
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
                                                            .Pickelball) ==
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
                                              _model.skillhiude = true;
                                              _model.interest = Interests.Rodeo;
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
                                              _model.skillhiude = true;
                                              _model.interest =
                                                  Interests.Rock_Climbing;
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
                                              _model.skillhiude = true;
                                              _model.interest =
                                                  Interests.Rec_Teams;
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
                                              _model.skillhiude = true;
                                              _model.interest =
                                                  Interests.Snowboarding;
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
                                _model.inyter = InterestskilllevelRecord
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
                                              [_model.inyter?.reference]),
                                    },
                                  ),
                                });
                                safeSetState(() {
                                  _model.radioButtonValueController?.reset();
                                });
                                _model.skillhiude = false;
                                safeSetState(() {});
                                if (widget.siugnup == true) {
                                  context.pushNamed(
                                    ArtWidget.routeName,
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
                        context.pushNamed(InntestesexpandedWidget.routeName);
                      },
                      text: 'Done',
                      options: FFButtonOptions(
                        width: 120.0,
                        height: 40.0,
                        padding: EdgeInsetsDirectional.fromSTEB(
                            16.0, 0.0, 16.0, 0.0),
                        iconPadding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        color: FlutterFlowTheme.of(context).borderAndDivider,
                        textStyle:
                            FlutterFlowTheme.of(context).titleSmall.override(
                          fontFamily: 'goldman',
                          color: Colors.white,
                          fontSize: 22.0,
                          letterSpacing: 0.0,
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
