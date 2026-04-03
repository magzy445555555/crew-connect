import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/schema/enums/enums.dart';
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
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'answer2_model.dart';
export 'answer2_model.dart';

class Answer2Widget extends StatefulWidget {
  const Answer2Widget({
    super.key,
    this.lob,
    this.lobby,
  });

  final DocumentReference? lob;
  final LobbyRecord? lobby;

  static String routeName = 'answer2';
  static String routePath = '/answer2';

  @override
  State<Answer2Widget> createState() => _Answer2WidgetState();
}

class _Answer2WidgetState extends State<Answer2Widget>
    with TickerProviderStateMixin {
  late Answer2Model _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => Answer2Model());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.show = false;
      safeSetState(() {});
    });

    animationsMap.addAll({
      'containerOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          TintEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 700.0.ms,
            color: Colors.black,
            begin: 0.96,
            end: 0.02,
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

        final answer2LobbyRecord = snapshot.data!;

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
                            answer2LobbyRecord.gametype?.name,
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
              child: Align(
                alignment: AlignmentDirectional(0.0, -1.0),
                child: StreamBuilder<LobbyRecord>(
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
                                containerLobbyRecord.next,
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

                    return Container(
                      height: MediaQuery.sizeOf(context).height * 1.0,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            FlutterFlowTheme.of(context).primary,
                            FlutterFlowTheme.of(context).secondary
                          ],
                          stops: [0.0, 1.0],
                          begin: AlignmentDirectional(0.0, -1.0),
                          end: AlignmentDirectional(0, 1.0),
                        ),
                      ),
                      child: Align(
                        alignment: AlignmentDirectional(0.0, -1.0),
                        child: SingleChildScrollView(
                          controller: _model.columnController,
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              if (containerLobbyRecord.gameplayers.length == 4)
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
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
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
                              if ((answer2LobbyRecord.gametype ==
                                      Gametype.StoryLines) ||
                                  (answer2LobbyRecord.gametype ==
                                      Gametype.BurnLines))
                                Align(
                                  alignment: AlignmentDirectional(0.0, -1.0),
                                  child: StreamBuilder<UserRecord>(
                                    stream: UserRecord.getDocument(
                                        answer2LobbyRecord.themeplayer!),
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

                                      final containerUserRecord =
                                          snapshot.data!;

                                      return Container(
                                        decoration: BoxDecoration(),
                                        child: Padding(
                                          padding: EdgeInsets.all(12.0),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                containerUserRecord.displayName,
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily: 'sanfran',
                                                          fontSize: 18.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        ),
                                              ),
                                              if (answer2LobbyRecord.gametype ==
                                                  Gametype.StoryLines)
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          5.0, 0.0, 0.0, 0.0),
                                                  child: Text(
                                                    answer2LobbyRecord.theme,
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily: 'sanfran',
                                                          fontSize: 18.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        ),
                                                  ),
                                                ),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              if (_model.show == true)
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 100.0, 0.0, 0.0),
                                  child: Container(
                                    width: 277.7,
                                    height: 130.5,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          FlutterFlowTheme.of(context)
                                              .chatBubbleBlue,
                                          FlutterFlowTheme.of(context).accent3
                                        ],
                                        stops: [0.0, 1.0],
                                        begin: AlignmentDirectional(0.0, -1.0),
                                        end: AlignmentDirectional(0, 1.0),
                                      ),
                                      borderRadius: BorderRadius.circular(16.0),
                                      border: Border.all(
                                        color: FlutterFlowTheme.of(context)
                                            .warning,
                                        width: 3.0,
                                      ),
                                    ),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: [
                                        Padding(
                                          padding: EdgeInsets.all(8.0),
                                          child: FFButtonWidget(
                                            onPressed: () async {
                                              if (answer2LobbyRecord.gametype ==
                                                  Gametype.LaughLines) {
                                                _model.blinCopy =
                                                    await queryBlindsidedRecordOnce(
                                                  singleRecord: true,
                                                ).then((s) => s.firstOrNull);

                                                var lobbyRecordReference1 =
                                                    LobbyRecord.collection
                                                        .doc();
                                                await lobbyRecordReference1
                                                    .set({
                                                  ...createLobbyRecordData(
                                                    card1: _model.blinCopy?.c1
                                                        .elementAtOrNull(
                                                            random_data
                                                                .randomInteger(
                                                                    0,
                                                                    _model
                                                                        .blinCopy!
                                                                        .c1
                                                                        .length)),
                                                    card2: _model.blinCopy?.c2
                                                        .elementAtOrNull(
                                                            random_data
                                                                .randomInteger(
                                                                    0,
                                                                    _model
                                                                        .blinCopy!
                                                                        .c2
                                                                        .length)),
                                                    card3: _model.blinCopy?.c3
                                                        .elementAtOrNull(
                                                            random_data
                                                                .randomInteger(
                                                                    0,
                                                                    _model
                                                                        .blinCopy!
                                                                        .c3
                                                                        .length)),
                                                    card5: _model.blinCopy?.c5
                                                        .elementAtOrNull(
                                                            random_data
                                                                .randomInteger(
                                                                    0,
                                                                    _model
                                                                        .blinCopy!
                                                                        .c5
                                                                        .length)),
                                                    card4: _model.blinCopy?.c4
                                                        .elementAtOrNull(
                                                            random_data
                                                                .randomInteger(
                                                                    0,
                                                                    _model
                                                                        .blinCopy!
                                                                        .c4
                                                                        .length)),
                                                    gametype:
                                                        Gametype.LaughLines,
                                                    player1: answer2LobbyRecord
                                                        .player1,
                                                    player2: answer2LobbyRecord
                                                        .player2,
                                                    player3: answer2LobbyRecord
                                                        .player3,
                                                    player4: answer2LobbyRecord
                                                        .player4,
                                                    player5: answer2LobbyRecord
                                                        .player5,
                                                  ),
                                                  ...mapToFirestore(
                                                    {
                                                      'Gameplayers':
                                                          answer2LobbyRecord
                                                              .gameplayers,
                                                    },
                                                  ),
                                                });
                                                _model.gamee1Copy = LobbyRecord
                                                    .getDocumentFromData({
                                                  ...createLobbyRecordData(
                                                    card1: _model.blinCopy?.c1
                                                        .elementAtOrNull(
                                                            random_data
                                                                .randomInteger(
                                                                    0,
                                                                    _model
                                                                        .blinCopy!
                                                                        .c1
                                                                        .length)),
                                                    card2: _model.blinCopy?.c2
                                                        .elementAtOrNull(
                                                            random_data
                                                                .randomInteger(
                                                                    0,
                                                                    _model
                                                                        .blinCopy!
                                                                        .c2
                                                                        .length)),
                                                    card3: _model.blinCopy?.c3
                                                        .elementAtOrNull(
                                                            random_data
                                                                .randomInteger(
                                                                    0,
                                                                    _model
                                                                        .blinCopy!
                                                                        .c3
                                                                        .length)),
                                                    card5: _model.blinCopy?.c5
                                                        .elementAtOrNull(
                                                            random_data
                                                                .randomInteger(
                                                                    0,
                                                                    _model
                                                                        .blinCopy!
                                                                        .c5
                                                                        .length)),
                                                    card4: _model.blinCopy?.c4
                                                        .elementAtOrNull(
                                                            random_data
                                                                .randomInteger(
                                                                    0,
                                                                    _model
                                                                        .blinCopy!
                                                                        .c4
                                                                        .length)),
                                                    gametype:
                                                        Gametype.LaughLines,
                                                    player1: answer2LobbyRecord
                                                        .player1,
                                                    player2: answer2LobbyRecord
                                                        .player2,
                                                    player3: answer2LobbyRecord
                                                        .player3,
                                                    player4: answer2LobbyRecord
                                                        .player4,
                                                    player5: answer2LobbyRecord
                                                        .player5,
                                                  ),
                                                  ...mapToFirestore(
                                                    {
                                                      'Gameplayers':
                                                          answer2LobbyRecord
                                                              .gameplayers,
                                                    },
                                                  ),
                                                }, lobbyRecordReference1);
                                                _model.backup1 =
                                                    await queryBackupsRecordOnce(
                                                  singleRecord: true,
                                                ).then((s) => s.firstOrNull);

                                                await _model
                                                    .gamee1Copy!.reference
                                                    .update(
                                                        createLobbyRecordData(
                                                  card1: _model.gamee1Copy
                                                                  ?.card1 ==
                                                              null ||
                                                          _model.gamee1Copy
                                                                  ?.card1 ==
                                                              ''
                                                      ? (_model
                                                          .backup1?.laughlines
                                                          .elementAtOrNull(
                                                              random_data.randomInteger(
                                                                  0,
                                                                  _model
                                                                      .backup1!
                                                                      .laughlines
                                                                      .length)))
                                                      : _model
                                                          .gamee1Copy?.card1,
                                                  card2: _model.gamee1Copy
                                                                  ?.card2 ==
                                                              null ||
                                                          _model.gamee1Copy
                                                                  ?.card2 ==
                                                              ''
                                                      ? (_model
                                                          .backup1?.laughlines
                                                          .elementAtOrNull(
                                                              random_data.randomInteger(
                                                                  0,
                                                                  _model
                                                                      .backup1!
                                                                      .laughlines
                                                                      .length)))
                                                      : _model
                                                          .gamee1Copy?.card2,
                                                  card3: _model.gamee1Copy
                                                                  ?.card3 ==
                                                              null ||
                                                          _model.gamee1Copy
                                                                  ?.card3 ==
                                                              ''
                                                      ? (_model
                                                          .backup1?.laughlines
                                                          .elementAtOrNull(
                                                              random_data.randomInteger(
                                                                  0,
                                                                  _model
                                                                      .backup1!
                                                                      .laughlines
                                                                      .length)))
                                                      : _model
                                                          .gamee1Copy?.card3,
                                                  card4: _model.gamee1Copy
                                                                  ?.card4 ==
                                                              null ||
                                                          _model.gamee1Copy
                                                                  ?.card4 ==
                                                              ''
                                                      ? (_model
                                                          .backup1?.laughlines
                                                          .elementAtOrNull(
                                                              random_data.randomInteger(
                                                                  0,
                                                                  _model
                                                                      .backup1!
                                                                      .laughlines
                                                                      .length)))
                                                      : _model
                                                          .gamee1Copy?.card4,
                                                  card5: _model.gamee1Copy
                                                                  ?.card5 ==
                                                              null ||
                                                          _model.gamee1Copy
                                                                  ?.card5 ==
                                                              ''
                                                      ? (_model
                                                          .backup1?.laughlines
                                                          .elementAtOrNull(
                                                              random_data.randomInteger(
                                                                  0,
                                                                  _model
                                                                      .backup1!
                                                                      .laughlines
                                                                      .length)))
                                                      : _model
                                                          .gamee1Copy?.card5,
                                                ));

                                                await containerLobbyRecord
                                                    .reference
                                                    .update(
                                                        createLobbyRecordData(
                                                  next: _model
                                                      .gamee1Copy?.reference,
                                                ));
                                              } else {
                                                if (answer2LobbyRecord
                                                        .gametype ==
                                                    Gametype.StoryLines) {
                                                  _model.frieCopy =
                                                      await queryFriendsidedRecordOnce(
                                                    singleRecord: true,
                                                  ).then((s) => s.firstOrNull);
                                                  _model.themCopy =
                                                      await queryThemeRecordOnce(
                                                    singleRecord: true,
                                                  ).then((s) => s.firstOrNull);

                                                  var lobbyRecordReference2 =
                                                      LobbyRecord.collection
                                                          .doc();
                                                  await lobbyRecordReference2
                                                      .set({
                                                    ...createLobbyRecordData(
                                                      theme: _model
                                                          .themCopy?.list
                                                          .elementAtOrNull(
                                                              random_data.randomInteger(
                                                                  0,
                                                                  _model
                                                                      .themCopy!
                                                                      .list
                                                                      .length)),
                                                      themeplayer: answer2LobbyRecord
                                                          .gameplayers
                                                          .elementAtOrNull(random_data
                                                              .randomInteger(
                                                                  0,
                                                                  answer2LobbyRecord
                                                                      .gameplayers
                                                                      .length)),
                                                      card1: _model.frieCopy?.c1
                                                          .elementAtOrNull(random_data
                                                              .randomInteger(
                                                                  0,
                                                                  _model
                                                                      .frieCopy!
                                                                      .c1
                                                                      .length)),
                                                      card2: _model.frieCopy?.c2
                                                          .elementAtOrNull(random_data
                                                              .randomInteger(
                                                                  0,
                                                                  _model
                                                                      .frieCopy!
                                                                      .c2
                                                                      .length)),
                                                      card3: _model.frieCopy?.c3
                                                          .elementAtOrNull(random_data
                                                              .randomInteger(
                                                                  0,
                                                                  _model
                                                                      .frieCopy!
                                                                      .c3
                                                                      .length)),
                                                      card4: _model.frieCopy?.c4
                                                          .elementAtOrNull(random_data
                                                              .randomInteger(
                                                                  0,
                                                                  _model
                                                                      .frieCopy!
                                                                      .c4
                                                                      .length)),
                                                      card5: _model.frieCopy?.c5
                                                          .elementAtOrNull(random_data
                                                              .randomInteger(
                                                                  0,
                                                                  _model
                                                                      .frieCopy!
                                                                      .c5
                                                                      .length)),
                                                      gametype:
                                                          Gametype.StoryLines,
                                                      player1:
                                                          answer2LobbyRecord
                                                              .player1,
                                                      player2:
                                                          answer2LobbyRecord
                                                              .player2,
                                                      player3:
                                                          answer2LobbyRecord
                                                              .player3,
                                                      player4:
                                                          answer2LobbyRecord
                                                              .player4,
                                                      player5:
                                                          answer2LobbyRecord
                                                              .player5,
                                                    ),
                                                    ...mapToFirestore(
                                                      {
                                                        'Gameplayers':
                                                            answer2LobbyRecord
                                                                .gameplayers,
                                                      },
                                                    ),
                                                  });
                                                  _model.gamer2Copy =
                                                      LobbyRecord
                                                          .getDocumentFromData({
                                                    ...createLobbyRecordData(
                                                      theme: _model
                                                          .themCopy?.list
                                                          .elementAtOrNull(
                                                              random_data.randomInteger(
                                                                  0,
                                                                  _model
                                                                      .themCopy!
                                                                      .list
                                                                      .length)),
                                                      themeplayer: answer2LobbyRecord
                                                          .gameplayers
                                                          .elementAtOrNull(random_data
                                                              .randomInteger(
                                                                  0,
                                                                  answer2LobbyRecord
                                                                      .gameplayers
                                                                      .length)),
                                                      card1: _model.frieCopy?.c1
                                                          .elementAtOrNull(random_data
                                                              .randomInteger(
                                                                  0,
                                                                  _model
                                                                      .frieCopy!
                                                                      .c1
                                                                      .length)),
                                                      card2: _model.frieCopy?.c2
                                                          .elementAtOrNull(random_data
                                                              .randomInteger(
                                                                  0,
                                                                  _model
                                                                      .frieCopy!
                                                                      .c2
                                                                      .length)),
                                                      card3: _model.frieCopy?.c3
                                                          .elementAtOrNull(random_data
                                                              .randomInteger(
                                                                  0,
                                                                  _model
                                                                      .frieCopy!
                                                                      .c3
                                                                      .length)),
                                                      card4: _model.frieCopy?.c4
                                                          .elementAtOrNull(random_data
                                                              .randomInteger(
                                                                  0,
                                                                  _model
                                                                      .frieCopy!
                                                                      .c4
                                                                      .length)),
                                                      card5: _model.frieCopy?.c5
                                                          .elementAtOrNull(random_data
                                                              .randomInteger(
                                                                  0,
                                                                  _model
                                                                      .frieCopy!
                                                                      .c5
                                                                      .length)),
                                                      gametype:
                                                          Gametype.StoryLines,
                                                      player1:
                                                          answer2LobbyRecord
                                                              .player1,
                                                      player2:
                                                          answer2LobbyRecord
                                                              .player2,
                                                      player3:
                                                          answer2LobbyRecord
                                                              .player3,
                                                      player4:
                                                          answer2LobbyRecord
                                                              .player4,
                                                      player5:
                                                          answer2LobbyRecord
                                                              .player5,
                                                    ),
                                                    ...mapToFirestore(
                                                      {
                                                        'Gameplayers':
                                                            answer2LobbyRecord
                                                                .gameplayers,
                                                      },
                                                    ),
                                                  }, lobbyRecordReference2);
                                                  _model.backups2 =
                                                      await queryBackupsRecordOnce(
                                                    singleRecord: true,
                                                  ).then((s) => s.firstOrNull);

                                                  await _model
                                                      .gamer2Copy!.reference
                                                      .update(
                                                          createLobbyRecordData(
                                                    card1: _model.gamer2Copy
                                                                    ?.card1 ==
                                                                null ||
                                                            _model.gamer2Copy
                                                                    ?.card1 ==
                                                                ''
                                                        ? (_model
                                                            .backups2?.story
                                                            .elementAtOrNull(random_data
                                                                .randomInteger(
                                                                    0,
                                                                    _model
                                                                        .backups2!
                                                                        .story
                                                                        .length)))
                                                        : _model
                                                            .gamer2Copy?.card1,
                                                    card2: _model.gamer2Copy
                                                                    ?.card2 ==
                                                                null ||
                                                            _model.gamer2Copy
                                                                    ?.card2 ==
                                                                ''
                                                        ? (_model
                                                            .backups2?.story
                                                            .elementAtOrNull(random_data
                                                                .randomInteger(
                                                                    0,
                                                                    _model
                                                                        .backups2!
                                                                        .story
                                                                        .length)))
                                                        : _model
                                                            .gamer2Copy?.card2,
                                                    card3: _model.gamer2Copy
                                                                    ?.card3 ==
                                                                null ||
                                                            _model.gamer2Copy
                                                                    ?.card3 ==
                                                                ''
                                                        ? (_model
                                                            .backups2?.story
                                                            .elementAtOrNull(random_data
                                                                .randomInteger(
                                                                    0,
                                                                    _model
                                                                        .backups2!
                                                                        .story
                                                                        .length)))
                                                        : _model
                                                            .gamer2Copy?.card3,
                                                    card4: _model.gamer2Copy
                                                                    ?.card4 ==
                                                                null ||
                                                            _model.gamer2Copy
                                                                    ?.card4 ==
                                                                ''
                                                        ? (_model
                                                            .backups2?.story
                                                            .elementAtOrNull(random_data
                                                                .randomInteger(
                                                                    0,
                                                                    _model
                                                                        .backups2!
                                                                        .story
                                                                        .length)))
                                                        : _model
                                                            .gamer2Copy?.card5,
                                                    card5: _model.gamer2Copy
                                                                    ?.card5 ==
                                                                null ||
                                                            _model.gamer2Copy
                                                                    ?.card5 ==
                                                                ''
                                                        ? (_model
                                                            .backups2?.story
                                                            .elementAtOrNull(random_data
                                                                .randomInteger(
                                                                    0,
                                                                    _model
                                                                        .backups2!
                                                                        .story
                                                                        .length)))
                                                        : _model
                                                            .gamer2Copy?.card5,
                                                  ));

                                                  await containerLobbyRecord
                                                      .reference
                                                      .update(
                                                          createLobbyRecordData(
                                                    next: _model
                                                        .gamer2Copy?.reference,
                                                  ));
                                                } else {
                                                  if (answer2LobbyRecord
                                                          .gametype ==
                                                      Gametype.BurnLines) {
                                                    _model.burCopy =
                                                        await queryBurnRecordOnce(
                                                      singleRecord: true,
                                                    ).then((s) =>
                                                            s.firstOrNull);

                                                    var lobbyRecordReference3 =
                                                        LobbyRecord.collection
                                                            .doc();
                                                    await lobbyRecordReference3
                                                        .set({
                                                      ...createLobbyRecordData(
                                                        themeplayer: answer2LobbyRecord
                                                            .gameplayers
                                                            .elementAtOrNull(random_data
                                                                .randomInteger(
                                                                    0,
                                                                    answer2LobbyRecord
                                                                        .gameplayers
                                                                        .length)),
                                                        card1: _model
                                                            .burCopy?.c1
                                                            .elementAtOrNull(random_data
                                                                .randomInteger(
                                                                    0,
                                                                    _model
                                                                        .burCopy!
                                                                        .c1
                                                                        .length)),
                                                        card2: _model
                                                            .burCopy?.c2
                                                            .elementAtOrNull(random_data
                                                                .randomInteger(
                                                                    0,
                                                                    _model
                                                                        .burCopy!
                                                                        .c2
                                                                        .length)),
                                                        card3: _model
                                                            .burCopy?.c3
                                                            .elementAtOrNull(random_data
                                                                .randomInteger(
                                                                    0,
                                                                    _model
                                                                        .burCopy!
                                                                        .c3
                                                                        .length)),
                                                        card4: _model
                                                            .burCopy?.c4
                                                            .elementAtOrNull(random_data
                                                                .randomInteger(
                                                                    0,
                                                                    _model
                                                                        .burCopy!
                                                                        .c4
                                                                        .length)),
                                                        card5: _model
                                                            .burCopy?.c5
                                                            .elementAtOrNull(random_data
                                                                .randomInteger(
                                                                    0,
                                                                    _model
                                                                        .burCopy!
                                                                        .c5
                                                                        .length)),
                                                        gametype:
                                                            Gametype.BurnLines,
                                                        player1:
                                                            answer2LobbyRecord
                                                                .player1,
                                                        player2:
                                                            answer2LobbyRecord
                                                                .player2,
                                                        player3:
                                                            answer2LobbyRecord
                                                                .player3,
                                                        player4:
                                                            answer2LobbyRecord
                                                                .player4,
                                                        player5:
                                                            answer2LobbyRecord
                                                                .player5,
                                                      ),
                                                      ...mapToFirestore(
                                                        {
                                                          'Gameplayers':
                                                              answer2LobbyRecord
                                                                  .gameplayers,
                                                        },
                                                      ),
                                                    });
                                                    _model.gamer3Copy =
                                                        LobbyRecord
                                                            .getDocumentFromData({
                                                      ...createLobbyRecordData(
                                                        themeplayer: answer2LobbyRecord
                                                            .gameplayers
                                                            .elementAtOrNull(random_data
                                                                .randomInteger(
                                                                    0,
                                                                    answer2LobbyRecord
                                                                        .gameplayers
                                                                        .length)),
                                                        card1: _model
                                                            .burCopy?.c1
                                                            .elementAtOrNull(random_data
                                                                .randomInteger(
                                                                    0,
                                                                    _model
                                                                        .burCopy!
                                                                        .c1
                                                                        .length)),
                                                        card2: _model
                                                            .burCopy?.c2
                                                            .elementAtOrNull(random_data
                                                                .randomInteger(
                                                                    0,
                                                                    _model
                                                                        .burCopy!
                                                                        .c2
                                                                        .length)),
                                                        card3: _model
                                                            .burCopy?.c3
                                                            .elementAtOrNull(random_data
                                                                .randomInteger(
                                                                    0,
                                                                    _model
                                                                        .burCopy!
                                                                        .c3
                                                                        .length)),
                                                        card4: _model
                                                            .burCopy?.c4
                                                            .elementAtOrNull(random_data
                                                                .randomInteger(
                                                                    0,
                                                                    _model
                                                                        .burCopy!
                                                                        .c4
                                                                        .length)),
                                                        card5: _model
                                                            .burCopy?.c5
                                                            .elementAtOrNull(random_data
                                                                .randomInteger(
                                                                    0,
                                                                    _model
                                                                        .burCopy!
                                                                        .c5
                                                                        .length)),
                                                        gametype:
                                                            Gametype.BurnLines,
                                                        player1:
                                                            answer2LobbyRecord
                                                                .player1,
                                                        player2:
                                                            answer2LobbyRecord
                                                                .player2,
                                                        player3:
                                                            answer2LobbyRecord
                                                                .player3,
                                                        player4:
                                                            answer2LobbyRecord
                                                                .player4,
                                                        player5:
                                                            answer2LobbyRecord
                                                                .player5,
                                                      ),
                                                      ...mapToFirestore(
                                                        {
                                                          'Gameplayers':
                                                              answer2LobbyRecord
                                                                  .gameplayers,
                                                        },
                                                      ),
                                                    }, lobbyRecordReference3);
                                                    _model.backups3 =
                                                        await queryBackupsRecordOnce(
                                                      singleRecord: true,
                                                    ).then((s) =>
                                                            s.firstOrNull);

                                                    await _model
                                                        .gamer3Copy!.reference
                                                        .update(
                                                            createLobbyRecordData(
                                                      card1: _model.gamer3Copy
                                                                      ?.card1 ==
                                                                  null ||
                                                              _model.gamer3Copy
                                                                      ?.card1 ==
                                                                  ''
                                                          ? (_model
                                                              .backups3?.burn
                                                              .elementAtOrNull(
                                                                  random_data.randomInteger(
                                                                      0,
                                                                      _model
                                                                          .backups3!
                                                                          .burn
                                                                          .length)))
                                                          : _model.gamer3Copy
                                                              ?.card1,
                                                      card2: _model.gamer3Copy
                                                                      ?.card2 ==
                                                                  null ||
                                                              _model.gamer3Copy
                                                                      ?.card2 ==
                                                                  ''
                                                          ? (_model
                                                              .backups3?.burn
                                                              .elementAtOrNull(
                                                                  random_data.randomInteger(
                                                                      0,
                                                                      _model
                                                                          .backups3!
                                                                          .burn
                                                                          .length)))
                                                          : _model.gamer3Copy
                                                              ?.card2,
                                                      card3: _model.gamer3Copy
                                                                      ?.card3 ==
                                                                  null ||
                                                              _model.gamer3Copy
                                                                      ?.card3 ==
                                                                  ''
                                                          ? (_model
                                                              .backups3?.burn
                                                              .elementAtOrNull(
                                                                  random_data.randomInteger(
                                                                      0,
                                                                      _model
                                                                          .backups3!
                                                                          .burn
                                                                          .length)))
                                                          : _model.gamer3Copy
                                                              ?.card3,
                                                      card4: _model.gamer3Copy
                                                                      ?.card4 ==
                                                                  null ||
                                                              _model.gamer3Copy
                                                                      ?.card4 ==
                                                                  ''
                                                          ? (_model
                                                              .backups3?.burn
                                                              .elementAtOrNull(
                                                                  random_data.randomInteger(
                                                                      0,
                                                                      _model
                                                                          .backups3!
                                                                          .burn
                                                                          .length)))
                                                          : _model.gamer3Copy
                                                              ?.card4,
                                                      card5: _model.gamer3Copy
                                                                      ?.card5 ==
                                                                  null ||
                                                              _model.gamer3Copy
                                                                      ?.card5 ==
                                                                  ''
                                                          ? (_model
                                                              .backups3?.burn
                                                              .elementAtOrNull(
                                                                  random_data.randomInteger(
                                                                      0,
                                                                      _model
                                                                          .backups3!
                                                                          .burn
                                                                          .length)))
                                                          : _model.gamer3Copy
                                                              ?.card5,
                                                    ));

                                                    await containerLobbyRecord
                                                        .reference
                                                        .update(
                                                            createLobbyRecordData(
                                                      next: _model.gamer3Copy
                                                          ?.reference,
                                                    ));
                                                  } else {
                                                    if (answer2LobbyRecord
                                                            .gametype ==
                                                        Gametype.AfterDark) {
                                                      _model.xxx =
                                                          await queryXxxRecordOnce(
                                                        singleRecord: true,
                                                      ).then((s) =>
                                                              s.firstOrNull);

                                                      var lobbyRecordReference4 =
                                                          LobbyRecord.collection
                                                              .doc();
                                                      await lobbyRecordReference4
                                                          .set({
                                                        ...createLobbyRecordData(
                                                          card1: _model.xxx?.c1
                                                              .elementAtOrNull(
                                                                  random_data.randomInteger(
                                                                      0,
                                                                      _model
                                                                          .xxx!
                                                                          .c1
                                                                          .length)),
                                                          card2: _model.xxx?.c2
                                                              .elementAtOrNull(
                                                                  random_data.randomInteger(
                                                                      0,
                                                                      _model
                                                                          .xxx!
                                                                          .c2
                                                                          .length)),
                                                          card3: _model.xxx?.c3
                                                              .elementAtOrNull(
                                                                  random_data.randomInteger(
                                                                      0,
                                                                      _model
                                                                          .xxx!
                                                                          .c3
                                                                          .length)),
                                                          card4: _model.xxx?.c4
                                                              .elementAtOrNull(
                                                                  random_data.randomInteger(
                                                                      0,
                                                                      _model
                                                                          .xxx!
                                                                          .c4
                                                                          .length)),
                                                          card5: _model.xxx?.c5
                                                              .elementAtOrNull(
                                                                  random_data.randomInteger(
                                                                      0,
                                                                      _model
                                                                          .xxx!
                                                                          .c5
                                                                          .length)),
                                                          gametype: Gametype
                                                              .AfterDark,
                                                          player1:
                                                              answer2LobbyRecord
                                                                  .player1,
                                                          player2:
                                                              answer2LobbyRecord
                                                                  .player2,
                                                          player3:
                                                              answer2LobbyRecord
                                                                  .player3,
                                                          player4:
                                                              answer2LobbyRecord
                                                                  .player4,
                                                          player5:
                                                              answer2LobbyRecord
                                                                  .player5,
                                                        ),
                                                        ...mapToFirestore(
                                                          {
                                                            'Gameplayers':
                                                                answer2LobbyRecord
                                                                    .gameplayers,
                                                          },
                                                        ),
                                                      });
                                                      _model.gamer4 = LobbyRecord
                                                          .getDocumentFromData({
                                                        ...createLobbyRecordData(
                                                          card1: _model.xxx?.c1
                                                              .elementAtOrNull(
                                                                  random_data.randomInteger(
                                                                      0,
                                                                      _model
                                                                          .xxx!
                                                                          .c1
                                                                          .length)),
                                                          card2: _model.xxx?.c2
                                                              .elementAtOrNull(
                                                                  random_data.randomInteger(
                                                                      0,
                                                                      _model
                                                                          .xxx!
                                                                          .c2
                                                                          .length)),
                                                          card3: _model.xxx?.c3
                                                              .elementAtOrNull(
                                                                  random_data.randomInteger(
                                                                      0,
                                                                      _model
                                                                          .xxx!
                                                                          .c3
                                                                          .length)),
                                                          card4: _model.xxx?.c4
                                                              .elementAtOrNull(
                                                                  random_data.randomInteger(
                                                                      0,
                                                                      _model
                                                                          .xxx!
                                                                          .c4
                                                                          .length)),
                                                          card5: _model.xxx?.c5
                                                              .elementAtOrNull(
                                                                  random_data.randomInteger(
                                                                      0,
                                                                      _model
                                                                          .xxx!
                                                                          .c5
                                                                          .length)),
                                                          gametype: Gametype
                                                              .AfterDark,
                                                          player1:
                                                              answer2LobbyRecord
                                                                  .player1,
                                                          player2:
                                                              answer2LobbyRecord
                                                                  .player2,
                                                          player3:
                                                              answer2LobbyRecord
                                                                  .player3,
                                                          player4:
                                                              answer2LobbyRecord
                                                                  .player4,
                                                          player5:
                                                              answer2LobbyRecord
                                                                  .player5,
                                                        ),
                                                        ...mapToFirestore(
                                                          {
                                                            'Gameplayers':
                                                                answer2LobbyRecord
                                                                    .gameplayers,
                                                          },
                                                        ),
                                                      }, lobbyRecordReference4);
                                                      _model.backups4 =
                                                          await queryBackupsRecordOnce(
                                                        singleRecord: true,
                                                      ).then((s) =>
                                                              s.firstOrNull);

                                                      await _model
                                                          .gamer4!.reference
                                                          .update(
                                                              createLobbyRecordData(
                                                        card1: _model.gamer4
                                                                        ?.card1 ==
                                                                    null ||
                                                                _model.gamer4
                                                                        ?.card1 ==
                                                                    ''
                                                            ? (_model
                                                                .backups4?.xxx
                                                                .elementAtOrNull(
                                                                    random_data.randomInteger(
                                                                        0,
                                                                        _model
                                                                            .backups4!
                                                                            .xxx
                                                                            .length)))
                                                            : _model
                                                                .gamer4?.card1,
                                                        card2: _model.gamer4
                                                                        ?.card2 ==
                                                                    null ||
                                                                _model.gamer4
                                                                        ?.card2 ==
                                                                    ''
                                                            ? (_model
                                                                .backups4?.xxx
                                                                .elementAtOrNull(
                                                                    random_data.randomInteger(
                                                                        0,
                                                                        _model
                                                                            .backups4!
                                                                            .xxx
                                                                            .length)))
                                                            : _model
                                                                .gamer4?.card2,
                                                        card3: _model.gamer4
                                                                        ?.card3 ==
                                                                    null ||
                                                                _model.gamer4
                                                                        ?.card3 ==
                                                                    ''
                                                            ? (_model
                                                                .backups4?.xxx
                                                                .elementAtOrNull(
                                                                    random_data.randomInteger(
                                                                        0,
                                                                        _model
                                                                            .backups4!
                                                                            .xxx
                                                                            .length)))
                                                            : _model
                                                                .gamer4?.card3,
                                                        card4: _model.gamer4
                                                                        ?.card4 ==
                                                                    null ||
                                                                _model.gamer4
                                                                        ?.card4 ==
                                                                    ''
                                                            ? (_model
                                                                .backups4?.xxx
                                                                .elementAtOrNull(
                                                                    random_data.randomInteger(
                                                                        0,
                                                                        _model
                                                                            .backups4!
                                                                            .xxx
                                                                            .length)))
                                                            : _model
                                                                .gamer4?.card4,
                                                        card5: _model.gamer4
                                                                        ?.card5 ==
                                                                    null ||
                                                                _model.gamer4
                                                                        ?.card5 ==
                                                                    ''
                                                            ? (_model
                                                                .backups4?.xxx
                                                                .elementAtOrNull(
                                                                    random_data.randomInteger(
                                                                        0,
                                                                        _model
                                                                            .backups4!
                                                                            .xxx
                                                                            .length)))
                                                            : _model
                                                                .gamer4?.card5,
                                                      ));

                                                      await containerLobbyRecord
                                                          .reference
                                                          .update(
                                                              createLobbyRecordData(
                                                        next: _model
                                                            .gamer4?.reference,
                                                      ));
                                                    }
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

                                              safeSetState(() {});
                                            },
                                            text: 'PLAY AGAIN',
                                            options: FFButtonOptions(
                                              width: 200.0,
                                              height: 40.0,
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      16.0, 0.0, 16.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: Color(0xFA000000),
                                              textStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        fontSize: 22.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                              elevation: 0.0,
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                width: 3.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: EdgeInsets.all(8.0),
                                          child: FFButtonWidget(
                                            onPressed: () async {
                                              await answer2LobbyRecord.reference
                                                  .delete();

                                              context.pushNamed(
                                                  HomepageWidget.routeName);
                                            },
                                            text: 'LEAVE GAME',
                                            options: FFButtonOptions(
                                              width: 200.0,
                                              height: 40.0,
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
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'goldman',
                                                        color: Colors.white,
                                                        fontSize: 22.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                              elevation: 0.0,
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                width: 3.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              if (_model.show == false)
                                Container(
                                  decoration: BoxDecoration(),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 10.0, 0.0, 0.0),
                                        child: Container(
                                          constraints: BoxConstraints(
                                            minWidth: MediaQuery.sizeOf(context)
                                                    .width *
                                                0.85,
                                            minHeight: 40.0,
                                            maxWidth: MediaQuery.sizeOf(context)
                                                    .width *
                                                0.85,
                                          ),
                                          decoration: BoxDecoration(
                                            color: FlutterFlowTheme.of(context)
                                                .warning,
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                            border: Border.all(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryBackground,
                                              width: 3.0,
                                            ),
                                          ),
                                          child: Align(
                                            alignment: AlignmentDirectional(
                                                -1.0, -1.0),
                                            child: Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      10.0, 0.0, 0.0, 0.0),
                                              child: Text(
                                                answer2LobbyRecord.card1,
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily: 'Rubik',
                                                          color:
                                                              Color(0xFF020202),
                                                          fontSize: 18.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Align(
                                            alignment:
                                                AlignmentDirectional(-1.0, 0.0),
                                            child: Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 5.0, 0.0, 0.0),
                                              child: InkWell(
                                                splashColor: Colors.transparent,
                                                focusColor: Colors.transparent,
                                                hoverColor: Colors.transparent,
                                                highlightColor:
                                                    Colors.transparent,
                                                onTap: () async {
                                                  if ((containerLobbyRecord
                                                              .order
                                                              .elementAtOrNull(
                                                                  5) ==
                                                          1) &&
                                                      (containerLobbyRecord
                                                              .player1 !=
                                                          currentUserReference)) {
                                                    await containerLobbyRecord
                                                        .reference
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'vote1': FieldValue
                                                              .increment(1),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    if ((containerLobbyRecord
                                                                .order
                                                                .elementAtOrNull(
                                                                    5) ==
                                                            2) &&
                                                        (containerLobbyRecord
                                                                .player2 !=
                                                            currentUserReference)) {
                                                      await containerLobbyRecord
                                                          .reference
                                                          .update({
                                                        ...mapToFirestore(
                                                          {
                                                            'vote2': FieldValue
                                                                .increment(1),
                                                          },
                                                        ),
                                                      });
                                                    } else {
                                                      if ((containerLobbyRecord
                                                                  .order
                                                                  .elementAtOrNull(
                                                                      5) ==
                                                              3) &&
                                                          (containerLobbyRecord
                                                                  .player3 !=
                                                              currentUserReference)) {
                                                        await containerLobbyRecord
                                                            .reference
                                                            .update({
                                                          ...mapToFirestore(
                                                            {
                                                              'vote3': FieldValue
                                                                  .increment(1),
                                                            },
                                                          ),
                                                        });
                                                      } else {
                                                        if ((containerLobbyRecord
                                                                    .order
                                                                    .elementAtOrNull(
                                                                        5) ==
                                                                4) &&
                                                            (containerLobbyRecord
                                                                    .player4 !=
                                                                currentUserReference)) {
                                                          await containerLobbyRecord
                                                              .reference
                                                              .update({
                                                            ...mapToFirestore(
                                                              {
                                                                'vote4': FieldValue
                                                                    .increment(
                                                                        1),
                                                              },
                                                            ),
                                                          });
                                                        } else {
                                                          if (containerLobbyRecord
                                                                  .player5 !=
                                                              currentUserReference) {
                                                            await containerLobbyRecord
                                                                .reference
                                                                .update({
                                                              ...mapToFirestore(
                                                                {
                                                                  'vote5': FieldValue
                                                                      .increment(
                                                                          1),
                                                                },
                                                              ),
                                                            });
                                                          }
                                                        }
                                                      }
                                                    }
                                                  }

                                                  context.pushNamed(
                                                    Answer3Widget.routeName,
                                                    queryParameters: {
                                                      'lob': serializeParam(
                                                        containerLobbyRecord
                                                            .reference,
                                                        ParamType
                                                            .DocumentReference,
                                                      ),
                                                      'lobby': serializeParam(
                                                        containerLobbyRecord,
                                                        ParamType.Document,
                                                      ),
                                                    }.withoutNulls,
                                                    extra: <String, dynamic>{
                                                      'lobby':
                                                          containerLobbyRecord,
                                                    },
                                                  );
                                                },
                                                child: Container(
                                                  constraints: BoxConstraints(
                                                    minWidth: MediaQuery.sizeOf(
                                                                context)
                                                            .width *
                                                        0.85,
                                                    minHeight: 40.0,
                                                    maxWidth: MediaQuery.sizeOf(
                                                                context)
                                                            .width *
                                                        0.85,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .secondaryText,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            16.0),
                                                    border: Border.all(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primaryText,
                                                      width: 3.0,
                                                    ),
                                                  ),
                                                  child: Align(
                                                    alignment:
                                                        AlignmentDirectional(
                                                            -1.0, 0.0),
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  25.0,
                                                                  0.0,
                                                                  0.0,
                                                                  0.0),
                                                      child: Text(
                                                        valueOrDefault<String>(
                                                          answer2LobbyRecord
                                                                      .gameplayers
                                                                      .length ==
                                                                  4
                                                              ? valueOrDefault<
                                                                  String>(
                                                                  answer2LobbyRecord
                                                                              .order
                                                                              .elementAtOrNull(
                                                                                  6) ==
                                                                          1
                                                                      ? answer2LobbyRecord
                                                                          .answer1
                                                                          .firstOrNull
                                                                      : (answer2LobbyRecord.order.elementAtOrNull(6) ==
                                                                              2
                                                                          ? answer2LobbyRecord
                                                                              .answer2
                                                                              .firstOrNull
                                                                          : (answer2LobbyRecord.order.elementAtOrNull(6) == 3
                                                                              ? answer2LobbyRecord.answer3.firstOrNull
                                                                              : (answer2LobbyRecord.order.elementAtOrNull(6) == 4 ? answer2LobbyRecord.amswer4.firstOrNull : answer2LobbyRecord.amswer5.firstOrNull))),
                                                                  '-',
                                                                )
                                                              : containerLobbyRecord
                                                                  .answer2
                                                                  .firstOrNull,
                                                          '-',
                                                        ),
                                                        textAlign:
                                                            TextAlign.start,
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .override(
                                                                  fontFamily:
                                                                      'archivo',
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .primaryText,
                                                                  fontSize:
                                                                      18.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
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
                                        alignment:
                                            AlignmentDirectional(1.0, 0.0),
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 10.0, 0.0, 0.0),
                                          child: Container(
                                            constraints: BoxConstraints(
                                              minWidth:
                                                  MediaQuery.sizeOf(context)
                                                          .width *
                                                      0.85,
                                              minHeight: 40.0,
                                              maxWidth:
                                                  MediaQuery.sizeOf(context)
                                                          .width *
                                                      0.85,
                                            ),
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .warning,
                                              borderRadius:
                                                  BorderRadius.circular(10.0),
                                              border: Border.all(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 3.0,
                                              ),
                                            ),
                                            child: Align(
                                              alignment: AlignmentDirectional(
                                                  1.0, -1.0),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        10.0, 0.0, 10.0, 0.0),
                                                child: Text(
                                                  answer2LobbyRecord.card2,
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily: 'Rubik',
                                                        color:
                                                            Color(0xFF050C10),
                                                        fontSize: 18.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          Align(
                                            alignment:
                                                AlignmentDirectional(1.0, 0.0),
                                            child: Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 5.0, 0.0, 0.0),
                                              child: InkWell(
                                                splashColor: Colors.transparent,
                                                focusColor: Colors.transparent,
                                                hoverColor: Colors.transparent,
                                                highlightColor:
                                                    Colors.transparent,
                                                onTap: () async {
                                                  if ((containerLobbyRecord
                                                              .order
                                                              .elementAtOrNull(
                                                                  6) ==
                                                          1) &&
                                                      (containerLobbyRecord
                                                              .player1 !=
                                                          currentUserReference)) {
                                                    await containerLobbyRecord
                                                        .reference
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'vote1': FieldValue
                                                              .increment(1),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    if ((containerLobbyRecord
                                                                .order
                                                                .elementAtOrNull(
                                                                    6) ==
                                                            2) &&
                                                        (containerLobbyRecord
                                                                .player2 !=
                                                            currentUserReference)) {
                                                      await containerLobbyRecord
                                                          .reference
                                                          .update({
                                                        ...mapToFirestore(
                                                          {
                                                            'vote2': FieldValue
                                                                .increment(1),
                                                          },
                                                        ),
                                                      });
                                                    } else {
                                                      if ((containerLobbyRecord
                                                                  .order
                                                                  .elementAtOrNull(
                                                                      6) ==
                                                              3) &&
                                                          (containerLobbyRecord
                                                                  .player3 !=
                                                              currentUserReference)) {
                                                        await containerLobbyRecord
                                                            .reference
                                                            .update({
                                                          ...mapToFirestore(
                                                            {
                                                              'vote3': FieldValue
                                                                  .increment(1),
                                                            },
                                                          ),
                                                        });
                                                      } else {
                                                        if ((containerLobbyRecord
                                                                    .order
                                                                    .elementAtOrNull(
                                                                        6) ==
                                                                4) &&
                                                            (containerLobbyRecord
                                                                    .player4 !=
                                                                currentUserReference)) {
                                                          await containerLobbyRecord
                                                              .reference
                                                              .update({
                                                            ...mapToFirestore(
                                                              {
                                                                'vote4': FieldValue
                                                                    .increment(
                                                                        1),
                                                              },
                                                            ),
                                                          });
                                                        } else {
                                                          if (containerLobbyRecord
                                                                  .player5 !=
                                                              currentUserReference) {
                                                            await containerLobbyRecord
                                                                .reference
                                                                .update({
                                                              ...mapToFirestore(
                                                                {
                                                                  'vote5': FieldValue
                                                                      .increment(
                                                                          1),
                                                                },
                                                              ),
                                                            });
                                                          }
                                                        }
                                                      }
                                                    }
                                                  }

                                                  context.pushNamed(
                                                    Answer3Widget.routeName,
                                                    queryParameters: {
                                                      'lob': serializeParam(
                                                        containerLobbyRecord
                                                            .reference,
                                                        ParamType
                                                            .DocumentReference,
                                                      ),
                                                      'lobby': serializeParam(
                                                        containerLobbyRecord,
                                                        ParamType.Document,
                                                      ),
                                                    }.withoutNulls,
                                                    extra: <String, dynamic>{
                                                      'lobby':
                                                          containerLobbyRecord,
                                                    },
                                                  );
                                                },
                                                child: Container(
                                                  constraints: BoxConstraints(
                                                    minWidth: MediaQuery.sizeOf(
                                                                context)
                                                            .width *
                                                        0.85,
                                                    minHeight: 40.0,
                                                    maxWidth: MediaQuery.sizeOf(
                                                                context)
                                                            .width *
                                                        0.85,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .secondaryText,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            16.0),
                                                    border: Border.all(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primaryText,
                                                      width: 3.0,
                                                    ),
                                                  ),
                                                  child: Align(
                                                    alignment:
                                                        AlignmentDirectional(
                                                            1.0, 0.0),
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  0.0,
                                                                  25.0,
                                                                  0.0),
                                                      child: Text(
                                                        valueOrDefault<String>(
                                                          answer2LobbyRecord
                                                                      .gameplayers
                                                                      .length ==
                                                                  4
                                                              ? valueOrDefault<
                                                                  String>(
                                                                  answer2LobbyRecord.order.elementAtOrNull(6) ==
                                                                          1
                                                                      ? answer2LobbyRecord
                                                                          .answer1
                                                                          .elementAtOrNull(
                                                                              1)
                                                                      : (answer2LobbyRecord.order.elementAtOrNull(6) ==
                                                                              2
                                                                          ? answer2LobbyRecord.answer2.elementAtOrNull(
                                                                              1)
                                                                          : (answer2LobbyRecord.order.elementAtOrNull(6) == 3
                                                                              ? answer2LobbyRecord.answer3.elementAtOrNull(1)
                                                                              : (answer2LobbyRecord.order.elementAtOrNull(6) == 4 ? answer2LobbyRecord.amswer4.elementAtOrNull(1) : answer2LobbyRecord.amswer5.elementAtOrNull(1)))),
                                                                  '-',
                                                                )
                                                              : (answer2LobbyRecord
                                                                          .player3 !=
                                                                      null
                                                                  ? answer2LobbyRecord
                                                                      .answer3
                                                                      .elementAtOrNull(
                                                                          1)
                                                                  : (answer2LobbyRecord
                                                                              .player3 ==
                                                                          null
                                                                      ? answer2LobbyRecord
                                                                          .answer1
                                                                          .elementAtOrNull(
                                                                              1)
                                                                      : '')),
                                                          '-',
                                                        ),
                                                        textAlign:
                                                            TextAlign.end,
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .override(
                                                                  fontFamily:
                                                                      'archivo',
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .primaryText,
                                                                  fontSize:
                                                                      18.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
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
                                        alignment:
                                            AlignmentDirectional(-1.0, 0.0),
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 10.0, 0.0, 0.0),
                                          child: Container(
                                            constraints: BoxConstraints(
                                              minWidth:
                                                  MediaQuery.sizeOf(context)
                                                          .width *
                                                      0.85,
                                              minHeight: 40.0,
                                              maxWidth:
                                                  MediaQuery.sizeOf(context)
                                                          .width *
                                                      0.85,
                                            ),
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .warning,
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                              border: Border.all(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 3.0,
                                              ),
                                            ),
                                            child: Align(
                                              alignment: AlignmentDirectional(
                                                  -1.0, -1.0),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        10.0, 0.0, 10.0, 0.0),
                                                child: Text(
                                                  answer2LobbyRecord.card3,
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily: 'Rubik',
                                                        color:
                                                            Color(0xFF111B20),
                                                        fontSize: 18.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Align(
                                            alignment:
                                                AlignmentDirectional(-1.0, 0.0),
                                            child: Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 5.0, 0.0, 0.0),
                                              child: InkWell(
                                                splashColor: Colors.transparent,
                                                focusColor: Colors.transparent,
                                                hoverColor: Colors.transparent,
                                                highlightColor:
                                                    Colors.transparent,
                                                onTap: () async {
                                                  if ((containerLobbyRecord
                                                              .order
                                                              .elementAtOrNull(
                                                                  7) ==
                                                          1) &&
                                                      (containerLobbyRecord
                                                              .player1 !=
                                                          currentUserReference)) {
                                                    await containerLobbyRecord
                                                        .reference
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'vote1': FieldValue
                                                              .increment(1),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    if ((containerLobbyRecord
                                                                .order
                                                                .elementAtOrNull(
                                                                    7) ==
                                                            2) &&
                                                        (containerLobbyRecord
                                                                .player2 !=
                                                            currentUserReference)) {
                                                      await containerLobbyRecord
                                                          .reference
                                                          .update({
                                                        ...mapToFirestore(
                                                          {
                                                            'vote2': FieldValue
                                                                .increment(1),
                                                          },
                                                        ),
                                                      });
                                                    } else {
                                                      if ((containerLobbyRecord
                                                                  .order
                                                                  .elementAtOrNull(
                                                                      7) ==
                                                              3) &&
                                                          (containerLobbyRecord
                                                                  .player3 !=
                                                              currentUserReference)) {
                                                        await containerLobbyRecord
                                                            .reference
                                                            .update({
                                                          ...mapToFirestore(
                                                            {
                                                              'vote3': FieldValue
                                                                  .increment(1),
                                                            },
                                                          ),
                                                        });
                                                      } else {
                                                        if ((containerLobbyRecord
                                                                    .order
                                                                    .elementAtOrNull(
                                                                        7) ==
                                                                4) &&
                                                            (containerLobbyRecord
                                                                    .player4 !=
                                                                currentUserReference)) {
                                                          await containerLobbyRecord
                                                              .reference
                                                              .update({
                                                            ...mapToFirestore(
                                                              {
                                                                'vote4': FieldValue
                                                                    .increment(
                                                                        1),
                                                              },
                                                            ),
                                                          });
                                                        } else {
                                                          if (containerLobbyRecord
                                                                  .player5 !=
                                                              currentUserReference) {
                                                            await containerLobbyRecord
                                                                .reference
                                                                .update({
                                                              ...mapToFirestore(
                                                                {
                                                                  'vote5': FieldValue
                                                                      .increment(
                                                                          1),
                                                                },
                                                              ),
                                                            });
                                                          }
                                                        }
                                                      }
                                                    }
                                                  }

                                                  context.pushNamed(
                                                    Answer3Widget.routeName,
                                                    queryParameters: {
                                                      'lob': serializeParam(
                                                        containerLobbyRecord
                                                            .reference,
                                                        ParamType
                                                            .DocumentReference,
                                                      ),
                                                      'lobby': serializeParam(
                                                        containerLobbyRecord,
                                                        ParamType.Document,
                                                      ),
                                                    }.withoutNulls,
                                                    extra: <String, dynamic>{
                                                      'lobby':
                                                          containerLobbyRecord,
                                                    },
                                                  );
                                                },
                                                child: Container(
                                                  constraints: BoxConstraints(
                                                    minWidth: MediaQuery.sizeOf(
                                                                context)
                                                            .width *
                                                        0.85,
                                                    minHeight: 40.0,
                                                    maxWidth: MediaQuery.sizeOf(
                                                                context)
                                                            .width *
                                                        0.85,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primaryBackground,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            14.0),
                                                    border: Border.all(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primaryText,
                                                      width: 3.0,
                                                    ),
                                                  ),
                                                  child: Align(
                                                    alignment:
                                                        AlignmentDirectional(
                                                            -1.0, 0.0),
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  25.0,
                                                                  0.0,
                                                                  0.0,
                                                                  0.0),
                                                      child: Text(
                                                        valueOrDefault<String>(
                                                          answer2LobbyRecord
                                                                      .order
                                                                      .elementAtOrNull(
                                                                          7) ==
                                                                  4
                                                              ? valueOrDefault<
                                                                  String>(
                                                                  answer2LobbyRecord.order.elementAtOrNull(7) ==
                                                                          1
                                                                      ? answer2LobbyRecord
                                                                          .answer1
                                                                          .elementAtOrNull(
                                                                              2)
                                                                      : (answer2LobbyRecord.order.elementAtOrNull(7) ==
                                                                              2
                                                                          ? answer2LobbyRecord.answer2.elementAtOrNull(
                                                                              2)
                                                                          : (answer2LobbyRecord.order.elementAtOrNull(7) == 3
                                                                              ? answer2LobbyRecord.answer3.elementAtOrNull(2)
                                                                              : (answer2LobbyRecord.order.elementAtOrNull(7) == 4 ? answer2LobbyRecord.amswer4.elementAtOrNull(2) : answer2LobbyRecord.amswer5.elementAtOrNull(2)))),
                                                                  '-',
                                                                )
                                                              : (answer2LobbyRecord
                                                                          .player4 !=
                                                                      null
                                                                  ? answer2LobbyRecord
                                                                      .amswer4
                                                                      .elementAtOrNull(
                                                                          2)
                                                                  : ((answer2LobbyRecord.player4 == null) &&
                                                                          (answer2LobbyRecord.player3 !=
                                                                              null)
                                                                      ? answer2LobbyRecord
                                                                          .answer1
                                                                          .elementAtOrNull(
                                                                              2)
                                                                      : (answer2LobbyRecord.player3 ==
                                                                              null
                                                                          ? answer2LobbyRecord
                                                                              .answer2
                                                                              .elementAtOrNull(2)
                                                                          : ''))),
                                                          '-',
                                                        ),
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .override(
                                                                  fontFamily:
                                                                      'archivo',
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .primaryText,
                                                                  fontSize:
                                                                      18.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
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
                                        alignment:
                                            AlignmentDirectional(1.0, 0.0),
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 10.0, 0.0, 0.0),
                                          child: Container(
                                            constraints: BoxConstraints(
                                              minWidth:
                                                  MediaQuery.sizeOf(context)
                                                          .width *
                                                      0.85,
                                              minHeight: 40.0,
                                              maxWidth:
                                                  MediaQuery.sizeOf(context)
                                                          .width *
                                                      0.85,
                                            ),
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .warning,
                                              borderRadius:
                                                  BorderRadius.circular(10.0),
                                              border: Border.all(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 3.0,
                                              ),
                                            ),
                                            child: Align(
                                              alignment: AlignmentDirectional(
                                                  1.0, -1.0),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        10.0, 0.0, 10.0, 0.0),
                                                child: Text(
                                                  answer2LobbyRecord.card4,
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily: 'Rubik',
                                                        color:
                                                            Color(0xFF030404),
                                                        fontSize: 18.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          Align(
                                            alignment:
                                                AlignmentDirectional(1.0, 0.0),
                                            child: Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 5.0, 0.0, 0.0),
                                              child: InkWell(
                                                splashColor: Colors.transparent,
                                                focusColor: Colors.transparent,
                                                hoverColor: Colors.transparent,
                                                highlightColor:
                                                    Colors.transparent,
                                                onTap: () async {
                                                  if ((containerLobbyRecord
                                                              .order
                                                              .elementAtOrNull(
                                                                  8) ==
                                                          1) &&
                                                      (containerLobbyRecord
                                                              .player1 !=
                                                          currentUserReference)) {
                                                    await containerLobbyRecord
                                                        .reference
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'vote1': FieldValue
                                                              .increment(1),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    if ((containerLobbyRecord
                                                                .order
                                                                .elementAtOrNull(
                                                                    8) ==
                                                            2) &&
                                                        (containerLobbyRecord
                                                                .player2 !=
                                                            currentUserReference)) {
                                                      await containerLobbyRecord
                                                          .reference
                                                          .update({
                                                        ...mapToFirestore(
                                                          {
                                                            'vote2': FieldValue
                                                                .increment(1),
                                                          },
                                                        ),
                                                      });
                                                    } else {
                                                      if ((containerLobbyRecord
                                                                  .order
                                                                  .elementAtOrNull(
                                                                      8) ==
                                                              3) &&
                                                          (containerLobbyRecord
                                                                  .player3 !=
                                                              currentUserReference)) {
                                                        await containerLobbyRecord
                                                            .reference
                                                            .update({
                                                          ...mapToFirestore(
                                                            {
                                                              'vote3': FieldValue
                                                                  .increment(1),
                                                            },
                                                          ),
                                                        });
                                                      } else {
                                                        if ((containerLobbyRecord
                                                                    .order
                                                                    .elementAtOrNull(
                                                                        8) ==
                                                                4) &&
                                                            (containerLobbyRecord
                                                                    .player4 !=
                                                                currentUserReference)) {
                                                          await containerLobbyRecord
                                                              .reference
                                                              .update({
                                                            ...mapToFirestore(
                                                              {
                                                                'vote4': FieldValue
                                                                    .increment(
                                                                        1),
                                                              },
                                                            ),
                                                          });
                                                        } else {
                                                          if (containerLobbyRecord
                                                                  .player5 !=
                                                              currentUserReference) {
                                                            await containerLobbyRecord
                                                                .reference
                                                                .update({
                                                              ...mapToFirestore(
                                                                {
                                                                  'vote5': FieldValue
                                                                      .increment(
                                                                          1),
                                                                },
                                                              ),
                                                            });
                                                          }
                                                        }
                                                      }
                                                    }
                                                  }

                                                  context.pushNamed(
                                                    Answer3Widget.routeName,
                                                    queryParameters: {
                                                      'lob': serializeParam(
                                                        containerLobbyRecord
                                                            .reference,
                                                        ParamType
                                                            .DocumentReference,
                                                      ),
                                                      'lobby': serializeParam(
                                                        containerLobbyRecord,
                                                        ParamType.Document,
                                                      ),
                                                    }.withoutNulls,
                                                    extra: <String, dynamic>{
                                                      'lobby':
                                                          containerLobbyRecord,
                                                    },
                                                  );
                                                },
                                                child: Container(
                                                  constraints: BoxConstraints(
                                                    minWidth: MediaQuery.sizeOf(
                                                                context)
                                                            .width *
                                                        0.85,
                                                    minHeight: 40.0,
                                                    maxWidth: MediaQuery.sizeOf(
                                                                context)
                                                            .width *
                                                        0.85,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color: Color(0xFF020202),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            14.0),
                                                    border: Border.all(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primaryText,
                                                      width: 3.0,
                                                    ),
                                                  ),
                                                  child: Align(
                                                    alignment:
                                                        AlignmentDirectional(
                                                            1.0, 0.0),
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  0.0,
                                                                  25.0,
                                                                  0.0),
                                                      child: Text(
                                                        valueOrDefault<String>(
                                                          answer2LobbyRecord
                                                                      .gameplayers
                                                                      .length ==
                                                                  4
                                                              ? valueOrDefault<
                                                                  String>(
                                                                  answer2LobbyRecord.order.elementAtOrNull(8) ==
                                                                          1
                                                                      ? answer2LobbyRecord
                                                                          .answer1
                                                                          .elementAtOrNull(
                                                                              3)
                                                                      : (answer2LobbyRecord.order.elementAtOrNull(8) ==
                                                                              2
                                                                          ? answer2LobbyRecord.answer2.elementAtOrNull(
                                                                              3)
                                                                          : (answer2LobbyRecord.order.elementAtOrNull(8) == 3
                                                                              ? answer2LobbyRecord.answer3.elementAtOrNull(3)
                                                                              : (answer2LobbyRecord.order.elementAtOrNull(8) == 4 ? answer2LobbyRecord.amswer4.elementAtOrNull(3) : answer2LobbyRecord.amswer5.elementAtOrNull(3)))),
                                                                  '-',
                                                                )
                                                              : valueOrDefault<
                                                                  String>(
                                                                  answer2LobbyRecord
                                                                              .player5 !=
                                                                          null
                                                                      ? answer2LobbyRecord
                                                                          .amswer5
                                                                          .elementAtOrNull(
                                                                              3)
                                                                      : (answer2LobbyRecord.player3 ==
                                                                              null
                                                                          ? answer2LobbyRecord.answer1.elementAtOrNull(
                                                                              3)
                                                                          : ((answer2LobbyRecord.player4 == null) && (answer2LobbyRecord.player3 != null)
                                                                              ? answer2LobbyRecord.answer1.elementAtOrNull(3)
                                                                              : '')),
                                                                  '-',
                                                                ),
                                                          '-',
                                                        ),
                                                        textAlign:
                                                            TextAlign.end,
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .override(
                                                                  fontFamily:
                                                                      'archivo',
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .primaryText,
                                                                  fontSize:
                                                                      18.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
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
                                        alignment:
                                            AlignmentDirectional(-1.0, 0.0),
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 10.0, 0.0, 0.0),
                                          child: Container(
                                            constraints: BoxConstraints(
                                              minWidth:
                                                  MediaQuery.sizeOf(context)
                                                          .width *
                                                      0.85,
                                              minHeight: 40.0,
                                              maxWidth:
                                                  MediaQuery.sizeOf(context)
                                                          .width *
                                                      0.85,
                                            ),
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .warning,
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                              border: Border.all(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 3.0,
                                              ),
                                            ),
                                            child: Align(
                                              alignment: AlignmentDirectional(
                                                  -1.0, -1.0),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        10.0, 0.0, 10.0, 0.0),
                                                child: Text(
                                                  answer2LobbyRecord.card5,
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily: 'Rubik',
                                                        color:
                                                            Color(0xFF020202),
                                                        fontSize: 18.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Align(
                                            alignment:
                                                AlignmentDirectional(-1.0, 0.0),
                                            child: Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 5.0, 0.0, 0.0),
                                              child: InkWell(
                                                splashColor: Colors.transparent,
                                                focusColor: Colors.transparent,
                                                hoverColor: Colors.transparent,
                                                highlightColor:
                                                    Colors.transparent,
                                                onTap: () async {
                                                  if ((containerLobbyRecord
                                                              .order
                                                              .elementAtOrNull(
                                                                  9) ==
                                                          1) &&
                                                      (containerLobbyRecord
                                                              .player1 !=
                                                          currentUserReference)) {
                                                    await containerLobbyRecord
                                                        .reference
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'vote1': FieldValue
                                                              .increment(1),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    if ((containerLobbyRecord
                                                                .order
                                                                .elementAtOrNull(
                                                                    9) ==
                                                            2) &&
                                                        (containerLobbyRecord
                                                                .player2 !=
                                                            currentUserReference)) {
                                                      await containerLobbyRecord
                                                          .reference
                                                          .update({
                                                        ...mapToFirestore(
                                                          {
                                                            'vote2': FieldValue
                                                                .increment(1),
                                                          },
                                                        ),
                                                      });
                                                    } else {
                                                      if ((containerLobbyRecord
                                                                  .order
                                                                  .elementAtOrNull(
                                                                      9) ==
                                                              3) &&
                                                          (containerLobbyRecord
                                                                  .player3 !=
                                                              currentUserReference)) {
                                                        await containerLobbyRecord
                                                            .reference
                                                            .update({
                                                          ...mapToFirestore(
                                                            {
                                                              'vote3': FieldValue
                                                                  .increment(1),
                                                            },
                                                          ),
                                                        });
                                                      } else {
                                                        if ((containerLobbyRecord
                                                                    .order
                                                                    .elementAtOrNull(
                                                                        9) ==
                                                                4) &&
                                                            (containerLobbyRecord
                                                                    .player4 !=
                                                                currentUserReference)) {
                                                          await containerLobbyRecord
                                                              .reference
                                                              .update({
                                                            ...mapToFirestore(
                                                              {
                                                                'vote4': FieldValue
                                                                    .increment(
                                                                        1),
                                                              },
                                                            ),
                                                          });
                                                        } else {
                                                          if (containerLobbyRecord
                                                                  .player5 !=
                                                              currentUserReference) {
                                                            await containerLobbyRecord
                                                                .reference
                                                                .update({
                                                              ...mapToFirestore(
                                                                {
                                                                  'vote5': FieldValue
                                                                      .increment(
                                                                          1),
                                                                },
                                                              ),
                                                            });
                                                          }
                                                        }
                                                      }
                                                    }
                                                  }

                                                  context.pushNamed(
                                                    Answer3Widget.routeName,
                                                    queryParameters: {
                                                      'lob': serializeParam(
                                                        containerLobbyRecord
                                                            .reference,
                                                        ParamType
                                                            .DocumentReference,
                                                      ),
                                                      'lobby': serializeParam(
                                                        containerLobbyRecord,
                                                        ParamType.Document,
                                                      ),
                                                    }.withoutNulls,
                                                    extra: <String, dynamic>{
                                                      'lobby':
                                                          containerLobbyRecord,
                                                    },
                                                  );
                                                },
                                                child: Container(
                                                  constraints: BoxConstraints(
                                                    minWidth: MediaQuery.sizeOf(
                                                                context)
                                                            .width *
                                                        0.85,
                                                    minHeight: 40.0,
                                                    maxWidth: MediaQuery.sizeOf(
                                                                context)
                                                            .width *
                                                        0.85,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primaryBackground,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            14.0),
                                                    border: Border.all(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primaryText,
                                                      width: 3.0,
                                                    ),
                                                  ),
                                                  child: Align(
                                                    alignment:
                                                        AlignmentDirectional(
                                                            -1.0, 0.0),
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  25.0,
                                                                  0.0,
                                                                  0.0,
                                                                  0.0),
                                                      child: Text(
                                                        valueOrDefault<String>(
                                                          answer2LobbyRecord
                                                                      .gameplayers
                                                                      .length ==
                                                                  4
                                                              ? valueOrDefault<
                                                                  String>(
                                                                  answer2LobbyRecord
                                                                              .order
                                                                              .elementAtOrNull(
                                                                                  9) ==
                                                                          1
                                                                      ? answer2LobbyRecord
                                                                          .answer1
                                                                          .lastOrNull
                                                                      : (answer2LobbyRecord.order.elementAtOrNull(9) ==
                                                                              2
                                                                          ? answer2LobbyRecord
                                                                              .answer2
                                                                              .lastOrNull
                                                                          : (answer2LobbyRecord.order.elementAtOrNull(9) == 3
                                                                              ? answer2LobbyRecord.answer3.lastOrNull
                                                                              : (answer2LobbyRecord.order.elementAtOrNull(9) == 4 ? answer2LobbyRecord.amswer4.lastOrNull : answer2LobbyRecord.amswer5.lastOrNull))),
                                                                  '-',
                                                                )
                                                              : (answer2LobbyRecord.player3 ==
                                                                      null
                                                                  ? answer2LobbyRecord
                                                                      .answer2
                                                                      .lastOrNull
                                                                  : (answer2LobbyRecord
                                                                              .player5 !=
                                                                          null
                                                                      ? answer2LobbyRecord
                                                                          .answer1
                                                                          .lastOrNull
                                                                      : ((answer2LobbyRecord.player3 != null) &&
                                                                              (answer2LobbyRecord.player4 ==
                                                                                  null)
                                                                          ? answer2LobbyRecord
                                                                              .answer3
                                                                              .lastOrNull
                                                                          : ''))),
                                                          '-',
                                                        ),
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .override(
                                                                  fontFamily:
                                                                      'archivo',
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .primaryText,
                                                                  fontSize:
                                                                      18.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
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
                                        alignment:
                                            AlignmentDirectional(0.0, 0.0),
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 25.0, 0.0, 0.0),
                                          child: FFButtonWidget(
                                            onPressed: () async {
                                              if (answer2LobbyRecord.player3 ==
                                                  null) {
                                                _model.show = true;
                                                safeSetState(() {});
                                              } else {
                                                context.pushNamed(
                                                  Answer3Widget.routeName,
                                                  queryParameters: {
                                                    'lob': serializeParam(
                                                      answer2LobbyRecord
                                                          .reference,
                                                      ParamType
                                                          .DocumentReference,
                                                    ),
                                                    'lobby': serializeParam(
                                                      answer2LobbyRecord,
                                                      ParamType.Document,
                                                    ),
                                                  }.withoutNulls,
                                                  extra: <String, dynamic>{
                                                    'lobby': answer2LobbyRecord,
                                                  },
                                                );
                                              }
                                            },
                                            text: 'Next Page',
                                            options: FFButtonOptions(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  0.45,
                                              height: 48.9,
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      16.0, 0.0, 16.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .alternate,
                                              textStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleMedium
                                                      .override(
                                                fontFamily: 'designer',
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .chatBubbleBlue,
                                                fontSize: 22.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.bold,
                                                shadows: [
                                                  Shadow(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primary,
                                                    offset: Offset(2.0, 2.0),
                                                    blurRadius: 2.0,
                                                  ),
                                                  Shadow(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .secondaryText,
                                                    offset: Offset(2.0, 2.0),
                                                    blurRadius: 2.0,
                                                  )
                                                ],
                                              ),
                                              elevation: 0.0,
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .accent1,
                                                width: 3.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(12.0),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ).animateOnPageLoad(
                        animationsMap['containerOnPageLoadAnimation']!);
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
