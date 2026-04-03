import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/schema/enums/enums.dart';
import '/components/menu_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'swapcategory_model.dart';
export 'swapcategory_model.dart';

class SwapcategoryWidget extends StatefulWidget {
  const SwapcategoryWidget({
    super.key,
    this.help,
  });

  final DocumentReference? help;

  static String routeName = 'swapcategory';
  static String routePath = '/swapcategory';

  @override
  State<SwapcategoryWidget> createState() => _SwapcategoryWidgetState();
}

class _SwapcategoryWidgetState extends State<SwapcategoryWidget> {
  late SwapcategoryModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SwapcategoryModel());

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
                      child: Text(
                        'What are looking for help with',
                        textAlign: TextAlign.center,
                        style:
                            FlutterFlowTheme.of(context).displaySmall.override(
                                  fontFamily: 'goldman',
                                  fontSize: 18.0,
                                  letterSpacing: 0.0,
                                ),
                      ),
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
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    FFButtonWidget(
                                      onPressed: () async {
                                        await widget.help!.update({
                                          ...mapToFirestore(
                                            {
                                              'swaps': FieldValue.arrayUnion([
                                                Swaps.painting.serialize()
                                              ]),
                                            },
                                          ),
                                        });
                                      },
                                      text: 'Painting',
                                      options: FFButtonOptions(
                                        width: 160.0,
                                        height: 35.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        hoverColor: FlutterFlowTheme.of(context)
                                            .secondary,
                                      ),
                                    ),
                                    FFButtonWidget(
                                      onPressed: () async {
                                        await widget.help!.update({
                                          ...mapToFirestore(
                                            {
                                              'swaps': FieldValue.arrayUnion([
                                                Swaps.mechanics.serialize()
                                              ]),
                                            },
                                          ),
                                        });
                                      },
                                      text: 'Mechanics',
                                      options: FFButtonOptions(
                                        width: 160.0,
                                        height: 35.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        hoverColor: FlutterFlowTheme.of(context)
                                            .secondary,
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
                                    FFButtonWidget(
                                      onPressed: () async {
                                        await widget.help!.update({
                                          ...mapToFirestore(
                                            {
                                              'swaps': FieldValue.arrayUnion([
                                                Swaps.concrete.serialize()
                                              ]),
                                            },
                                          ),
                                        });
                                      },
                                      text: 'Concrete',
                                      options: FFButtonOptions(
                                        width: 160.0,
                                        height: 35.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        hoverColor: FlutterFlowTheme.of(context)
                                            .secondary,
                                      ),
                                    ),
                                    FFButtonWidget(
                                      onPressed: () async {
                                        await widget.help!.update({
                                          ...mapToFirestore(
                                            {
                                              'swaps': FieldValue.arrayUnion([
                                                Swaps.flooring.serialize()
                                              ]),
                                            },
                                          ),
                                        });
                                      },
                                      text: 'Flooring',
                                      options: FFButtonOptions(
                                        width: 160.0,
                                        height: 35.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        hoverColor: FlutterFlowTheme.of(context)
                                            .secondary,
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
                                        await widget.help!.update({
                                          ...mapToFirestore(
                                            {
                                              'swaps': FieldValue.arrayUnion([
                                                Swaps.woodworking.serialize()
                                              ]),
                                            },
                                          ),
                                        });
                                      },
                                      text: 'Woodworking',
                                      options: FFButtonOptions(
                                        width: 160.0,
                                        height: 35.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        hoverColor: FlutterFlowTheme.of(context)
                                            .secondary,
                                      ),
                                    ),
                                    FFButtonWidget(
                                      onPressed: () async {
                                        await widget.help!.update({
                                          ...mapToFirestore(
                                            {
                                              'swaps': FieldValue.arrayUnion([
                                                Swaps.landscaping.serialize()
                                              ]),
                                            },
                                          ),
                                        });
                                      },
                                      text: 'Landscaping',
                                      options: FFButtonOptions(
                                        width: 160.0,
                                        height: 35.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        hoverColor: FlutterFlowTheme.of(context)
                                            .secondary,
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
                                    FFButtonWidget(
                                      onPressed: () async {
                                        await widget.help!.update({
                                          ...mapToFirestore(
                                            {
                                              'swaps': FieldValue.arrayUnion([
                                                Swaps.childcare.serialize()
                                              ]),
                                            },
                                          ),
                                        });
                                      },
                                      text: 'Child Care',
                                      options: FFButtonOptions(
                                        width: 160.0,
                                        height: 35.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        hoverColor: FlutterFlowTheme.of(context)
                                            .secondary,
                                      ),
                                    ),
                                    FFButtonWidget(
                                      onPressed: () async {
                                        await widget.help!.update({
                                          ...mapToFirestore(
                                            {
                                              'swaps': FieldValue.arrayUnion([
                                                Swaps.tutoring.serialize()
                                              ]),
                                            },
                                          ),
                                        });
                                      },
                                      text: 'Tutoring',
                                      options: FFButtonOptions(
                                        width: 160.0,
                                        height: 35.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        hoverColor: FlutterFlowTheme.of(context)
                                            .secondary,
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
                                        await widget.help!.update({
                                          ...mapToFirestore(
                                            {
                                              'swaps': FieldValue.arrayUnion([
                                                Swaps.movinghelp.serialize()
                                              ]),
                                            },
                                          ),
                                        });
                                      },
                                      text: 'Moving Help',
                                      options: FFButtonOptions(
                                        width: 160.0,
                                        height: 35.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        hoverColor: FlutterFlowTheme.of(context)
                                            .secondary,
                                      ),
                                    ),
                                    FFButtonWidget(
                                      onPressed: () async {
                                        await widget.help!.update({
                                          ...mapToFirestore(
                                            {
                                              'swaps': FieldValue.arrayUnion([
                                                Swaps.bookkeeping.serialize()
                                              ]),
                                            },
                                          ),
                                        });
                                      },
                                      text: 'Bookkeeping',
                                      options: FFButtonOptions(
                                        width: 160.0,
                                        height: 35.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        hoverColor: FlutterFlowTheme.of(context)
                                            .secondary,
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
                                    FFButtonWidget(
                                      onPressed: () async {
                                        await widget.help!.update({
                                          ...mapToFirestore(
                                            {
                                              'swaps': FieldValue.arrayUnion([
                                                Swaps.fitnesstraining
                                                    .serialize()
                                              ]),
                                            },
                                          ),
                                        });
                                      },
                                      text: 'Fitness Training',
                                      options: FFButtonOptions(
                                        width: 160.0,
                                        height: 35.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        hoverColor: FlutterFlowTheme.of(context)
                                            .secondary,
                                      ),
                                    ),
                                    FFButtonWidget(
                                      onPressed: () async {
                                        await widget.help!.update({
                                          ...mapToFirestore(
                                            {
                                              'swaps': FieldValue.arrayUnion(
                                                  [Swaps.sewing.serialize()]),
                                            },
                                          ),
                                        });
                                      },
                                      text: 'Sewing/Alterations',
                                      options: FFButtonOptions(
                                        width: 160.0,
                                        height: 35.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        hoverColor: FlutterFlowTheme.of(context)
                                            .secondary,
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
                                        await widget.help!.update({
                                          ...mapToFirestore(
                                            {
                                              'swaps': FieldValue.arrayUnion([
                                                Swaps.drywalling.serialize()
                                              ]),
                                            },
                                          ),
                                        });
                                      },
                                      text: 'Drywalling',
                                      options: FFButtonOptions(
                                        width: 160.0,
                                        height: 35.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        hoverColor: FlutterFlowTheme.of(context)
                                            .secondary,
                                      ),
                                    ),
                                    FFButtonWidget(
                                      onPressed: () async {
                                        await widget.help!.update({
                                          ...mapToFirestore(
                                            {
                                              'swaps': FieldValue.arrayUnion(
                                                  [Swaps.roofing.serialize()]),
                                            },
                                          ),
                                        });
                                      },
                                      text: 'Roofing',
                                      options: FFButtonOptions(
                                        width: 160.0,
                                        height: 35.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        hoverColor: FlutterFlowTheme.of(context)
                                            .secondary,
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
                                    FFButtonWidget(
                                      onPressed: () async {
                                        await widget.help!.update({
                                          ...mapToFirestore(
                                            {
                                              'swaps': FieldValue.arrayUnion(
                                                  [Swaps.decking.serialize()]),
                                            },
                                          ),
                                        });
                                      },
                                      text: 'Decking',
                                      options: FFButtonOptions(
                                        width: 160.0,
                                        height: 35.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        hoverColor: FlutterFlowTheme.of(context)
                                            .secondary,
                                      ),
                                    ),
                                    FFButtonWidget(
                                      onPressed: () async {
                                        await widget.help!.update({
                                          ...mapToFirestore(
                                            {
                                              'swaps': FieldValue.arrayUnion(
                                                  [Swaps.fences.serialize()]),
                                            },
                                          ),
                                        });
                                      },
                                      text: 'Fences',
                                      options: FFButtonOptions(
                                        width: 160.0,
                                        height: 35.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        hoverColor: FlutterFlowTheme.of(context)
                                            .secondary,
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
                                        await widget.help!.update({
                                          ...mapToFirestore(
                                            {
                                              'swaps': FieldValue.arrayUnion([
                                                Swaps.pressurewashing
                                                    .serialize()
                                              ]),
                                            },
                                          ),
                                        });
                                      },
                                      text: 'Pressurewashing',
                                      options: FFButtonOptions(
                                        width: 160.0,
                                        height: 35.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        hoverColor: FlutterFlowTheme.of(context)
                                            .secondary,
                                      ),
                                    ),
                                    FFButtonWidget(
                                      onPressed: () async {
                                        await widget.help!.update({
                                          ...mapToFirestore(
                                            {
                                              'swaps': FieldValue.arrayUnion([
                                                Swaps.carpentry.serialize()
                                              ]),
                                            },
                                          ),
                                        });
                                      },
                                      text: 'Carpentry',
                                      options: FFButtonOptions(
                                        width: 160.0,
                                        height: 35.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        hoverColor: FlutterFlowTheme.of(context)
                                            .secondary,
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
                                    FFButtonWidget(
                                      onPressed: () async {
                                        await widget.help!.update({
                                          ...mapToFirestore(
                                            {
                                              'swaps': FieldValue.arrayUnion([
                                                Swaps.plumbing.serialize()
                                              ]),
                                            },
                                          ),
                                        });
                                      },
                                      text: 'Plumbing',
                                      options: FFButtonOptions(
                                        width: 160.0,
                                        height: 35.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        hoverColor: FlutterFlowTheme.of(context)
                                            .secondary,
                                      ),
                                    ),
                                    FFButtonWidget(
                                      onPressed: () async {
                                        await widget.help!.update({
                                          ...mapToFirestore(
                                            {
                                              'swaps': FieldValue.arrayUnion([
                                                Swaps.electrical.serialize()
                                              ]),
                                            },
                                          ),
                                        });
                                      },
                                      text: 'Electrical',
                                      options: FFButtonOptions(
                                        width: 160.0,
                                        height: 35.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        hoverColor: FlutterFlowTheme.of(context)
                                            .secondary,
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
                                        await widget.help!.update({
                                          ...mapToFirestore(
                                            {
                                              'swaps': FieldValue.arrayUnion(
                                                  [Swaps.welding.serialize()]),
                                            },
                                          ),
                                        });
                                      },
                                      text: 'Welding',
                                      options: FFButtonOptions(
                                        width: 160.0,
                                        height: 35.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        hoverColor: FlutterFlowTheme.of(context)
                                            .secondary,
                                      ),
                                    ),
                                    FFButtonWidget(
                                      onPressed: () async {
                                        await widget.help!.update({
                                          ...mapToFirestore(
                                            {
                                              'swaps': FieldValue.arrayUnion([
                                                Swaps.solarpanels.serialize()
                                              ]),
                                            },
                                          ),
                                        });
                                      },
                                      text: 'Solarpanels',
                                      options: FFButtonOptions(
                                        width: 160.0,
                                        height: 35.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        hoverColor: FlutterFlowTheme.of(context)
                                            .secondary,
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
                                          await widget.help!.update({
                                            ...mapToFirestore(
                                              {
                                                'swaps': FieldValue.arrayUnion([
                                                  Swaps.snowremoval.serialize()
                                                ]),
                                              },
                                            ),
                                          });
                                        },
                                        text: 'Snow Removal',
                                        options: FFButtonOptions(
                                          width: 160.0,
                                          height: 35.0,
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  16.0, 0.0, 16.0, 0.0),
                                          iconPadding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 0.0),
                                          color: (currentUserDocument?.interests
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
                                    ),
                                    FFButtonWidget(
                                      onPressed: () async {
                                        await widget.help!.update({
                                          ...mapToFirestore(
                                            {
                                              'swaps': FieldValue.arrayUnion([
                                                Swaps.webdesign.serialize()
                                              ]),
                                            },
                                          ),
                                        });
                                      },
                                      text: 'Web Design',
                                      options: FFButtonOptions(
                                        width: 160.0,
                                        height: 35.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        hoverColor: FlutterFlowTheme.of(context)
                                            .secondary,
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
                                        await widget.help!.update({
                                          ...mapToFirestore(
                                            {
                                              'swaps': FieldValue.arrayUnion([
                                                Swaps.photography.serialize()
                                              ]),
                                            },
                                          ),
                                        });
                                      },
                                      text: 'Photography',
                                      options: FFButtonOptions(
                                        width: 160.0,
                                        height: 35.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        hoverColor: FlutterFlowTheme.of(context)
                                            .secondary,
                                      ),
                                    ),
                                    AuthUserStreamWidget(
                                      builder: (context) => FFButtonWidget(
                                        onPressed: () async {
                                          await widget.help!.update({
                                            ...mapToFirestore(
                                              {
                                                'swaps': FieldValue.arrayUnion([
                                                  Swaps.petsitting.serialize()
                                                ]),
                                              },
                                            ),
                                          });
                                        },
                                        text: 'Pet Sitting',
                                        options: FFButtonOptions(
                                          width: 160.0,
                                          height: 35.0,
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  16.0, 0.0, 16.0, 0.0),
                                          iconPadding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 0.0),
                                          color: (currentUserDocument?.interests
                                                              .toList() ??
                                                          [])
                                                      .contains(
                                                          Interests.welding) ==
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
                                    FFButtonWidget(
                                      onPressed: () async {
                                        await widget.help!.update({
                                          ...mapToFirestore(
                                            {
                                              'swaps': FieldValue.arrayUnion([
                                                Swaps.junkremoval.serialize()
                                              ]),
                                            },
                                          ),
                                        });
                                      },
                                      text: 'Junk Removal',
                                      options: FFButtonOptions(
                                        width: 160.0,
                                        height: 35.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        hoverColor: FlutterFlowTheme.of(context)
                                            .secondary,
                                      ),
                                    ),
                                    FFButtonWidget(
                                      onPressed: () async {
                                        await widget.help!.update({
                                          ...mapToFirestore(
                                            {
                                              'swaps': FieldValue.arrayUnion([
                                                Swaps.insulating.serialize()
                                              ]),
                                            },
                                          ),
                                        });
                                      },
                                      text: 'Insulating',
                                      options: FFButtonOptions(
                                        width: 160.0,
                                        height: 35.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        hoverColor: FlutterFlowTheme.of(context)
                                            .secondary,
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
                                        await widget.help!.update({
                                          ...mapToFirestore(
                                            {
                                              'swaps': FieldValue.arrayUnion(
                                                  [Swaps.framing.serialize()]),
                                            },
                                          ),
                                        });
                                      },
                                      text: 'Framing',
                                      options: FFButtonOptions(
                                        width: 160.0,
                                        height: 35.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        hoverColor: FlutterFlowTheme.of(context)
                                            .secondary,
                                      ),
                                    ),
                                    FFButtonWidget(
                                      onPressed: () async {
                                        await widget.help!.update({
                                          ...mapToFirestore(
                                            {
                                              'swaps': FieldValue.arrayUnion([
                                                Swaps.upholstery.serialize()
                                              ]),
                                            },
                                          ),
                                        });
                                      },
                                      text: 'Upholstery',
                                      options: FFButtonOptions(
                                        width: 160.0,
                                        height: 35.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        hoverColor: FlutterFlowTheme.of(context)
                                            .secondary,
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
                                    FFButtonWidget(
                                      onPressed: () async {
                                        await widget.help!.update({
                                          ...mapToFirestore(
                                            {
                                              'swaps': FieldValue.arrayUnion([
                                                Swaps.accounting.serialize()
                                              ]),
                                            },
                                          ),
                                        });
                                      },
                                      text: 'Accounting',
                                      options: FFButtonOptions(
                                        width: 160.0,
                                        height: 35.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        hoverColor: FlutterFlowTheme.of(context)
                                            .secondary,
                                      ),
                                    ),
                                    FFButtonWidget(
                                      onPressed: () async {
                                        await widget.help!.update({
                                          ...mapToFirestore(
                                            {
                                              'swaps': FieldValue.arrayUnion(
                                                  [Swaps.cooking.serialize()]),
                                            },
                                          ),
                                        });
                                      },
                                      text: 'Cooking',
                                      options: FFButtonOptions(
                                        width: 160.0,
                                        height: 35.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        hoverColor: FlutterFlowTheme.of(context)
                                            .secondary,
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
                                        await widget.help!.update({
                                          ...mapToFirestore(
                                            {
                                              'swaps': FieldValue.arrayUnion([
                                                Swaps.musiclessons.serialize()
                                              ]),
                                            },
                                          ),
                                        });
                                      },
                                      text: 'Music Lessons',
                                      options: FFButtonOptions(
                                        width: 160.0,
                                        height: 35.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        hoverColor: FlutterFlowTheme.of(context)
                                            .secondary,
                                      ),
                                    ),
                                    FFButtonWidget(
                                      onPressed: () async {
                                        await widget.help!.update({
                                          ...mapToFirestore(
                                            {
                                              'swaps': FieldValue.arrayUnion(
                                                  [Swaps.massage.serialize()]),
                                            },
                                          ),
                                        });
                                      },
                                      text: 'Massage',
                                      options: FFButtonOptions(
                                        width: 160.0,
                                        height: 35.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        hoverColor: FlutterFlowTheme.of(context)
                                            .secondary,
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
                                    FFButtonWidget(
                                      onPressed: () async {
                                        await widget.help!.update({
                                          ...mapToFirestore(
                                            {
                                              'swaps': FieldValue.arrayUnion([
                                                Swaps.treeremoval.serialize()
                                              ]),
                                            },
                                          ),
                                        });
                                      },
                                      text: 'Tree Removal',
                                      options: FFButtonOptions(
                                        width: 160.0,
                                        height: 35.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        hoverColor: FlutterFlowTheme.of(context)
                                            .secondary,
                                      ),
                                    ),
                                    FFButtonWidget(
                                      onPressed: () async {
                                        await widget.help!.update({
                                          ...mapToFirestore(
                                            {
                                              'swaps': FieldValue.arrayUnion([
                                                Swaps.renovations.serialize()
                                              ]),
                                            },
                                          ),
                                        });
                                      },
                                      text: 'Renovations',
                                      options: FFButtonOptions(
                                        width: 160.0,
                                        height: 35.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        hoverColor: FlutterFlowTheme.of(context)
                                            .secondary,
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
                  Padding(
                    padding: EdgeInsets.all(14.0),
                    child: FFButtonWidget(
                      onPressed: () async {
                        context.pushNamed(
                          SwappageWidget.routeName,
                          queryParameters: {
                            'help': serializeParam(
                              widget.help,
                              ParamType.DocumentReference,
                            ),
                          }.withoutNulls,
                        );
                      },
                      text: 'Done',
                      options: FFButtonOptions(
                        width: 259.0,
                        height: 40.0,
                        padding: EdgeInsetsDirectional.fromSTEB(
                            16.0, 0.0, 16.0, 0.0),
                        iconPadding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        color: FlutterFlowTheme.of(context).chatBubbleBlue,
                        textStyle:
                            FlutterFlowTheme.of(context).titleSmall.override(
                          fontFamily: 'goldman',
                          color: FlutterFlowTheme.of(context).warning,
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
                          color: FlutterFlowTheme.of(context).alternate,
                          width: 3.0,
                        ),
                        borderRadius: BorderRadius.circular(16.0),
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
