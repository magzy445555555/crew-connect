import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/push_notifications/push_notifications_util.dart';
import '/backend/schema/enums/enums.dart';
import '/components/menu_widget.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/app_events/index.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/flutter_flow/random_data_util.dart' as random_data;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:share_plus/share_plus.dart';
import 'waiting_model.dart';
export 'waiting_model.dart';

class WaitingWidget extends StatefulWidget {
  const WaitingWidget({
    super.key,
    this.lob,
    this.lobby,
  });

  final DocumentReference? lob;
  final LobbyRecord? lobby;

  static String routeName = 'waiting';
  static String routePath = '/waiting';

  @override
  State<WaitingWidget> createState() => _WaitingWidgetState();
}

class _WaitingWidgetState extends State<WaitingWidget>
    with TickerProviderStateMixin {
  late WaitingModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => WaitingModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.show = false;
      safeSetState(() {});
    });

    animationsMap.addAll({
      'containerOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          ShimmerEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 1460.0.ms,
            color: Color(0x80FFFFFF),
            angle: 0.524,
          ),
        ],
      ),
      'buttonOnPageLoadAnimation1': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          ShimmerEffect(
            curve: Curves.linear,
            delay: 54.0.ms,
            duration: 1360.0.ms,
            color: Color(0x80FFFFFF),
            angle: 0.524,
          ),
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 50.0.ms,
            duration: 600.0.ms,
            begin: Offset(0.0, 66.0),
            end: Offset(0.0, 0.0),
          ),
        ],
      ),
      'buttonOnPageLoadAnimation2': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          ShimmerEffect(
            curve: Curves.linear,
            delay: 104.0.ms,
            duration: 1360.0.ms,
            color: Color(0x80FFFFFF),
            angle: 0.524,
          ),
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 104.0.ms,
            duration: 680.0.ms,
            begin: Offset(0.0, 66.0),
            end: Offset(0.0, 0.0),
          ),
        ],
      ),
      'buttonOnPageLoadAnimation3': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          ShimmerEffect(
            curve: Curves.linear,
            delay: 104.0.ms,
            duration: 1360.0.ms,
            color: Color(0x80FFFFFF),
            angle: 0.524,
          ),
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 150.0.ms,
            duration: 680.0.ms,
            begin: Offset(0.0, 66.0),
            end: Offset(0.0, 0.0),
          ),
        ],
      ),
      'buttonOnPageLoadAnimation4': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          ShimmerEffect(
            curve: Curves.linear,
            delay: 230.0.ms,
            duration: 1360.0.ms,
            color: Color(0x80FFFFFF),
            angle: 0.524,
          ),
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 154.0.ms,
            duration: 630.0.ms,
            begin: Offset(0.0, 66.0),
            end: Offset(0.0, 0.0),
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
                  Align(
                    alignment: AlignmentDirectional(0.0, 0.0),
                    child: Text(
                      'Crew Connect',
                      style:
                          FlutterFlowTheme.of(context).headlineMedium.override(
                        fontFamily: 'finish',
                        color: FlutterFlowTheme.of(context).chatBubbleBlue,
                        fontSize: 24.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w600,
                        shadows: [
                          Shadow(
                            color: FlutterFlowTheme.of(context).warning,
                            offset: Offset(2.0, 2.0),
                            blurRadius: 2.0,
                          )
                        ],
                      ),
                    ).animateOnPageLoad(
                        animationsMap['textOnPageLoadAnimation']!),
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
            primary: false,
            controller: _model.columnController1,
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                StreamBuilder<LobbyRecord>(
                  stream: LobbyRecord.getDocument(widget.lob!)
                    ..listen((containerLobbyRecord) async {
                      if (_model.containerPreviousSnapshot != null &&
                          !LobbyRecordDocumentEquality().equals(
                              containerLobbyRecord,
                              _model.containerPreviousSnapshot)) {
                        if (containerLobbyRecord.redirect == 'cardgamepg1') {
                          context.pushNamed(
                            CardgameWidget.routeName,
                            queryParameters: {
                              'lob': serializeParam(
                                containerLobbyRecord.reference,
                                ParamType.DocumentReference,
                              ),
                            }.withoutNulls,
                          );
                        }

                        safeSetState(() {});
                      }
                      _model.containerPreviousSnapshot = containerLobbyRecord;
                    }),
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

                    final containerLobbyRecord = snapshot.data!;

                    return SafeArea(
                      child: Container(
                        height: MediaQuery.sizeOf(context).height * 1.0,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            fit: BoxFit.cover,
                            image: Image.asset(
                              'assets/images/ff2.png',
                            ).image,
                          ),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 60.0, 0.0, 20.0),
                              child: Text(
                                'THE ULTAMITE GAME TO DETERMINE WHO HAS THE ANSWERS WE ALL QUESTIONS',
                                textAlign: TextAlign.center,
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                  fontFamily: 'designer',
                                  fontSize: 22.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.bold,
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
                              ),
                            ),
                            Align(
                              alignment: AlignmentDirectional(-1.0, 0.0),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    10.0, 0.0, 0.0, 15.0),
                                child: Container(
                                  width: MediaQuery.sizeOf(context).width * 0.8,
                                  height: 250.0,
                                  decoration: BoxDecoration(),
                                  child: Builder(
                                    builder: (context) {
                                      final players = containerLobbyRecord
                                          .gameplayers
                                          .toList();

                                      return Column(
                                        mainAxisSize: MainAxisSize.max,
                                        children: List.generate(players.length,
                                            (playersIndex) {
                                          final playersItem =
                                              players[playersIndex];
                                          return Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 5.0),
                                            child: StreamBuilder<UserRecord>(
                                              stream: UserRecord.getDocument(
                                                  playersItem),
                                              builder: (context, snapshot) {
                                                // Customize what your widget looks like when it's loading.
                                                if (!snapshot.hasData) {
                                                  return Center(
                                                    child: SizedBox(
                                                      width: 25.0,
                                                      height: 25.0,
                                                      child: SpinKitCircle(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .secondaryText,
                                                        size: 25.0,
                                                      ),
                                                    ),
                                                  );
                                                }

                                                final containerUserRecord =
                                                    snapshot.data!;

                                                return Container(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          0.7,
                                                  height: 40.0,
                                                  decoration: BoxDecoration(
                                                    color: Color(0xEBFF701E),
                                                    border: Border.all(
                                                      color: FlutterFlowTheme
                                                              .of(context)
                                                          .primaryBackground,
                                                      width: 3.0,
                                                    ),
                                                  ),
                                                  child: Align(
                                                    alignment:
                                                        AlignmentDirectional(
                                                            0.0, 0.0),
                                                    child: Row(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceAround,
                                                      children: [
                                                        Material(
                                                          color: Colors
                                                              .transparent,
                                                          elevation: 2.0,
                                                          shape:
                                                              const CircleBorder(),
                                                          child: Container(
                                                            width: 40.0,
                                                            height: 40.0,
                                                            decoration:
                                                                BoxDecoration(
                                                              image:
                                                                  DecorationImage(
                                                                fit: BoxFit
                                                                    .cover,
                                                                image: Image
                                                                    .network(
                                                                  getCORSProxyUrl(
                                                                    containerUserRecord
                                                                        .photoUrl,
                                                                  ),
                                                                ).image,
                                                              ),
                                                              shape: BoxShape
                                                                  .circle,
                                                              border:
                                                                  Border.all(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .error,
                                                                width: 2.0,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        Text(
                                                          containerUserRecord
                                                              .displayName,
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                            fontFamily:
                                                                'goldman',
                                                            fontSize: 16.0,
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            shadows: [
                                                              Shadow(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryBackground,
                                                                offset: Offset(
                                                                    2.0, 2.0),
                                                                blurRadius: 2.0,
                                                              ),
                                                              Shadow(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryText,
                                                                offset: Offset(
                                                                    2.0, 2.0),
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
                                            ),
                                          );
                                        }),
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ),
                            if (_model.show == false)
                              StreamBuilder<List<BackupsRecord>>(
                                stream: queryBackupsRecord(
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
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryText,
                                          size: 25.0,
                                        ),
                                      ),
                                    );
                                  }
                                  List<BackupsRecord>
                                      containerBackupsRecordList =
                                      snapshot.data!;
                                  // Return an empty Container when the item does not exist.
                                  if (snapshot.data!.isEmpty) {
                                    return Container();
                                  }
                                  final containerBackupsRecord =
                                      containerBackupsRecordList.isNotEmpty
                                          ? containerBackupsRecordList.first
                                          : null;

                                  return Container(
                                    width: 304.7,
                                    decoration: BoxDecoration(),
                                    alignment: AlignmentDirectional(0.0, -1.0),
                                    child: SingleChildScrollView(
                                      primary: false,
                                      controller: _model.columnController2,
                                      child: Column(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          FFButtonWidget(
                                            onPressed: () async {
                                              if (containerLobbyRecord
                                                      .gametype ==
                                                  Gametype.LaughLines) {
                                                await containerLobbyRecord
                                                    .reference
                                                    .update({
                                                  ...createLobbyRecordData(
                                                    card1: containerLobbyRecord
                                                                    .card1 !=
                                                                ''
                                                        ? containerLobbyRecord
                                                            .card1
                                                        : (containerBackupsRecord
                                                            ?.laughlines
                                                            .elementAtOrNull(random_data
                                                                .randomInteger(
                                                                    0,
                                                                    containerBackupsRecord
                                                                        .laughlines
                                                                        .length))),
                                                    card2: containerLobbyRecord
                                                                    .card2 !=
                                                                ''
                                                        ? containerLobbyRecord
                                                            .card2
                                                        : (containerBackupsRecord
                                                            ?.laughlines
                                                            .elementAtOrNull(random_data
                                                                .randomInteger(
                                                                    0,
                                                                    containerBackupsRecord
                                                                        .laughlines
                                                                        .length))),
                                                    card3: containerLobbyRecord
                                                                    .card3 !=
                                                                ''
                                                        ? containerLobbyRecord
                                                            .card3
                                                        : (containerBackupsRecord
                                                            ?.laughlines
                                                            .elementAtOrNull(random_data
                                                                .randomInteger(
                                                                    0,
                                                                    containerBackupsRecord
                                                                        .laughlines
                                                                        .length))),
                                                    card4: containerLobbyRecord
                                                                    .card4 !=
                                                                ''
                                                        ? containerLobbyRecord
                                                            .card4
                                                        : (containerBackupsRecord
                                                            ?.laughlines
                                                            .elementAtOrNull(random_data
                                                                .randomInteger(
                                                                    0,
                                                                    containerBackupsRecord
                                                                        .laughlines
                                                                        .length))),
                                                    card5: containerLobbyRecord
                                                                    .card5 !=
                                                                ''
                                                        ? containerLobbyRecord
                                                            .card5
                                                        : (containerBackupsRecord
                                                            ?.laughlines
                                                            .elementAtOrNull(random_data
                                                                .randomInteger(
                                                                    0,
                                                                    containerBackupsRecord
                                                                        .laughlines
                                                                        .length))),
                                                  ),
                                                  ...mapToFirestore(
                                                    {
                                                      'order': functions
                                                          .getrandomorder(),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                if (containerLobbyRecord
                                                        .gametype ==
                                                    Gametype.StoryLines) {
                                                  await containerLobbyRecord
                                                      .reference
                                                      .update({
                                                    ...createLobbyRecordData(
                                                      themeplayer: containerLobbyRecord
                                                          .gameplayers
                                                          .elementAtOrNull(random_data
                                                              .randomInteger(
                                                                  0,
                                                                  containerLobbyRecord
                                                                      .gameplayers
                                                                      .length)),
                                                      card1: containerLobbyRecord
                                                                      .card1 !=
                                                                  ''
                                                          ? containerLobbyRecord
                                                              .card1
                                                          : (containerBackupsRecord
                                                              ?.story
                                                              .elementAtOrNull(
                                                                  random_data.randomInteger(
                                                                      0,
                                                                      containerBackupsRecord
                                                                          .story
                                                                          .length))),
                                                      card2: containerLobbyRecord
                                                                      .card2 !=
                                                                  ''
                                                          ? containerLobbyRecord
                                                              .card2
                                                          : (containerBackupsRecord
                                                              ?.story
                                                              .elementAtOrNull(
                                                                  random_data.randomInteger(
                                                                      0,
                                                                      containerBackupsRecord
                                                                          .story
                                                                          .length))),
                                                      card3: containerLobbyRecord
                                                                      .card3 !=
                                                                  ''
                                                          ? containerLobbyRecord
                                                              .card3
                                                          : (containerBackupsRecord
                                                              ?.story
                                                              .elementAtOrNull(
                                                                  random_data.randomInteger(
                                                                      0,
                                                                      containerBackupsRecord
                                                                          .story
                                                                          .length))),
                                                      card4: containerLobbyRecord
                                                                      .card4 !=
                                                                  ''
                                                          ? containerLobbyRecord
                                                              .card4
                                                          : (containerBackupsRecord
                                                              ?.story
                                                              .elementAtOrNull(
                                                                  random_data.randomInteger(
                                                                      0,
                                                                      containerBackupsRecord
                                                                          .story
                                                                          .length))),
                                                      card5: containerLobbyRecord
                                                                      .card5 !=
                                                                  ''
                                                          ? containerLobbyRecord
                                                              .card5
                                                          : (containerBackupsRecord
                                                              ?.story
                                                              .elementAtOrNull(
                                                                  random_data.randomInteger(
                                                                      0,
                                                                      containerBackupsRecord
                                                                          .story
                                                                          .length))),
                                                    ),
                                                    ...mapToFirestore(
                                                      {
                                                        'order': functions
                                                            .getrandomorder(),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  if (containerLobbyRecord
                                                          .gametype ==
                                                      Gametype.BurnLines) {
                                                    await containerLobbyRecord
                                                        .reference
                                                        .update({
                                                      ...createLobbyRecordData(
                                                        card1: containerLobbyRecord
                                                                        .card1 !=
                                                                    ''
                                                            ? containerLobbyRecord
                                                                .card1
                                                            : (containerBackupsRecord
                                                                ?.burn
                                                                .elementAtOrNull(
                                                                    random_data.randomInteger(
                                                                        0,
                                                                        containerBackupsRecord
                                                                            .burn
                                                                            .length))),
                                                        card2: containerLobbyRecord
                                                                        .card2 !=
                                                                    ''
                                                            ? containerLobbyRecord
                                                                .card2
                                                            : (containerBackupsRecord
                                                                ?.burn
                                                                .elementAtOrNull(
                                                                    random_data.randomInteger(
                                                                        0,
                                                                        containerBackupsRecord
                                                                            .burn
                                                                            .length))),
                                                        card3: containerLobbyRecord
                                                                        .card3 !=
                                                                    ''
                                                            ? containerLobbyRecord
                                                                .card3
                                                            : (containerBackupsRecord
                                                                ?.burn
                                                                .elementAtOrNull(
                                                                    random_data.randomInteger(
                                                                        0,
                                                                        containerBackupsRecord
                                                                            .burn
                                                                            .length))),
                                                        card4: containerLobbyRecord
                                                                        .card4 !=
                                                                    ''
                                                            ? containerLobbyRecord
                                                                .card4
                                                            : (containerBackupsRecord
                                                                ?.burn
                                                                .elementAtOrNull(
                                                                    random_data.randomInteger(
                                                                        0,
                                                                        containerBackupsRecord
                                                                            .burn
                                                                            .length))),
                                                        card5: containerLobbyRecord
                                                                        .card5 !=
                                                                    ''
                                                            ? containerLobbyRecord
                                                                .card5
                                                            : (containerBackupsRecord
                                                                ?.burn
                                                                .elementAtOrNull(
                                                                    random_data.randomInteger(
                                                                        0,
                                                                        containerBackupsRecord
                                                                            .burn
                                                                            .length))),
                                                        themeplayer: containerLobbyRecord
                                                            .gameplayers
                                                            .elementAtOrNull(random_data
                                                                .randomInteger(
                                                                    0,
                                                                    containerLobbyRecord
                                                                        .gameplayers
                                                                        .length)),
                                                      ),
                                                      ...mapToFirestore(
                                                        {
                                                          'order': functions
                                                              .getrandomorder(),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    await containerLobbyRecord
                                                        .reference
                                                        .update({
                                                      ...createLobbyRecordData(
                                                        card1: containerLobbyRecord
                                                                        .card1 !=
                                                                    ''
                                                            ? containerLobbyRecord
                                                                .card1
                                                            : (containerBackupsRecord
                                                                ?.xxx
                                                                .elementAtOrNull(
                                                                    random_data.randomInteger(
                                                                        0,
                                                                        containerBackupsRecord
                                                                            .xxx
                                                                            .length))),
                                                        card2: containerLobbyRecord
                                                                        .card2 !=
                                                                    ''
                                                            ? containerLobbyRecord
                                                                .card2
                                                            : (containerBackupsRecord
                                                                ?.xxx
                                                                .elementAtOrNull(
                                                                    random_data.randomInteger(
                                                                        0,
                                                                        containerBackupsRecord
                                                                            .xxx
                                                                            .length))),
                                                        card3: containerLobbyRecord
                                                                        .card3 !=
                                                                    ''
                                                            ? containerLobbyRecord
                                                                .card3
                                                            : (containerBackupsRecord
                                                                ?.xxx
                                                                .elementAtOrNull(
                                                                    random_data.randomInteger(
                                                                        0,
                                                                        containerBackupsRecord
                                                                            .xxx
                                                                            .length))),
                                                        card4: containerLobbyRecord
                                                                        .card4 !=
                                                                    ''
                                                            ? containerLobbyRecord
                                                                .card4
                                                            : (containerBackupsRecord
                                                                ?.xxx
                                                                .elementAtOrNull(
                                                                    random_data.randomInteger(
                                                                        0,
                                                                        containerBackupsRecord
                                                                            .xxx
                                                                            .length))),
                                                        card5: containerLobbyRecord
                                                                        .card5 !=
                                                                    ''
                                                            ? containerLobbyRecord
                                                                .card5
                                                            : (containerBackupsRecord
                                                                ?.xxx
                                                                .elementAtOrNull(
                                                                    random_data.randomInteger(
                                                                        0,
                                                                        containerBackupsRecord
                                                                            .xxx
                                                                            .length))),
                                                      ),
                                                      ...mapToFirestore(
                                                        {
                                                          'order': functions
                                                              .getrandomorder(),
                                                        },
                                                      ),
                                                    });
                                                  }
                                                }
                                              }

                                              await Future.delayed(
                                                Duration(
                                                  milliseconds: 2000,
                                                ),
                                              );

                                              await containerLobbyRecord
                                                  .reference
                                                  .update(createLobbyRecordData(
                                                redirect: 'cardgamepg1',
                                              ));
                                            },
                                            text: 'Play Game',
                                            options: FFButtonOptions(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  0.5,
                                              height: 50.0,
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      16.0, 0.0, 16.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                              textStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleMedium
                                                      .override(
                                                fontFamily: 'goldman',
                                                fontSize: 20.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.bold,
                                                shadows: [
                                                  Shadow(
                                                    color: Color(0xFF020001),
                                                    offset: Offset(2.0, 2.0),
                                                    blurRadius: 2.0,
                                                  )
                                                ],
                                              ),
                                              elevation: 4.0,
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .warning,
                                                width: 3.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(14.0),
                                            ),
                                          ).animateOnPageLoad(animationsMap[
                                              'buttonOnPageLoadAnimation1']!),
                                          Builder(
                                            builder: (context) => Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      0.0, 10.0, 0.0, 0.0),
                                              child: FFButtonWidget(
                                                onPressed: () async {
                                                  await Share.share(
                                                    'crewzconnect://crewzconnect.com${GoRouterState.of(context).uri.toString()}',
                                                    sharePositionOrigin:
                                                        getWidgetBoundingBox(
                                                            context),
                                                  );
                                                },
                                                text: 'Share',
                                                options: FFButtonOptions(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          0.5,
                                                  height: 50.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primary,
                                                  textStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleMedium
                                                          .override(
                                                    fontFamily: 'goldman',
                                                    fontSize: 20.0,
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.bold,
                                                    shadows: [
                                                      Shadow(
                                                        color:
                                                            Color(0xFF06121E),
                                                        offset:
                                                            Offset(2.0, 2.0),
                                                        blurRadius: 2.0,
                                                      )
                                                    ],
                                                  ),
                                                  elevation: 4.0,
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .warning,
                                                    width: 3.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          14.0),
                                                ),
                                              ).animateOnPageLoad(animationsMap[
                                                  'buttonOnPageLoadAnimation2']!),
                                            ),
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 10.0, 0.0, 0.0),
                                            child: FFButtonWidget(
                                              onPressed: () async {
                                                _model.show = true;
                                                safeSetState(() {});
                                              },
                                              text: 'Invite',
                                              options: FFButtonOptions(
                                                width:
                                                    MediaQuery.sizeOf(context)
                                                            .width *
                                                        0.5,
                                                height: 50.0,
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        16.0, 0.0, 16.0, 0.0),
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                textStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .titleMedium
                                                        .override(
                                                  fontFamily: 'goldman',
                                                  fontSize: 20.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.bold,
                                                  shadows: [
                                                    Shadow(
                                                      color: Color(0xFF06121E),
                                                      offset: Offset(2.0, 2.0),
                                                      blurRadius: 2.0,
                                                    )
                                                  ],
                                                ),
                                                elevation: 4.0,
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .warning,
                                                  width: 3.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(14.0),
                                              ),
                                            ).animateOnPageLoad(animationsMap[
                                                'buttonOnPageLoadAnimation3']!),
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 10.0, 0.0, 0.0),
                                            child: FFButtonWidget(
                                              onPressed: () async {
                                                await containerLobbyRecord
                                                    .reference
                                                    .delete();

                                                context.pushNamed(
                                                    HomepageWidget.routeName);
                                              },
                                              text: 'Leave Lobby',
                                              options: FFButtonOptions(
                                                width:
                                                    MediaQuery.sizeOf(context)
                                                            .width *
                                                        0.5,
                                                height: 50.0,
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        16.0, 0.0, 16.0, 0.0),
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                textStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .titleMedium
                                                        .override(
                                                  fontFamily: 'goldman',
                                                  fontSize: 20.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.bold,
                                                  shadows: [
                                                    Shadow(
                                                      color: FlutterFlowTheme
                                                              .of(context)
                                                          .primaryBackground,
                                                      offset: Offset(2.0, 2.0),
                                                      blurRadius: 2.0,
                                                    )
                                                  ],
                                                ),
                                                elevation: 4.0,
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .warning,
                                                  width: 3.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(14.0),
                                              ),
                                            ).animateOnPageLoad(animationsMap[
                                                'buttonOnPageLoadAnimation4']!),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            if (_model.show == true)
                              Container(
                                width: MediaQuery.sizeOf(context).width * 0.8,
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(context).whiteText,
                                  boxShadow: [
                                    BoxShadow(
                                      blurRadius: 3.0,
                                      color: Color(0x33000000),
                                      offset: Offset(
                                        0.0,
                                        1.0,
                                      ),
                                    )
                                  ],
                                  border: Border.all(
                                    color: FlutterFlowTheme.of(context)
                                        .chatBubbleBlue,
                                  ),
                                ),
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 1.0, 0.0, 0.0),
                                  child: StreamBuilder<List<UserRecord>>(
                                    stream: queryUserRecord(
                                      queryBuilder: (userRecord) =>
                                          userRecord.where(
                                        'friend',
                                        arrayContains: currentUserReference,
                                      ),
                                    ),
                                    builder: (context, snapshot) {
                                      // Customize what your widget looks like when it's loading.
                                      if (!snapshot.hasData) {
                                        return Center(
                                          child: SizedBox(
                                            width: 25.0,
                                            height: 25.0,
                                            child: SpinKitCircle(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                              size: 25.0,
                                            ),
                                          ),
                                        );
                                      }
                                      List<UserRecord> listViewUserRecordList =
                                          snapshot.data!;

                                      return ListView.builder(
                                        padding: EdgeInsets.zero,
                                        shrinkWrap: true,
                                        scrollDirection: Axis.vertical,
                                        itemCount:
                                            listViewUserRecordList.length,
                                        itemBuilder: (context, listViewIndex) {
                                          final listViewUserRecord =
                                              listViewUserRecordList[
                                                  listViewIndex];
                                          return Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 1.0),
                                            child: StreamBuilder<UserRecord>(
                                              stream: UserRecord.getDocument(
                                                  listViewUserRecord.reference),
                                              builder: (context, snapshot) {
                                                // Customize what your widget looks like when it's loading.
                                                if (!snapshot.hasData) {
                                                  return Center(
                                                    child: SizedBox(
                                                      width: 25.0,
                                                      height: 25.0,
                                                      child: SpinKitCircle(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .secondaryText,
                                                        size: 25.0,
                                                      ),
                                                    ),
                                                  );
                                                }

                                                final containerUserRecord =
                                                    snapshot.data!;

                                                return InkWell(
                                                  splashColor:
                                                      Colors.transparent,
                                                  focusColor:
                                                      Colors.transparent,
                                                  hoverColor:
                                                      Colors.transparent,
                                                  highlightColor:
                                                      Colors.transparent,
                                                  onTap: () async {
                                                    FFAppEventService.instance
                                                        .triggerAppEvent(
                                                      InviteEvent(
                                                        timestamp:
                                                            DateTime.now(),
                                                        waitForCompletion:
                                                            false,
                                                        debugId: '',
                                                      ),
                                                    );

                                                    var gameinviteRecordReference =
                                                        GameinviteRecord
                                                            .collection
                                                            .doc();
                                                    await gameinviteRecordReference
                                                        .set(
                                                            createGameinviteRecordData(
                                                      userinvited:
                                                          containerUserRecord
                                                              .reference,
                                                      usersending:
                                                          currentUserReference,
                                                      lobby: widget.lob,
                                                      createdat:
                                                          getCurrentTimestamp,
                                                    ));
                                                    _model.invite = GameinviteRecord
                                                        .getDocumentFromData(
                                                            createGameinviteRecordData(
                                                              userinvited:
                                                                  containerUserRecord
                                                                      .reference,
                                                              usersending:
                                                                  currentUserReference,
                                                              lobby:
                                                                  widget.lob,
                                                              createdat:
                                                                  getCurrentTimestamp,
                                                            ),
                                                            gameinviteRecordReference);

                                                    var notificationRecordReference =
                                                        NotificationRecord
                                                            .collection
                                                            .doc();
                                                    await notificationRecordReference
                                                        .set(
                                                            createNotificationRecordData(
                                                      user: containerUserRecord
                                                          .reference,
                                                      creationdate:
                                                          getCurrentTimestamp,
                                                      usermadeit:
                                                          currentUserReference,
                                                      gameinvite: _model
                                                          .invite?.reference,
                                                      lobby: widget.lob,
                                                    ));
                                                    _model.notey = NotificationRecord
                                                        .getDocumentFromData(
                                                            createNotificationRecordData(
                                                              user:
                                                                  containerUserRecord
                                                                      .reference,
                                                              creationdate:
                                                                  getCurrentTimestamp,
                                                              usermadeit:
                                                                  currentUserReference,
                                                              gameinvite: _model
                                                                  .invite
                                                                  ?.reference,
                                                              lobby:
                                                                  widget.lob,
                                                            ),
                                                            notificationRecordReference);

                                                    await containerUserRecord
                                                        .reference
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'notification':
                                                              FieldValue
                                                                  .arrayUnion([
                                                            _model.notey
                                                                ?.reference
                                                          ]),
                                                          'invite': FieldValue
                                                              .arrayUnion([
                                                            _model.invite
                                                                ?.reference
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                    triggerPushNotification(
                                                      notificationTitle:
                                                          'Game Invite',
                                                      notificationText:
                                                          '${currentUserDisplayName} has invited you to a game${'crewzconnect://crewzconnect.com${GoRouterState.of(context).uri.toString()}'}',
                                                      notificationSound:
                                                          'default',
                                                      userRefs: [
                                                        containerUserRecord
                                                            .reference
                                                      ],
                                                      initialPageName:
                                                          'waiting',
                                                      parameterData: {
                                                        'lob': widget.lob,
                                                        'lobby': widget.lobby,
                                                      },
                                                    );
                                                    _model.show = false;
                                                    safeSetState(() {});

                                                    safeSetState(() {});
                                                  },
                                                  child: Container(
                                                    width: 100.0,
                                                    height: 72.0,
                                                    decoration: BoxDecoration(
                                                      color: FlutterFlowTheme
                                                              .of(context)
                                                          .secondaryBackground,
                                                      boxShadow: [
                                                        BoxShadow(
                                                          blurRadius: 0.0,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .alternate,
                                                          offset: Offset(
                                                            0.0,
                                                            1.0,
                                                          ),
                                                        )
                                                      ],
                                                      border: Border.all(
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .primaryBackground,
                                                      ),
                                                    ),
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  16.0,
                                                                  0.0,
                                                                  16.0,
                                                                  0.0),
                                                      child: Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .start,
                                                        children: [
                                                          Container(
                                                            width: 44.0,
                                                            height: 44.0,
                                                            decoration:
                                                                BoxDecoration(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .accent1,
                                                              shape: BoxShape
                                                                  .circle,
                                                              border:
                                                                  Border.all(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primary,
                                                                width: 2.0,
                                                              ),
                                                            ),
                                                            child: Padding(
                                                              padding:
                                                                  EdgeInsets
                                                                      .all(2.0),
                                                              child: ClipRRect(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            44.0),
                                                                child: Image
                                                                    .network(
                                                                  getCORSProxyUrl(
                                                                    containerUserRecord
                                                                        .photoUrl,
                                                                  ),
                                                                  width: 44.0,
                                                                  height: 44.0,
                                                                  fit: BoxFit
                                                                      .cover,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                          Expanded(
                                                            child: Padding(
                                                              padding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          12.0,
                                                                          0.0,
                                                                          0.0,
                                                                          0.0),
                                                              child: Column(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .center,
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  Padding(
                                                                    padding: EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            0.0,
                                                                            4.0),
                                                                    child: Text(
                                                                      containerUserRecord
                                                                          .displayName,
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyLarge
                                                                          .override(
                                                                            fontFamily:
                                                                                'russo',
                                                                            color:
                                                                                FlutterFlowTheme.of(context).primary,
                                                                            letterSpacing:
                                                                                0.0,
                                                                          ),
                                                                    ),
                                                                  ),
                                                                  Text(
                                                                    containerUserRecord
                                                                        .profession,
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .override(
                                                                          fontFamily:
                                                                              'goldman',
                                                                          letterSpacing:
                                                                              0.0,
                                                                        ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                          InkWell(
                                                            splashColor: Colors
                                                                .transparent,
                                                            focusColor: Colors
                                                                .transparent,
                                                            hoverColor: Colors
                                                                .transparent,
                                                            highlightColor:
                                                                Colors
                                                                    .transparent,
                                                            onTap: () async {
                                                              FFAppEventService
                                                                  .instance
                                                                  .triggerAppEvent(
                                                                InviteEvent(
                                                                  timestamp:
                                                                      DateTime
                                                                          .now(),
                                                                  waitForCompletion:
                                                                      false,
                                                                  debugId: '',
                                                                ),
                                                              );

                                                              var gameinviteRecordReference =
                                                                  GameinviteRecord
                                                                      .collection
                                                                      .doc();
                                                              await gameinviteRecordReference
                                                                  .set(
                                                                      createGameinviteRecordData(
                                                                userinvited:
                                                                    containerUserRecord
                                                                        .reference,
                                                                usersending:
                                                                    currentUserReference,
                                                                lobby: containerLobbyRecord
                                                                    .reference,
                                                                createdat:
                                                                    getCurrentTimestamp,
                                                              ));
                                                              _model.docs1 = GameinviteRecord
                                                                  .getDocumentFromData(
                                                                      createGameinviteRecordData(
                                                                        userinvited:
                                                                            containerUserRecord.reference,
                                                                        usersending:
                                                                            currentUserReference,
                                                                        lobby: containerLobbyRecord
                                                                            .reference,
                                                                        createdat:
                                                                            getCurrentTimestamp,
                                                                      ),
                                                                      gameinviteRecordReference);

                                                              var notificationRecordReference =
                                                                  NotificationRecord
                                                                      .collection
                                                                      .doc();
                                                              await notificationRecordReference
                                                                  .set(
                                                                      createNotificationRecordData(
                                                                user: containerUserRecord
                                                                    .reference,
                                                                creationdate:
                                                                    getCurrentTimestamp,
                                                                usermadeit:
                                                                    currentUserReference,
                                                                gameinvite: _model
                                                                    .invite
                                                                    ?.reference,
                                                              ));
                                                              _model.notey1 =
                                                                  NotificationRecord
                                                                      .getDocumentFromData(
                                                                          createNotificationRecordData(
                                                                            user:
                                                                                containerUserRecord.reference,
                                                                            creationdate:
                                                                                getCurrentTimestamp,
                                                                            usermadeit:
                                                                                currentUserReference,
                                                                            gameinvite:
                                                                                _model.invite?.reference,
                                                                          ),
                                                                          notificationRecordReference);

                                                              await containerUserRecord
                                                                  .reference
                                                                  .update({
                                                                ...mapToFirestore(
                                                                  {
                                                                    'invite':
                                                                        FieldValue
                                                                            .arrayUnion([
                                                                      _model
                                                                          .invite
                                                                          ?.reference
                                                                    ]),
                                                                    'notification':
                                                                        FieldValue
                                                                            .arrayUnion([
                                                                      _model
                                                                          .notey
                                                                          ?.reference
                                                                    ]),
                                                                  },
                                                                ),
                                                              });
                                                              triggerPushNotification(
                                                                notificationTitle:
                                                                    'Game Invite',
                                                                notificationText:
                                                                    '${currentUserDisplayName} has invited you to a game${'crewzconnect://crewzconnect.com${GoRouterState.of(context).uri.toString()}'}',
                                                                userRefs: [
                                                                  containerUserRecord
                                                                      .reference
                                                                ],
                                                                initialPageName:
                                                                    'waiting',
                                                                parameterData: {
                                                                  'lob': widget
                                                                      .lob,
                                                                  'lobby':
                                                                      widget
                                                                          .lobby,
                                                                },
                                                              );

                                                              safeSetState(
                                                                  () {});
                                                            },
                                                            child: Icon(
                                                              Icons
                                                                  .chevron_right_rounded,
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .secondaryText,
                                                              size: 24.0,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              },
                                            ),
                                          );
                                        },
                                      );
                                    },
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ).animateOnPageLoad(
                        animationsMap['containerOnPageLoadAnimation']!);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
