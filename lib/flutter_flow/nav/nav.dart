import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/backend/backend.dart';
import '/backend/schema/enums/enums.dart';

import '/auth/base_auth_user_provider.dart';

import '/backend/push_notifications/push_notifications_handler.dart'
    show PushNotificationsHandler;
import '/main.dart';
import '/flutter_flow/flutter_flow_util.dart';

import '/index.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  BaseAuthUser? initialUser;
  BaseAuthUser? user;
  bool showSplashImage = true;
  String? _redirectLocation;

  /// Determines whether the app will refresh and build again when a sign
  /// in or sign out happens. This is useful when the app is launched or
  /// on an unexpected logout. However, this must be turned off when we
  /// intend to sign in/out and then navigate or perform any actions after.
  /// Otherwise, this will trigger a refresh and interrupt the action(s).
  bool notifyOnAuthChange = true;

  bool get loading => user == null || showSplashImage;
  bool get loggedIn => user?.loggedIn ?? false;
  bool get initiallyLoggedIn => initialUser?.loggedIn ?? false;
  bool get shouldRedirect => loggedIn && _redirectLocation != null;

  String getRedirectLocation() => _redirectLocation!;
  bool hasRedirect() => _redirectLocation != null;
  void setRedirectLocationIfUnset(String loc) => _redirectLocation ??= loc;
  void clearRedirectLocation() => _redirectLocation = null;

  /// Mark as not needing to notify on a sign in / out when we intend
  /// to perform subsequent actions (such as navigation) afterwards.
  void updateNotifyOnAuthChange(bool notify) => notifyOnAuthChange = notify;

  void update(BaseAuthUser newUser) {
    final shouldUpdate =
        user?.uid == null || newUser.uid == null || user?.uid != newUser.uid;
    initialUser ??= newUser;
    user = newUser;
    // Refresh the app on auth change unless explicitly marked otherwise.
    // No need to update unless the user has changed.
    if (notifyOnAuthChange && shouldUpdate) {
      notifyListeners();
    }
    // Once again mark the notifier as needing to update on auth change
    // (in order to catch sign in / out events).
    updateNotifyOnAuthChange(true);
  }

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) =>
          appStateNotifier.loggedIn ? NavBarPage() : LoginWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) =>
              appStateNotifier.loggedIn ? NavBarPage() : LoginWidget(),
        ),
        FFRoute(
          name: LoginWidget.routeName,
          path: LoginWidget.routePath,
          builder: (context, params) => LoginWidget(),
        ),
        FFRoute(
          name: FSignupProfilePictureWidget.routeName,
          path: FSignupProfilePictureWidget.routePath,
          builder: (context, params) => FSignupProfilePictureWidget(),
        ),
        FFRoute(
          name: InterestSelectWidget.routeName,
          path: InterestSelectWidget.routePath,
          asyncParams: {
            'posts': getDoc(['posts'], PostsRecord.fromSnapshot),
          },
          builder: (context, params) => InterestSelectWidget(
            post: params.getParam(
              'post',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['posts'],
            ),
            posts: params.getParam(
              'posts',
              ParamType.Document,
            ),
            group: params.getParam(
              'group',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['group'],
            ),
          ),
        ),
        FFRoute(
          name: QuestionsWidget.routeName,
          path: QuestionsWidget.routePath,
          builder: (context, params) => QuestionsWidget(),
        ),
        FFRoute(
          name: ProfileotheruserWidget.routeName,
          path: ProfileotheruserWidget.routePath,
          asyncParams: {
            'userref2': getDoc(['user'], UserRecord.fromSnapshot),
          },
          builder: (context, params) => ProfileotheruserWidget(
            userref2: params.getParam(
              'userref2',
              ParamType.Document,
            ),
            userref: params.getParam(
              'userref',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['user'],
            ),
          ),
        ),
        FFRoute(
          name: EventsWidget.routeName,
          path: EventsWidget.routePath,
          builder: (context, params) => params.isEmpty
              ? NavBarPage(initialPage: 'events')
              : EventsWidget(),
        ),
        FFRoute(
          name: Details04EventWidget.routeName,
          path: Details04EventWidget.routePath,
          asyncParams: {
            'events': getDoc(['events'], EventsRecord.fromSnapshot),
          },
          builder: (context, params) => Details04EventWidget(
            event: params.getParam(
              'event',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['events'],
            ),
            events: params.getParam(
              'events',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: Chat2DetailsWidget.routeName,
          path: Chat2DetailsWidget.routePath,
          asyncParams: {
            'chatRef': getDoc(['chats'], ChatsRecord.fromSnapshot),
          },
          builder: (context, params) => Chat2DetailsWidget(
            chatRef: params.getParam(
              'chatRef',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: Chat2MainWidget.routeName,
          path: Chat2MainWidget.routePath,
          builder: (context, params) => params.isEmpty
              ? NavBarPage(initialPage: 'chat_2_main')
              : Chat2MainWidget(),
        ),
        FFRoute(
          name: Chat2InviteUsersWidget.routeName,
          path: Chat2InviteUsersWidget.routePath,
          asyncParams: {
            'chatRef': getDoc(['chats'], ChatsRecord.fromSnapshot),
          },
          builder: (context, params) => Chat2InviteUsersWidget(
            chatRef: params.getParam(
              'chatRef',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: ImageDetails1Widget.routeName,
          path: ImageDetails1Widget.routePath,
          asyncParams: {
            'chatMessage':
                getDoc(['chat_messages'], ChatMessagesRecord.fromSnapshot),
          },
          builder: (context, params) => ImageDetails1Widget(
            chatMessage: params.getParam(
              'chatMessage',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: HomeWidget.routeName,
          path: HomeWidget.routePath,
          builder: (context, params) =>
              params.isEmpty ? NavBarPage(initialPage: 'Home') : HomeWidget(),
        ),
        FFRoute(
          name: GroupsingleWidget.routeName,
          path: GroupsingleWidget.routePath,
          asyncParams: {
            'group': getDoc(['group'], GroupRecord.fromSnapshot),
          },
          builder: (context, params) => GroupsingleWidget(
            groupred: params.getParam(
              'groupred',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['group'],
            ),
            group: params.getParam(
              'group',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: ForgotPassword01Widget.routeName,
          path: ForgotPassword01Widget.routePath,
          builder: (context, params) => ForgotPassword01Widget(),
        ),
        FFRoute(
          name: Create2SocialPostWidget.routeName,
          path: Create2SocialPostWidget.routePath,
          builder: (context, params) => Create2SocialPostWidget(
            group: params.getParam(
              'group',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['group'],
            ),
          ),
        ),
        FFRoute(
          name: PostmessageWidget.routeName,
          path: PostmessageWidget.routePath,
          asyncParams: {
            'post': getDoc(['posts'], PostsRecord.fromSnapshot),
          },
          builder: (context, params) => PostmessageWidget(
            postid: params.getParam(
              'postid',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['posts'],
            ),
            post: params.getParam(
              'post',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: ProfileEditWidget.routeName,
          path: ProfileEditWidget.routePath,
          builder: (context, params) => ProfileEditWidget(),
        ),
        FFRoute(
          name: InntestesexpandedWidget.routeName,
          path: InntestesexpandedWidget.routePath,
          asyncParams: {
            'interes': getDoc(
                ['interestskilllevel'], InterestskilllevelRecord.fromSnapshot),
          },
          builder: (context, params) => InntestesexpandedWidget(
            interest: params.getParam<Interests>(
              'interest',
              ParamType.Enum,
            ),
            inter: params.getParam(
              'inter',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['interestskilllevel'],
            ),
            interes: params.getParam(
              'interes',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: TradesWidget.routeName,
          path: TradesWidget.routePath,
          builder: (context, params) => params.isEmpty
              ? NavBarPage(initialPage: 'trades')
              : TradesWidget(),
        ),
        FFRoute(
          name: GroupdashboardWidget.routeName,
          path: GroupdashboardWidget.routePath,
          asyncParams: {
            'group': getDoc(['group'], GroupRecord.fromSnapshot),
          },
          builder: (context, params) => GroupdashboardWidget(
            groupref: params.getParam(
              'groupref',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['group'],
            ),
            group: params.getParam(
              'group',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: SportWidget.routeName,
          path: SportWidget.routePath,
          builder: (context, params) => SportWidget(
            siugnup: params.getParam(
              'siugnup',
              ParamType.bool,
            ),
            help: params.getParam(
              'help',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['help'],
            ),
          ),
        ),
        FFRoute(
          name: ArtWidget.routeName,
          path: ArtWidget.routePath,
          builder: (context, params) => ArtWidget(
            signup: params.getParam(
              'signup',
              ParamType.bool,
            ),
            help: params.getParam(
              'help',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['help'],
            ),
          ),
        ),
        FFRoute(
          name: HobbylistWidget.routeName,
          path: HobbylistWidget.routePath,
          builder: (context, params) => HobbylistWidget(
            signup: params.getParam(
              'signup',
              ParamType.bool,
            ),
            help: params.getParam(
              'help',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['help'],
            ),
          ),
        ),
        FFRoute(
          name: GroupspageWidget.routeName,
          path: GroupspageWidget.routePath,
          builder: (context, params) => params.isEmpty
              ? NavBarPage(initialPage: 'groupspage')
              : GroupspageWidget(),
        ),
        FFRoute(
          name: DetailspostWidget.routeName,
          path: DetailspostWidget.routePath,
          asyncParams: {
            'posts': getDoc(['posts'], PostsRecord.fromSnapshot),
          },
          builder: (context, params) => DetailspostWidget(
            post: params.getParam(
              'post',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['posts'],
            ),
            posts: params.getParam(
              'posts',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: Create04TaskWidget.routeName,
          path: Create04TaskWidget.routePath,
          builder: (context, params) => Create04TaskWidget(),
        ),
        FFRoute(
          name: WellnessWidget.routeName,
          path: WellnessWidget.routePath,
          builder: (context, params) => WellnessWidget(
            signup: params.getParam(
              'signup',
              ParamType.bool,
            ),
            help: params.getParam(
              'help',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['help'],
            ),
          ),
        ),
        FFRoute(
          name: TechWidget.routeName,
          path: TechWidget.routePath,
          builder: (context, params) => TechWidget(
            signup: params.getParam(
              'signup',
              ParamType.bool,
            ),
            help: params.getParam(
              'help',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['help'],
            ),
          ),
        ),
        FFRoute(
          name: FriendsrequestsWidget.routeName,
          path: FriendsrequestsWidget.routePath,
          builder: (context, params) => FriendsrequestsWidget(),
        ),
        FFRoute(
          name: CreateAccount2Widget.routeName,
          path: CreateAccount2Widget.routePath,
          builder: (context, params) => CreateAccount2Widget(),
        ),
        FFRoute(
          name: PersonReviewsWidget.routeName,
          path: PersonReviewsWidget.routePath,
          builder: (context, params) => PersonReviewsWidget(
            user: params.getParam(
              'user',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['user'],
            ),
          ),
        ),
        FFRoute(
          name: SwappageWidget.routeName,
          path: SwappageWidget.routePath,
          asyncParams: {
            'help2': getDoc(['help'], HelpRecord.fromSnapshot),
          },
          builder: (context, params) => SwappageWidget(
            help: params.getParam(
              'help',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['help'],
            ),
            help2: params.getParam(
              'help2',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: MusicWidget.routeName,
          path: MusicWidget.routePath,
          builder: (context, params) => MusicWidget(
            signup: params.getParam(
              'signup',
              ParamType.bool,
            ),
          ),
        ),
        FFRoute(
          name: InterestpostWidget.routeName,
          path: InterestpostWidget.routePath,
          asyncParams: {
            'posts': getDoc(['posts'], PostsRecord.fromSnapshot),
          },
          builder: (context, params) => InterestpostWidget(
            post: params.getParam(
              'post',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['posts'],
            ),
            posts: params.getParam(
              'posts',
              ParamType.Document,
            ),
            group: params.getParam(
              'group',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['group'],
            ),
          ),
        ),
        FFRoute(
          name: GroupsmemberWidget.routeName,
          path: GroupsmemberWidget.routePath,
          asyncParams: {
            'grou': getDoc(['group'], GroupRecord.fromSnapshot),
          },
          builder: (context, params) => GroupsmemberWidget(
            group: params.getParam(
              'group',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['group'],
            ),
            grou: params.getParam(
              'grou',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: AichatWidget.routeName,
          path: AichatWidget.routePath,
          builder: (context, params) => params.isEmpty
              ? NavBarPage(initialPage: 'aichat')
              : AichatWidget(),
        ),
        FFRoute(
          name: ReportWidget.routeName,
          path: ReportWidget.routePath,
          builder: (context, params) => ReportWidget(),
        ),
        FFRoute(
          name: Settings02Widget.routeName,
          path: Settings02Widget.routePath,
          builder: (context, params) => Settings02Widget(),
        ),
        FFRoute(
          name: ImageDetails1CopyWidget.routeName,
          path: ImageDetails1CopyWidget.routePath,
          builder: (context, params) => ImageDetails1CopyWidget(
            image: params.getParam(
              'image',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: PhotosWidget.routeName,
          path: PhotosWidget.routePath,
          builder: (context, params) => PhotosWidget(
            user: params.getParam(
              'user',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['user'],
            ),
          ),
        ),
        FFRoute(
          name: ProfileuserWidget.routeName,
          path: ProfileuserWidget.routePath,
          builder: (context, params) => params.isEmpty
              ? NavBarPage(initialPage: 'Profileuser')
              : ProfileuserWidget(),
        ),
        FFRoute(
          name: EventcreateWidget.routeName,
          path: EventcreateWidget.routePath,
          builder: (context, params) => EventcreateWidget(
            group: params.getParam(
              'group',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['group'],
            ),
          ),
        ),
        FFRoute(
          name: CreategroupsWidget.routeName,
          path: CreategroupsWidget.routePath,
          builder: (context, params) => CreategroupsWidget(),
        ),
        FFRoute(
          name: HomepageWidget.routeName,
          path: HomepageWidget.routePath,
          builder: (context, params) => params.isEmpty
              ? NavBarPage(initialPage: 'homepage')
              : HomepageWidget(),
        ),
        FFRoute(
          name: WaitingWidget.routeName,
          path: WaitingWidget.routePath,
          asyncParams: {
            'lobby': getDoc(['lobby'], LobbyRecord.fromSnapshot),
          },
          builder: (context, params) => WaitingWidget(
            lob: params.getParam(
              'lob',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['lobby'],
            ),
            lobby: params.getParam(
              'lobby',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: CardgameWidget.routeName,
          path: CardgameWidget.routePath,
          builder: (context, params) => CardgameWidget(
            lob: params.getParam(
              'lob',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['lobby'],
            ),
          ),
        ),
        FFRoute(
          name: Answer1Widget.routeName,
          path: Answer1Widget.routePath,
          asyncParams: {
            'lobby': getDoc(['lobby'], LobbyRecord.fromSnapshot),
          },
          builder: (context, params) => Answer1Widget(
            lob: params.getParam(
              'lob',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['lobby'],
            ),
            lobby: params.getParam(
              'lobby',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: Answer2Widget.routeName,
          path: Answer2Widget.routePath,
          asyncParams: {
            'lobby': getDoc(['lobby'], LobbyRecord.fromSnapshot),
          },
          builder: (context, params) => Answer2Widget(
            lob: params.getParam(
              'lob',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['lobby'],
            ),
            lobby: params.getParam(
              'lobby',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: Answer3Widget.routeName,
          path: Answer3Widget.routePath,
          asyncParams: {
            'lobby': getDoc(['lobby'], LobbyRecord.fromSnapshot),
          },
          builder: (context, params) => Answer3Widget(
            lob: params.getParam(
              'lob',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['lobby'],
            ),
            lobby: params.getParam(
              'lobby',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: Answer4Widget.routeName,
          path: Answer4Widget.routePath,
          asyncParams: {
            'lobby': getDoc(['lobby'], LobbyRecord.fromSnapshot),
          },
          builder: (context, params) => Answer4Widget(
            lob: params.getParam(
              'lob',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['lobby'],
            ),
            lobby: params.getParam(
              'lobby',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: Answer5Widget.routeName,
          path: Answer5Widget.routePath,
          asyncParams: {
            'lobby': getDoc(['lobby'], LobbyRecord.fromSnapshot),
          },
          builder: (context, params) => Answer5Widget(
            lob: params.getParam(
              'lob',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['lobby'],
            ),
            lobby: params.getParam(
              'lobby',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: OpenlobbyWidget.routeName,
          path: OpenlobbyWidget.routePath,
          builder: (context, params) => OpenlobbyWidget(),
        ),
        FFRoute(
          name: XxxsubWidget.routeName,
          path: XxxsubWidget.routePath,
          builder: (context, params) => XxxsubWidget(),
        ),
        FFRoute(
          name: XxxcardWidget.routeName,
          path: XxxcardWidget.routePath,
          asyncParams: {
            'gamer': getDoc(['cardgame'], CardgameRecord.fromSnapshot),
          },
          builder: (context, params) => XxxcardWidget(
            game: params.getParam(
              'game',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['cardgame'],
            ),
            gamer: params.getParam(
              'gamer',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: XxxlobbyWidget.routeName,
          path: XxxlobbyWidget.routePath,
          builder: (context, params) => XxxlobbyWidget(),
        ),
        FFRoute(
          name: WaitingxxxWidget.routeName,
          path: WaitingxxxWidget.routePath,
          asyncParams: {
            'lobby': getDoc(['lobby'], LobbyRecord.fromSnapshot),
          },
          builder: (context, params) => WaitingxxxWidget(
            lob: params.getParam(
              'lob',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['lobby'],
            ),
            lobby: params.getParam(
              'lobby',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: OpenlobbyxxxWidget.routeName,
          path: OpenlobbyxxxWidget.routePath,
          builder: (context, params) => OpenlobbyxxxWidget(),
        ),
        FFRoute(
          name: FriendshipsWidget.routeName,
          path: FriendshipsWidget.routePath,
          asyncParams: {
            'users': getDoc(['user'], UserRecord.fromSnapshot),
          },
          builder: (context, params) => FriendshipsWidget(
            user: params.getParam(
              'user',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['user'],
            ),
            users: params.getParam(
              'users',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: FriendsearchWidget.routeName,
          path: FriendsearchWidget.routePath,
          asyncParams: {
            'user': getDocList(['user'], UserRecord.fromSnapshot),
          },
          builder: (context, params) => FriendsearchWidget(
            users: params.getParam<DocumentReference>(
              'users',
              ParamType.DocumentReference,
              isList: true,
              collectionNamePath: ['user'],
            ),
            user: params.getParam<UserRecord>(
              'user',
              ParamType.Document,
              isList: true,
            ),
            aisearch: params.getParam(
              'aisearch',
              ParamType.bool,
            ),
          ),
        ),
        FFRoute(
          name: DatemainWidget.routeName,
          path: DatemainWidget.routePath,
          builder: (context, params) => DatemainWidget(),
        ),
        FFRoute(
          name: FilterWidget.routeName,
          path: FilterWidget.routePath,
          builder: (context, params) => FilterWidget(),
        ),
        FFRoute(
          name: FavWidget.routeName,
          path: FavWidget.routePath,
          builder: (context, params) => FavWidget(),
        ),
        FFRoute(
          name: DetailsWidget.routeName,
          path: DetailsWidget.routePath,
          asyncParams: {
            'use': getDoc(['user'], UserRecord.fromSnapshot),
          },
          builder: (context, params) => DetailsWidget(
            user: params.getParam(
              'user',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['user'],
            ),
            use: params.getParam(
              'use',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: MatchitemWidget.routeName,
          path: MatchitemWidget.routePath,
          asyncParams: {
            'use': getDoc(['user'], UserRecord.fromSnapshot),
          },
          builder: (context, params) => MatchitemWidget(
            user: params.getParam(
              'user',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['user'],
            ),
            use: params.getParam(
              'use',
              ParamType.Document,
            ),
            chatref: params.getParam(
              'chatref',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['chats'],
            ),
          ),
        ),
        FFRoute(
          name: ProfileWidget.routeName,
          path: ProfileWidget.routePath,
          builder: (context, params) => ProfileWidget(),
        ),
        FFRoute(
          name: SupportWidget.routeName,
          path: SupportWidget.routePath,
          builder: (context, params) => SupportWidget(),
        ),
        FFRoute(
          name: SwapcategoryWidget.routeName,
          path: SwapcategoryWidget.routePath,
          builder: (context, params) => SwapcategoryWidget(
            help: params.getParam(
              'help',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['help'],
            ),
          ),
        ),
        FFRoute(
          name: List17NotificationsWidget.routeName,
          path: List17NotificationsWidget.routePath,
          builder: (context, params) => List17NotificationsWidget(),
        )
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
      observers: [routeObserver],
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void goNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : goNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void pushNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : pushNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension GoRouterExtensions on GoRouter {
  AppStateNotifier get appState => AppStateNotifier.instance;
  void prepareAuthEvent([bool ignoreRedirect = false]) =>
      appState.hasRedirect() && !ignoreRedirect
          ? null
          : appState.updateNotifyOnAuthChange(false);
  bool shouldRedirect(bool ignoreRedirect) =>
      !ignoreRedirect && appState.hasRedirect();
  void clearRedirectLocation() => appState.clearRedirectLocation();
  void setRedirectLocationIfUnset(String location) =>
      appState.updateNotifyOnAuthChange(false);
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
    List<String>? collectionNamePath,
    StructBuilder<T>? structBuilder,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
      collectionNamePath: collectionNamePath,
      structBuilder: structBuilder,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        redirect: (context, state) {
          if (appStateNotifier.shouldRedirect) {
            final redirectLocation = appStateNotifier.getRedirectLocation();
            appStateNotifier.clearRedirectLocation();
            return redirectLocation;
          }

          if (requireAuth && !appStateNotifier.loggedIn) {
            appStateNotifier.setRedirectLocationIfUnset(state.uri.toString());
            return '/login';
          }
          return null;
        },
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = appStateNotifier.loading
              ? Container(
                  color: Colors.transparent,
                  child: Image.asset(
                    'assets/images/landingp[age.png',
                    fit: BoxFit.cover,
                  ),
                )
              : PushNotificationsHandler(child: page);

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  name: state.name,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(
                  key: state.pageKey, name: state.name, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
