import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/push_notifications/push_notifications_util.dart';
import '/components/side_nav04_widget.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_swipeable_stack.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/flutter_flow/random_data_util.dart' as random_data;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'datemain_model.dart';
export 'datemain_model.dart';

class DatemainWidget extends StatefulWidget {
  const DatemainWidget({super.key});

  static String routeName = 'datemain';
  static String routePath = '/datemain';

  @override
  State<DatemainWidget> createState() => _DatemainWidgetState();
}

class _DatemainWidgetState extends State<DatemainWidget>
    with TickerProviderStateMixin {
  late DatemainModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DatemainModel());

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
        backgroundColor: FlutterFlowTheme.of(context).info,
        drawer: Drawer(
          elevation: 16.0,
          child: wrapWithModel(
            model: _model.sideNav04Model,
            updateCallback: () => safeSetState(() {}),
            child: SideNav04Widget(),
          ),
        ),
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(80.0),
          child: AppBar(
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            automaticallyImplyLeading: false,
            actions: [],
            flexibleSpace: FlexibleSpaceBar(
              title: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 8.0),
                child: Row(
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
                        style: FlutterFlowTheme.of(context)
                            .headlineMedium
                            .override(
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
                Stack(
                  children: [
                    Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Container(
                          height: MediaQuery.sizeOf(context).height * 0.9,
                          decoration: BoxDecoration(),
                          child: AuthUserStreamWidget(
                            builder: (context) =>
                                StreamBuilder<List<UserRecord>>(
                              stream: queryUserRecord(
                                queryBuilder: (userRecord) => userRecord
                                    .where(
                                      'gender',
                                      isEqualTo: currentUserDocument
                                          ?.desiredgender
                                          ?.serialize(),
                                    )
                                    .whereNotIn(
                                        'uid',
                                        functions.combineLists(
                                            (currentUserDocument?.matches
                                                        .toList() ??
                                                    [])
                                                .toList(),
                                            (currentUserDocument?.reject
                                                        .toList() ??
                                                    [])
                                                .toList()))
                                    .where(
                                      'isdate',
                                      isEqualTo: true,
                                    ),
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
                                List<UserRecord> swipeableStackUserRecordList =
                                    snapshot.data!
                                        .where((u) => u.uid != currentUserUid)
                                        .toList();
                                // Return an empty Container when the item does not exist.
                                if (snapshot.data!.isEmpty) {
                                  return Container();
                                }
                                final swipeableStackUserRecord =
                                    swipeableStackUserRecordList.isNotEmpty
                                        ? swipeableStackUserRecordList.first
                                        : null;

                                return FlutterFlowSwipeableStack(
                                  onSwipeFn: (swipeableStackIndex) {},
                                  onLeftSwipe: (swipeableStackIndex) async {
                                    _model.swipeableStackController.swipeLeft();

                                    await currentUserReference!.update({
                                      ...mapToFirestore(
                                        {
                                          'reject': FieldValue.arrayUnion(
                                              [swipeableStackUserRecord?.uid]),
                                        },
                                      ),
                                    });
                                  },
                                  onRightSwipe: (swipeableStackIndex) async {
                                    _model.swipeableStackController
                                        .swipeRight();

                                    await currentUserReference!.update({
                                      ...mapToFirestore(
                                        {
                                          'matches': FieldValue.arrayUnion(
                                              [swipeableStackUserRecord?.uid]),
                                        },
                                      ),
                                    });
                                    if (swipeableStackUserRecord?.matches
                                            .contains(
                                                currentUserReference?.id) ==
                                        true) {
                                      var chatsRecordReference =
                                          ChatsRecord.collection.doc();
                                      await chatsRecordReference.set({
                                        ...createChatsRecordData(
                                          userA: swipeableStackUserRecord
                                              ?.reference,
                                          userB: currentUserReference,
                                          lastMessage: '\"\"',
                                          lastMessageTime: getCurrentTimestamp,
                                          groupChatId:
                                              random_data.randomInteger(0, 8),
                                        ),
                                        ...mapToFirestore(
                                          {
                                            'users': functions.adduserstolist(
                                                swipeableStackUserRecord!
                                                    .reference,
                                                currentUserReference!),
                                          },
                                        ),
                                      });
                                      _model.newchatCopy =
                                          ChatsRecord.getDocumentFromData({
                                        ...createChatsRecordData(
                                          userA: swipeableStackUserRecord
                                              .reference,
                                          userB: currentUserReference,
                                          lastMessage: '\"\"',
                                          lastMessageTime: getCurrentTimestamp,
                                          groupChatId:
                                              random_data.randomInteger(0, 8),
                                        ),
                                        ...mapToFirestore(
                                          {
                                            'users': functions.adduserstolist(
                                                swipeableStackUserRecord
                                                    .reference,
                                                currentUserReference!),
                                          },
                                        ),
                                      }, chatsRecordReference);
                                      await Future.delayed(
                                        Duration(
                                          milliseconds: 3000,
                                        ),
                                      );

                                      context.pushNamed(
                                        MatchitemWidget.routeName,
                                        queryParameters: {
                                          'user': serializeParam(
                                            swipeableStackUserRecord.reference,
                                            ParamType.DocumentReference,
                                          ),
                                          'use': serializeParam(
                                            swipeableStackUserRecord,
                                            ParamType.Document,
                                          ),
                                          'chatref': serializeParam(
                                            _model.newchatCopy?.reference,
                                            ParamType.DocumentReference,
                                          ),
                                        }.withoutNulls,
                                        extra: <String, dynamic>{
                                          'use': swipeableStackUserRecord,
                                        },
                                      );
                                    } else {
                                      context.pushNamed(
                                        DatemainWidget.routeName,
                                        extra: <String, dynamic>{
                                          '__transition_info__': TransitionInfo(
                                            hasTransition: true,
                                            transitionType:
                                                PageTransitionType.fade,
                                            duration: Duration(milliseconds: 0),
                                          ),
                                        },
                                      );
                                    }

                                    safeSetState(() {});
                                  },
                                  onUpSwipe: (swipeableStackIndex) {},
                                  onDownSwipe: (swipeableStackIndex) {},
                                  itemBuilder: (context, index) {
                                    return [
                                      () => Stack(
                                            alignment:
                                                AlignmentDirectional(0.0, 1.1),
                                            children: [
                                              if ((swipeableStackUserRecord !=
                                                      null) ==
                                                  true)
                                                Container(
                                                  height:
                                                      MediaQuery.sizeOf(context)
                                                              .height *
                                                          0.9,
                                                  decoration: BoxDecoration(),
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Expanded(
                                                        child: ClipRRect(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      24.0),
                                                          child: Image.network(
                                                            getCORSProxyUrl(
                                                              swipeableStackUserRecord!
                                                                  .photoUrl,
                                                            ),
                                                            width: MediaQuery
                                                                        .sizeOf(
                                                                            context)
                                                                    .width *
                                                                1.0,
                                                            height: MediaQuery
                                                                        .sizeOf(
                                                                            context)
                                                                    .height *
                                                                1.0,
                                                            fit: BoxFit.cover,
                                                          ),
                                                        ),
                                                      ),
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .center,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .center,
                                                        children: [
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
                                                              _model
                                                                  .swipeableStackController
                                                                  .swipeLeft();

                                                              await currentUserReference!
                                                                  .update({
                                                                ...mapToFirestore(
                                                                  {
                                                                    'reject':
                                                                        FieldValue
                                                                            .arrayUnion([
                                                                      swipeableStackUserRecord
                                                                          .uid
                                                                    ]),
                                                                  },
                                                                ),
                                                              });
                                                            },
                                                            child: Container(
                                                              width: 45.0,
                                                              height: 45.0,
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryBackground,
                                                                boxShadow: [
                                                                  BoxShadow(
                                                                    blurRadius:
                                                                        4.0,
                                                                    color: Color(
                                                                        0x33000000),
                                                                    offset:
                                                                        Offset(
                                                                      0.0,
                                                                      2.0,
                                                                    ),
                                                                  )
                                                                ],
                                                                shape: BoxShape
                                                                    .circle,
                                                                border:
                                                                    Border.all(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .accent3,
                                                                  width: 3.0,
                                                                ),
                                                              ),
                                                              child: Icon(
                                                                Icons
                                                                    .clear_rounded,
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .error,
                                                                size: 24.0,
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
                                                              _model
                                                                  .swipeableStackController
                                                                  .swipeRight();

                                                              await currentUserReference!
                                                                  .update({
                                                                ...mapToFirestore(
                                                                  {
                                                                    'matches':
                                                                        FieldValue
                                                                            .arrayUnion([
                                                                      swipeableStackUserRecord
                                                                          .uid
                                                                    ]),
                                                                  },
                                                                ),
                                                              });
                                                              if (swipeableStackUserRecord
                                                                      .matches
                                                                      .contains(
                                                                          currentUserReference
                                                                              ?.id) ==
                                                                  true) {
                                                                var notificationRecordReference =
                                                                    NotificationRecord
                                                                        .collection
                                                                        .doc();
                                                                await notificationRecordReference
                                                                    .set(
                                                                        createNotificationRecordData(
                                                                  user: swipeableStackUserRecord
                                                                      .reference,
                                                                  creationdate:
                                                                      getCurrentTimestamp,
                                                                  usermadeit:
                                                                      currentUserReference,
                                                                  datematch:
                                                                      currentUserReference,
                                                                ));
                                                                _model.note = NotificationRecord
                                                                    .getDocumentFromData(
                                                                        createNotificationRecordData(
                                                                          user:
                                                                              swipeableStackUserRecord.reference,
                                                                          creationdate:
                                                                              getCurrentTimestamp,
                                                                          usermadeit:
                                                                              currentUserReference,
                                                                          datematch:
                                                                              currentUserReference,
                                                                        ),
                                                                        notificationRecordReference);

                                                                await currentUserReference!
                                                                    .update({
                                                                  ...mapToFirestore(
                                                                    {
                                                                      'linkedup':
                                                                          FieldValue
                                                                              .arrayUnion([
                                                                        swipeableStackUserRecord
                                                                            .reference
                                                                      ]),
                                                                      'notification':
                                                                          FieldValue
                                                                              .arrayUnion([
                                                                        _model
                                                                            .note
                                                                            ?.reference
                                                                      ]),
                                                                    },
                                                                  ),
                                                                });

                                                                await swipeableStackUserRecord
                                                                    .reference
                                                                    .update({
                                                                  ...mapToFirestore(
                                                                    {
                                                                      'linkedup':
                                                                          FieldValue
                                                                              .arrayUnion([
                                                                        currentUserReference
                                                                      ]),
                                                                      'notification':
                                                                          FieldValue
                                                                              .arrayUnion([
                                                                        _model
                                                                            .note
                                                                            ?.reference
                                                                      ]),
                                                                    },
                                                                  ),
                                                                });
                                                                triggerPushNotification(
                                                                  notificationTitle:
                                                                      'You have a match',
                                                                  notificationText:
                                                                      'Congratulations',
                                                                  userRefs: [
                                                                    swipeableStackUserRecord
                                                                        .reference
                                                                  ],
                                                                  initialPageName:
                                                                      'chat_2_Details',
                                                                  parameterData: {
                                                                    'chatRef':
                                                                        _model
                                                                            .newchatCopy,
                                                                  },
                                                                );

                                                                context
                                                                    .pushNamed(
                                                                  MatchitemWidget
                                                                      .routeName,
                                                                  queryParameters:
                                                                      {
                                                                    'user':
                                                                        serializeParam(
                                                                      swipeableStackUserRecord
                                                                          .reference,
                                                                      ParamType
                                                                          .DocumentReference,
                                                                    ),
                                                                    'use':
                                                                        serializeParam(
                                                                      swipeableStackUserRecord,
                                                                      ParamType
                                                                          .Document,
                                                                    ),
                                                                  }.withoutNulls,
                                                                  extra: <String,
                                                                      dynamic>{
                                                                    'use':
                                                                        swipeableStackUserRecord,
                                                                  },
                                                                );
                                                              } else {
                                                                context
                                                                    .pushNamed(
                                                                  DatemainWidget
                                                                      .routeName,
                                                                  extra: <String,
                                                                      dynamic>{
                                                                    '__transition_info__':
                                                                        TransitionInfo(
                                                                      hasTransition:
                                                                          true,
                                                                      transitionType:
                                                                          PageTransitionType
                                                                              .fade,
                                                                      duration: Duration(
                                                                          milliseconds:
                                                                              0),
                                                                    ),
                                                                  },
                                                                );
                                                              }

                                                              safeSetState(
                                                                  () {});
                                                            },
                                                            child: Container(
                                                              width: 55.0,
                                                              height: 55.0,
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryBackground,
                                                                boxShadow: [
                                                                  BoxShadow(
                                                                    blurRadius:
                                                                        4.0,
                                                                    color: Color(
                                                                        0x33000000),
                                                                    offset:
                                                                        Offset(
                                                                      0.0,
                                                                      2.0,
                                                                    ),
                                                                  )
                                                                ],
                                                                shape: BoxShape
                                                                    .circle,
                                                                border:
                                                                    Border.all(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .accent3,
                                                                  width: 3.0,
                                                                ),
                                                              ),
                                                              child: Icon(
                                                                Icons
                                                                    .favorite_sharp,
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondary,
                                                                size: 24.0,
                                                              ),
                                                            ),
                                                          ),
                                                        ].divide(SizedBox(
                                                            width: 20.0)),
                                                      ),
                                                      Container(
                                                        height: 80.0,
                                                        decoration:
                                                            BoxDecoration(),
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      15.0,
                                                                      12.0,
                                                                      15.0,
                                                                      50.0),
                                                          child: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Text(
                                                                valueOrDefault<
                                                                    String>(
                                                                  swipeableStackUserRecord
                                                                      .displayName,
                                                                  '-',
                                                                ),
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .override(
                                                                  fontFamily:
                                                                      'goldman',
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .primary,
                                                                  fontSize:
                                                                      26.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  shadows: [
                                                                    Shadow(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .primaryText,
                                                                      offset: Offset(
                                                                          2.0,
                                                                          2.0),
                                                                      blurRadius:
                                                                          2.0,
                                                                    )
                                                                  ],
                                                                ),
                                                              ),
                                                              Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceEvenly,
                                                                children: [
                                                                  Text(
                                                                    valueOrDefault<
                                                                        String>(
                                                                      swipeableStackUserRecord
                                                                          .city,
                                                                      '-',
                                                                    ),
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                      fontFamily:
                                                                          'goldman',
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .primary,
                                                                      fontSize:
                                                                          23.0,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                      shadows: [
                                                                        Shadow(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primaryText,
                                                                          offset: Offset(
                                                                              2.0,
                                                                              2.0),
                                                                          blurRadius:
                                                                              2.0,
                                                                        )
                                                                      ],
                                                                    ),
                                                                  ),
                                                                  Text(
                                                                    valueOrDefault<
                                                                        String>(
                                                                      swipeableStackUserRecord
                                                                          .age
                                                                          .toString(),
                                                                      '-',
                                                                    ),
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                      fontFamily:
                                                                          'goldman',
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .primary,
                                                                      fontSize:
                                                                          23.0,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                      shadows: [
                                                                        Shadow(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primaryText,
                                                                          offset: Offset(
                                                                              2.0,
                                                                              2.0),
                                                                          blurRadius:
                                                                              2.0,
                                                                        )
                                                                      ],
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                              Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  Padding(
                                                                    padding: EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            20.0,
                                                                            0.0,
                                                                            0.0,
                                                                            0.0),
                                                                    child: Text(
                                                                      valueOrDefault<
                                                                          String>(
                                                                        swipeableStackUserRecord
                                                                            .bio,
                                                                        '-',
                                                                      ),
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                        fontFamily:
                                                                            'goldman',
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .primary,
                                                                        fontSize:
                                                                            23.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                        shadows: [
                                                                          Shadow(
                                                                            color:
                                                                                FlutterFlowTheme.of(context).primaryText,
                                                                            offset:
                                                                                Offset(2.0, 2.0),
                                                                            blurRadius:
                                                                                2.0,
                                                                          )
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ]
                                                                .divide(SizedBox(
                                                                    height:
                                                                        5.0))
                                                                .addToEnd(SizedBox(
                                                                    height:
                                                                        15.0)),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              if ((swipeableStackUserRecord !=
                                                      null) ==
                                                  false)
                                                Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Container(
                                                      width: 397.5,
                                                      height: 289.8,
                                                      decoration:
                                                          BoxDecoration(),
                                                      child: Align(
                                                        alignment:
                                                            AlignmentDirectional(
                                                                0.0, 0.0),
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      0.0,
                                                                      100.0,
                                                                      0.0,
                                                                      0.0),
                                                          child: Text(
                                                            'You have no matches',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMedium
                                                                .override(
                                                                  fontFamily:
                                                                      'goldman',
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .primary,
                                                                  fontSize:
                                                                      30.0,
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
                                                  ],
                                                ),
                                            ],
                                          ),
                                    ][index]();
                                  },
                                  itemCount: 1,
                                  controller: _model.swipeableStackController,
                                  loop: true,
                                  cardDisplayCount: 3,
                                  scale: 0.8,
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
