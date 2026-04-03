import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/schema/enums/enums.dart';
import '/components/menu_widget.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/random_data_util.dart' as random_data;
import '/index.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'homepage_model.dart';
export 'homepage_model.dart';

class HomepageWidget extends StatefulWidget {
  const HomepageWidget({super.key});

  static String routeName = 'homepage';
  static String routePath = '/homepage';

  @override
  State<HomepageWidget> createState() => _HomepageWidgetState();
}

class _HomepageWidgetState extends State<HomepageWidget>
    with TickerProviderStateMixin {
  late HomepageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HomepageModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.del = await queryLobbyRecordOnce(
        queryBuilder: (lobbyRecord) => lobbyRecord.where(
          'Gameplayers',
          arrayContains: currentUserReference,
        ),
      );
      await _model.del!.lastOrNull!.reference.delete();
      while (_model.del!.length > 0) {
        await _model.del!.lastOrNull!.reference.delete();
      }
    });

    animationsMap.addAll({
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
      'buttonOnPageLoadAnimation1': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 50.0.ms,
            duration: 300.0.ms,
            begin: Offset(0.0, 50.0),
            end: Offset(0.0, 0.0),
          ),
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 50.0.ms,
            duration: 300.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          ShimmerEffect(
            curve: Curves.easeInOut,
            delay: 50.0.ms,
            duration: 1280.0.ms,
            color: Color(0x80FFFFFF),
            angle: 0.524,
          ),
        ],
      ),
      'buttonOnPageLoadAnimation2': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 100.0.ms,
            duration: 640.0.ms,
            begin: Offset(0.0, 50.0),
            end: Offset(0.0, 0.0),
          ),
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 100.0.ms,
            duration: 640.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          ShimmerEffect(
            curve: Curves.easeInOut,
            delay: 100.0.ms,
            duration: 1310.0.ms,
            color: Color(0x80FFFFFF),
            angle: 0.524,
          ),
        ],
      ),
      'buttonOnPageLoadAnimation3': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 150.0.ms,
            duration: 640.0.ms,
            begin: Offset(0.0, 50.0),
            end: Offset(0.0, 0.0),
          ),
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 150.0.ms,
            duration: 640.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          ShimmerEffect(
            curve: Curves.easeInOut,
            delay: 150.0.ms,
            duration: 1210.0.ms,
            color: Color(0x80FFFFFF),
            angle: 0.524,
          ),
        ],
      ),
      'buttonOnPageLoadAnimation4': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 200.0.ms,
            duration: 650.0.ms,
            begin: Offset(0.0, 50.0),
            end: Offset(0.0, 0.0),
          ),
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 200.0.ms,
            duration: 650.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          ShimmerEffect(
            curve: Curves.easeInOut,
            delay: 200.0.ms,
            duration: 1280.0.ms,
            color: Color(0x80FFFFFF),
            angle: 0.524,
          ),
        ],
      ),
      'buttonOnPageLoadAnimation5': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 250.0.ms,
            duration: 650.0.ms,
            begin: Offset(0.0, 50.0),
            end: Offset(0.0, 0.0),
          ),
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 250.0.ms,
            duration: 650.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          ShimmerEffect(
            curve: Curves.easeInOut,
            delay: 250.0.ms,
            duration: 1230.0.ms,
            color: Color(0x80FFFFFF),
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
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(4.0, 0.0, 10.0, 0.0),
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
            controller: _model.columnController,
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                Container(
                  width: 395.0,
                  height: 751.7,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: Image.asset(
                        'assets/images/titties.jpg',
                      ).image,
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 10.0, 0.0, 0.0),
                        child: Text(
                          'LAUGH LINES',
                          textAlign: TextAlign.center,
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'super',
                            color: FlutterFlowTheme.of(context).line,
                            fontSize: 38.0,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w600,
                            shadows: [
                              Shadow(
                                color: FlutterFlowTheme.of(context).accent4,
                                offset: Offset(4.0, 4.0),
                                blurRadius: 2.0,
                              ),
                              Shadow(
                                color: FlutterFlowTheme.of(context).primaryText,
                                offset: Offset(2.0, 2.0),
                                blurRadius: 2.0,
                              )
                            ],
                          ),
                        ).animateOnPageLoad(
                            animationsMap['textOnPageLoadAnimation']!),
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            0.0, 300.0, 0.0, 0.0),
                        child: FFButtonWidget(
                          onPressed: () async {
                            _model.blind = await queryBlindsidedRecordOnce(
                              singleRecord: true,
                            ).then((s) => s.firstOrNull);

                            var lobbyRecordReference =
                                LobbyRecord.collection.doc();
                            await lobbyRecordReference.set({
                              ...createLobbyRecordData(
                                player1: currentUserReference,
                                card1: _model.blind?.c1.elementAtOrNull(
                                    random_data.randomInteger(
                                        0, _model.blind!.c1.length)),
                                card2: _model.blind?.c2.elementAtOrNull(
                                    random_data.randomInteger(
                                        0, _model.blind!.c2.length)),
                                card3: _model.blind?.c3.elementAtOrNull(
                                    random_data.randomInteger(
                                        0, _model.blind!.c3.length)),
                                card4: _model.blind?.c4.elementAtOrNull(
                                    random_data.randomInteger(
                                        0, _model.blind!.c4.length)),
                                card5: _model.blind?.c5.elementAtOrNull(
                                    random_data.randomInteger(
                                        0, _model.blind!.c5.length)),
                                gametype: Gametype.LaughLines,
                              ),
                              ...mapToFirestore(
                                {
                                  'Gameplayers': [currentUserReference],
                                },
                              ),
                            });
                            _model.game1 = LobbyRecord.getDocumentFromData({
                              ...createLobbyRecordData(
                                player1: currentUserReference,
                                card1: _model.blind?.c1.elementAtOrNull(
                                    random_data.randomInteger(
                                        0, _model.blind!.c1.length)),
                                card2: _model.blind?.c2.elementAtOrNull(
                                    random_data.randomInteger(
                                        0, _model.blind!.c2.length)),
                                card3: _model.blind?.c3.elementAtOrNull(
                                    random_data.randomInteger(
                                        0, _model.blind!.c3.length)),
                                card4: _model.blind?.c4.elementAtOrNull(
                                    random_data.randomInteger(
                                        0, _model.blind!.c4.length)),
                                card5: _model.blind?.c5.elementAtOrNull(
                                    random_data.randomInteger(
                                        0, _model.blind!.c5.length)),
                                gametype: Gametype.LaughLines,
                              ),
                              ...mapToFirestore(
                                {
                                  'Gameplayers': [currentUserReference],
                                },
                              ),
                            }, lobbyRecordReference);

                            context.pushNamed(
                              WaitingWidget.routeName,
                              queryParameters: {
                                'lob': serializeParam(
                                  _model.game1?.reference,
                                  ParamType.DocumentReference,
                                ),
                                'lobby': serializeParam(
                                  _model.game1,
                                  ParamType.Document,
                                ),
                              }.withoutNulls,
                              extra: <String, dynamic>{
                                'lobby': _model.game1,
                              },
                            );

                            safeSetState(() {});
                          },
                          text: 'LAUGH LINES',
                          options: FFButtonOptions(
                            width: 300.0,
                            height: 50.0,
                            padding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 0.0, 16.0, 0.0),
                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            color: Color(0x8E0C20E1),
                            textStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .override(
                              fontFamily: 'goldman',
                              color: Colors.white,
                              fontSize: 24.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w600,
                              shadows: [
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
                              color: FlutterFlowTheme.of(context).accent3,
                              width: 3.0,
                            ),
                            borderRadius: BorderRadius.circular(14.0),
                          ),
                        ).animateOnPageLoad(
                            animationsMap['buttonOnPageLoadAnimation1']!),
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 10.0, 0.0, 0.0),
                        child: FFButtonWidget(
                          onPressed: () async {
                            _model.friend = await queryFriendsidedRecordOnce(
                              singleRecord: true,
                            ).then((s) => s.firstOrNull);
                            _model.theme = await queryThemeRecordOnce(
                              singleRecord: true,
                            ).then((s) => s.firstOrNull);

                            var lobbyRecordReference =
                                LobbyRecord.collection.doc();
                            await lobbyRecordReference.set({
                              ...createLobbyRecordData(
                                player1: currentUserReference,
                                card1: _model.friend?.c1.elementAtOrNull(
                                    random_data.randomInteger(
                                        0, _model.friend!.c1.length)),
                                card2: _model.friend?.c2
                                    .elementAtOrNull(_model.friend!.c2.length),
                                card3: _model.friend?.c3.elementAtOrNull(
                                    random_data.randomInteger(
                                        0, _model.friend!.c3.length)),
                                card4: _model.friend?.c4.elementAtOrNull(
                                    random_data.randomInteger(
                                        0, _model.friend!.c4.length)),
                                card5: _model.friend?.c5.elementAtOrNull(
                                    random_data.randomInteger(
                                        0, _model.friend!.c5.length)),
                                gametype: Gametype.StoryLines,
                                theme: _model.theme?.list.elementAtOrNull(
                                    random_data.randomInteger(
                                        0, _model.theme!.list.length)),
                                themeplayer: currentUserReference,
                              ),
                              ...mapToFirestore(
                                {
                                  'Gameplayers': [currentUserReference],
                                },
                              ),
                            });
                            _model.game2 = LobbyRecord.getDocumentFromData({
                              ...createLobbyRecordData(
                                player1: currentUserReference,
                                card1: _model.friend?.c1.elementAtOrNull(
                                    random_data.randomInteger(
                                        0, _model.friend!.c1.length)),
                                card2: _model.friend?.c2
                                    .elementAtOrNull(_model.friend!.c2.length),
                                card3: _model.friend?.c3.elementAtOrNull(
                                    random_data.randomInteger(
                                        0, _model.friend!.c3.length)),
                                card4: _model.friend?.c4.elementAtOrNull(
                                    random_data.randomInteger(
                                        0, _model.friend!.c4.length)),
                                card5: _model.friend?.c5.elementAtOrNull(
                                    random_data.randomInteger(
                                        0, _model.friend!.c5.length)),
                                gametype: Gametype.StoryLines,
                                theme: _model.theme?.list.elementAtOrNull(
                                    random_data.randomInteger(
                                        0, _model.theme!.list.length)),
                                themeplayer: currentUserReference,
                              ),
                              ...mapToFirestore(
                                {
                                  'Gameplayers': [currentUserReference],
                                },
                              ),
                            }, lobbyRecordReference);

                            context.pushNamed(
                              WaitingWidget.routeName,
                              queryParameters: {
                                'lob': serializeParam(
                                  _model.game2?.reference,
                                  ParamType.DocumentReference,
                                ),
                                'lobby': serializeParam(
                                  _model.game2,
                                  ParamType.Document,
                                ),
                              }.withoutNulls,
                              extra: <String, dynamic>{
                                'lobby': _model.game2,
                              },
                            );

                            safeSetState(() {});
                          },
                          text: 'STORY LINES',
                          options: FFButtonOptions(
                            width: 300.0,
                            height: 50.0,
                            padding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 0.0, 16.0, 0.0),
                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            color: Color(0x8E0C20E1),
                            textStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .override(
                              fontFamily: 'goldman',
                              color: Colors.white,
                              fontSize: 24.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w600,
                              shadows: [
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
                              color: FlutterFlowTheme.of(context).accent3,
                              width: 3.0,
                            ),
                            borderRadius: BorderRadius.circular(14.0),
                          ),
                        ).animateOnPageLoad(
                            animationsMap['buttonOnPageLoadAnimation2']!),
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 10.0, 0.0, 0.0),
                        child: FFButtonWidget(
                          onPressed: () async {
                            _model.burn = await queryBurnRecordOnce(
                              singleRecord: true,
                            ).then((s) => s.firstOrNull);

                            var lobbyRecordReference =
                                LobbyRecord.collection.doc();
                            await lobbyRecordReference.set({
                              ...createLobbyRecordData(
                                player1: currentUserReference,
                                card1: _model.burn?.c1.elementAtOrNull(
                                    random_data.randomInteger(
                                        0, _model.burn!.c1.length)),
                                card2: _model.burn?.c2.elementAtOrNull(
                                    random_data.randomInteger(
                                        0, _model.burn!.c2.length)),
                                card3: _model.burn?.c3.elementAtOrNull(
                                    random_data.randomInteger(
                                        0, _model.burn!.c3.length)),
                                card4: _model.burn?.c4.elementAtOrNull(
                                    random_data.randomInteger(
                                        0, _model.burn!.c4.length)),
                                card5: _model.burn?.c5.elementAtOrNull(
                                    random_data.randomInteger(
                                        0, _model.burn!.c5.length)),
                                gametype: Gametype.BurnLines,
                                themeplayer: currentUserReference,
                              ),
                              ...mapToFirestore(
                                {
                                  'Gameplayers': [currentUserReference],
                                },
                              ),
                            });
                            _model.game3 = LobbyRecord.getDocumentFromData({
                              ...createLobbyRecordData(
                                player1: currentUserReference,
                                card1: _model.burn?.c1.elementAtOrNull(
                                    random_data.randomInteger(
                                        0, _model.burn!.c1.length)),
                                card2: _model.burn?.c2.elementAtOrNull(
                                    random_data.randomInteger(
                                        0, _model.burn!.c2.length)),
                                card3: _model.burn?.c3.elementAtOrNull(
                                    random_data.randomInteger(
                                        0, _model.burn!.c3.length)),
                                card4: _model.burn?.c4.elementAtOrNull(
                                    random_data.randomInteger(
                                        0, _model.burn!.c4.length)),
                                card5: _model.burn?.c5.elementAtOrNull(
                                    random_data.randomInteger(
                                        0, _model.burn!.c5.length)),
                                gametype: Gametype.BurnLines,
                                themeplayer: currentUserReference,
                              ),
                              ...mapToFirestore(
                                {
                                  'Gameplayers': [currentUserReference],
                                },
                              ),
                            }, lobbyRecordReference);

                            context.pushNamed(
                              WaitingWidget.routeName,
                              queryParameters: {
                                'lob': serializeParam(
                                  _model.game3?.reference,
                                  ParamType.DocumentReference,
                                ),
                                'lobby': serializeParam(
                                  _model.game3,
                                  ParamType.Document,
                                ),
                              }.withoutNulls,
                              extra: <String, dynamic>{
                                'lobby': _model.game3,
                              },
                            );

                            safeSetState(() {});
                          },
                          text: 'BURNLINES',
                          options: FFButtonOptions(
                            width: 300.0,
                            height: 50.0,
                            padding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 0.0, 16.0, 0.0),
                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            color: Color(0x8E0C20E1),
                            textStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .override(
                              fontFamily: 'goldman',
                              color: Colors.white,
                              fontSize: 24.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w600,
                              shadows: [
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
                              color: FlutterFlowTheme.of(context).accent3,
                              width: 3.0,
                            ),
                            borderRadius: BorderRadius.circular(14.0),
                          ),
                        ).animateOnPageLoad(
                            animationsMap['buttonOnPageLoadAnimation3']!),
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 10.0, 0.0, 0.0),
                        child: FFButtonWidget(
                          onPressed: () async {
                            context.pushNamed(XxxsubWidget.routeName);
                          },
                          text: 'AFTER DARK',
                          options: FFButtonOptions(
                            width: 300.0,
                            height: 50.0,
                            padding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 0.0, 16.0, 0.0),
                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            color: Color(0x9398111E),
                            textStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .override(
                              fontFamily: 'goldman',
                              color: Colors.white,
                              fontSize: 24.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w600,
                              shadows: [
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
                              color: FlutterFlowTheme.of(context).accent3,
                              width: 3.0,
                            ),
                            borderRadius: BorderRadius.circular(14.0),
                          ),
                        ).animateOnPageLoad(
                            animationsMap['buttonOnPageLoadAnimation4']!),
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 10.0, 0.0, 0.0),
                        child: FFButtonWidget(
                          onPressed: () async {
                            context.pushNamed(OpenlobbyWidget.routeName);
                          },
                          text: 'JOIN LOBBY',
                          options: FFButtonOptions(
                            width: 300.0,
                            height: 68.59,
                            padding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 0.0, 16.0, 0.0),
                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            color: FlutterFlowTheme.of(context).line,
                            textStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .override(
                              fontFamily: 'goldman',
                              color: Colors.white,
                              fontSize: 24.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w600,
                              shadows: [
                                Shadow(
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryText,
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
                              color: FlutterFlowTheme.of(context).accent3,
                              width: 3.0,
                            ),
                            borderRadius: BorderRadius.circular(14.0),
                          ),
                        ).animateOnPageLoad(
                            animationsMap['buttonOnPageLoadAnimation5']!),
                      ),
                    ],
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
