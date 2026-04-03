import 'dart:async';

import 'serialization_util.dart';
import '/backend/backend.dart';
import '../../flutter_flow/flutter_flow_util.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';


final _handledMessageIds = <String?>{};

class PushNotificationsHandler extends StatefulWidget {
  const PushNotificationsHandler({Key? key, required this.child})
      : super(key: key);

  final Widget child;

  @override
  _PushNotificationsHandlerState createState() =>
      _PushNotificationsHandlerState();
}

class _PushNotificationsHandlerState extends State<PushNotificationsHandler> {
  bool _loading = false;

  Future handleOpenedPushNotification() async {
    if (isWeb) {
      return;
    }

    final notification = await FirebaseMessaging.instance.getInitialMessage();
    if (notification != null) {
      await _handlePushNotification(notification);
    }
    FirebaseMessaging.onMessageOpenedApp.listen(_handlePushNotification);
  }

  Future _handlePushNotification(RemoteMessage message) async {
    if (_handledMessageIds.contains(message.messageId)) {
      return;
    }
    _handledMessageIds.add(message.messageId);

    safeSetState(() => _loading = true);
    try {
      final initialPageName = message.data['initialPageName'] as String;
      final initialParameterData = getInitialParameterData(message.data);
      final parametersBuilder = parametersBuilderMap[initialPageName];
      if (parametersBuilder != null) {
        final parameterData = await parametersBuilder(initialParameterData);
        if (mounted) {
          context.pushNamed(
            initialPageName,
            pathParameters: parameterData.pathParameters,
            extra: parameterData.extra,
          );
        } else {
          appNavigatorKey.currentContext?.pushNamed(
            initialPageName,
            pathParameters: parameterData.pathParameters,
            extra: parameterData.extra,
          );
        }
      }
    } catch (e) {
      print('Error: $e');
    } finally {
      safeSetState(() => _loading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      handleOpenedPushNotification();
    });
  }

  @override
  Widget build(BuildContext context) => _loading
      ? Container(
          color: Colors.transparent,
          child: Image.asset(
            'assets/images/landingp[age.png',
            fit: BoxFit.cover,
          ),
        )
      : widget.child;
}

class ParameterData {
  const ParameterData(
      {this.requiredParams = const {}, this.allParams = const {}});
  final Map<String, String?> requiredParams;
  final Map<String, dynamic> allParams;

  Map<String, String> get pathParameters => Map.fromEntries(
        requiredParams.entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
  Map<String, dynamic> get extra => Map.fromEntries(
        allParams.entries.where((e) => e.value != null),
      );

  static Future<ParameterData> Function(Map<String, dynamic>) none() =>
      (data) async => ParameterData();
}

final parametersBuilderMap =
    <String, Future<ParameterData> Function(Map<String, dynamic>)>{
  'login': ParameterData.none(),
  'f_signup_profile_picture': ParameterData.none(),
  'InterestSelect': (data) async => ParameterData(
        allParams: {
          'post': getParameter<DocumentReference>(data, 'post'),
          'posts': await getDocumentParameter<PostsRecord>(
              data, 'posts', PostsRecord.fromSnapshot),
          'group': getParameter<DocumentReference>(data, 'group'),
        },
      ),
  'Questions': ParameterData.none(),
  'profileotheruser': (data) async => ParameterData(
        allParams: {
          'userref2': await getDocumentParameter<UserRecord>(
              data, 'userref2', UserRecord.fromSnapshot),
          'userref': getParameter<DocumentReference>(data, 'userref'),
        },
      ),
  'events': ParameterData.none(),
  'Details04Event': (data) async => ParameterData(
        allParams: {
          'event': getParameter<DocumentReference>(data, 'event'),
          'events': await getDocumentParameter<EventsRecord>(
              data, 'events', EventsRecord.fromSnapshot),
        },
      ),
  'chat_2_Details': (data) async => ParameterData(
        allParams: {
          'chatRef': await getDocumentParameter<ChatsRecord>(
              data, 'chatRef', ChatsRecord.fromSnapshot),
        },
      ),
  'chat_2_main': ParameterData.none(),
  'chat_2_InviteUsers': (data) async => ParameterData(
        allParams: {
          'chatRef': await getDocumentParameter<ChatsRecord>(
              data, 'chatRef', ChatsRecord.fromSnapshot),
        },
      ),
  'image_Details_1': (data) async => ParameterData(
        allParams: {
          'chatMessage': await getDocumentParameter<ChatMessagesRecord>(
              data, 'chatMessage', ChatMessagesRecord.fromSnapshot),
        },
      ),
  'Home': ParameterData.none(),
  'Groupsingle': (data) async => ParameterData(
        allParams: {
          'groupred': getParameter<DocumentReference>(data, 'groupred'),
          'group': await getDocumentParameter<GroupRecord>(
              data, 'group', GroupRecord.fromSnapshot),
        },
      ),
  'ForgotPassword01': ParameterData.none(),
  'Create2SocialPost': (data) async => ParameterData(
        allParams: {
          'group': getParameter<DocumentReference>(data, 'group'),
        },
      ),
  'postmessage': (data) async => ParameterData(
        allParams: {
          'postid': getParameter<DocumentReference>(data, 'postid'),
          'post': await getDocumentParameter<PostsRecord>(
              data, 'post', PostsRecord.fromSnapshot),
        },
      ),
  'ProfileEdit': ParameterData.none(),
  'inntestesexpanded': (data) async => ParameterData(
        allParams: {
          'inter': getParameter<DocumentReference>(data, 'inter'),
          'interes': await getDocumentParameter<InterestskilllevelRecord>(
              data, 'interes', InterestskilllevelRecord.fromSnapshot),
        },
      ),
  'trades': ParameterData.none(),
  'groupdashboard': (data) async => ParameterData(
        allParams: {
          'groupref': getParameter<DocumentReference>(data, 'groupref'),
          'group': await getDocumentParameter<GroupRecord>(
              data, 'group', GroupRecord.fromSnapshot),
        },
      ),
  'Sport': (data) async => ParameterData(
        allParams: {
          'siugnup': getParameter<bool>(data, 'siugnup'),
          'help': getParameter<DocumentReference>(data, 'help'),
        },
      ),
  'art': (data) async => ParameterData(
        allParams: {
          'signup': getParameter<bool>(data, 'signup'),
          'help': getParameter<DocumentReference>(data, 'help'),
        },
      ),
  'hobbylist': (data) async => ParameterData(
        allParams: {
          'signup': getParameter<bool>(data, 'signup'),
          'help': getParameter<DocumentReference>(data, 'help'),
        },
      ),
  'groupspage': ParameterData.none(),
  'Detailspost': (data) async => ParameterData(
        allParams: {
          'post': getParameter<DocumentReference>(data, 'post'),
          'posts': await getDocumentParameter<PostsRecord>(
              data, 'posts', PostsRecord.fromSnapshot),
        },
      ),
  'Create04Task': ParameterData.none(),
  'wellness': (data) async => ParameterData(
        allParams: {
          'signup': getParameter<bool>(data, 'signup'),
          'help': getParameter<DocumentReference>(data, 'help'),
        },
      ),
  'tech': (data) async => ParameterData(
        allParams: {
          'signup': getParameter<bool>(data, 'signup'),
          'help': getParameter<DocumentReference>(data, 'help'),
        },
      ),
  'Friendsrequests': ParameterData.none(),
  'CreateAccount2': ParameterData.none(),
  'personReviews': (data) async => ParameterData(
        allParams: {
          'user': getParameter<DocumentReference>(data, 'user'),
        },
      ),
  'swappage': (data) async => ParameterData(
        allParams: {
          'help': getParameter<DocumentReference>(data, 'help'),
          'help2': await getDocumentParameter<HelpRecord>(
              data, 'help2', HelpRecord.fromSnapshot),
        },
      ),
  'music': (data) async => ParameterData(
        allParams: {
          'signup': getParameter<bool>(data, 'signup'),
        },
      ),
  'interestpost': (data) async => ParameterData(
        allParams: {
          'post': getParameter<DocumentReference>(data, 'post'),
          'posts': await getDocumentParameter<PostsRecord>(
              data, 'posts', PostsRecord.fromSnapshot),
          'group': getParameter<DocumentReference>(data, 'group'),
        },
      ),
  'groupsmember': (data) async => ParameterData(
        allParams: {
          'group': getParameter<DocumentReference>(data, 'group'),
          'grou': await getDocumentParameter<GroupRecord>(
              data, 'grou', GroupRecord.fromSnapshot),
        },
      ),
  'aichat': ParameterData.none(),
  'Report': ParameterData.none(),
  'Settings02': ParameterData.none(),
  'image_Details_1Copy': (data) async => ParameterData(
        allParams: {
          'image': getParameter<String>(data, 'image'),
        },
      ),
  'photos': (data) async => ParameterData(
        allParams: {
          'user': getParameter<DocumentReference>(data, 'user'),
        },
      ),
  'Profileuser': ParameterData.none(),
  'eventcreate': (data) async => ParameterData(
        allParams: {
          'group': getParameter<DocumentReference>(data, 'group'),
        },
      ),
  'creategroups': ParameterData.none(),
  'homepage': ParameterData.none(),
  'waiting': (data) async => ParameterData(
        allParams: {
          'lob': getParameter<DocumentReference>(data, 'lob'),
          'lobby': await getDocumentParameter<LobbyRecord>(
              data, 'lobby', LobbyRecord.fromSnapshot),
        },
      ),
  'cardgame': (data) async => ParameterData(
        allParams: {
          'lob': getParameter<DocumentReference>(data, 'lob'),
        },
      ),
  'answer1': (data) async => ParameterData(
        allParams: {
          'lob': getParameter<DocumentReference>(data, 'lob'),
          'lobby': await getDocumentParameter<LobbyRecord>(
              data, 'lobby', LobbyRecord.fromSnapshot),
        },
      ),
  'answer2': (data) async => ParameterData(
        allParams: {
          'lob': getParameter<DocumentReference>(data, 'lob'),
          'lobby': await getDocumentParameter<LobbyRecord>(
              data, 'lobby', LobbyRecord.fromSnapshot),
        },
      ),
  'answer3': (data) async => ParameterData(
        allParams: {
          'lob': getParameter<DocumentReference>(data, 'lob'),
          'lobby': await getDocumentParameter<LobbyRecord>(
              data, 'lobby', LobbyRecord.fromSnapshot),
        },
      ),
  'answer4': (data) async => ParameterData(
        allParams: {
          'lob': getParameter<DocumentReference>(data, 'lob'),
          'lobby': await getDocumentParameter<LobbyRecord>(
              data, 'lobby', LobbyRecord.fromSnapshot),
        },
      ),
  'answer5': (data) async => ParameterData(
        allParams: {
          'lob': getParameter<DocumentReference>(data, 'lob'),
          'lobby': await getDocumentParameter<LobbyRecord>(
              data, 'lobby', LobbyRecord.fromSnapshot),
        },
      ),
  'openlobby': ParameterData.none(),
  'xxxsub': ParameterData.none(),
  'xxxcard': (data) async => ParameterData(
        allParams: {
          'game': getParameter<DocumentReference>(data, 'game'),
          'gamer': await getDocumentParameter<CardgameRecord>(
              data, 'gamer', CardgameRecord.fromSnapshot),
        },
      ),
  'xxxlobby': ParameterData.none(),
  'waitingxxx': (data) async => ParameterData(
        allParams: {
          'lob': getParameter<DocumentReference>(data, 'lob'),
          'lobby': await getDocumentParameter<LobbyRecord>(
              data, 'lobby', LobbyRecord.fromSnapshot),
        },
      ),
  'openlobbyxxx': ParameterData.none(),
  'friendships': (data) async => ParameterData(
        allParams: {
          'user': getParameter<DocumentReference>(data, 'user'),
          'users': await getDocumentParameter<UserRecord>(
              data, 'users', UserRecord.fromSnapshot),
        },
      ),
  'friendsearch': (data) async => ParameterData(
        allParams: {
          'aisearch': getParameter<bool>(data, 'aisearch'),
        },
      ),
  'datemain': ParameterData.none(),
  'filter': ParameterData.none(),
  'fav': ParameterData.none(),
  'details': (data) async => ParameterData(
        allParams: {
          'user': getParameter<DocumentReference>(data, 'user'),
          'use': await getDocumentParameter<UserRecord>(
              data, 'use', UserRecord.fromSnapshot),
        },
      ),
  'matchitem': (data) async => ParameterData(
        allParams: {
          'user': getParameter<DocumentReference>(data, 'user'),
          'use': await getDocumentParameter<UserRecord>(
              data, 'use', UserRecord.fromSnapshot),
          'chatref': getParameter<DocumentReference>(data, 'chatref'),
        },
      ),
  'profile': ParameterData.none(),
  'Support': ParameterData.none(),
  'swapcategory': (data) async => ParameterData(
        allParams: {
          'help': getParameter<DocumentReference>(data, 'help'),
        },
      ),
  'List17Notifications': ParameterData.none(),
};

Map<String, dynamic> getInitialParameterData(Map<String, dynamic> data) {
  try {
    final parameterDataStr = data['parameterData'];
    if (parameterDataStr == null ||
        parameterDataStr is! String ||
        parameterDataStr.isEmpty) {
      return {};
    }
    return jsonDecode(parameterDataStr) as Map<String, dynamic>;
  } catch (e) {
    print('Error parsing parameter data: $e');
    return {};
  }
}
