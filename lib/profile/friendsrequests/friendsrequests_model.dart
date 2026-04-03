import '/backend/backend.dart';
import '/components/friendorequest_widget.dart';
import '/components/menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'friendsrequests_widget.dart' show FriendsrequestsWidget;
import 'package:flutter/material.dart';

class FriendsrequestsModel extends FlutterFlowModel<FriendsrequestsWidget> {
  ///  Local state fields for this page.

  bool? show;

  DocumentReference? friend;

  FriendrequestsRecord? fri;

  ///  State fields for stateful widgets in this page.

  // State field(s) for Column widget.
  ScrollController? columnController1;
  // State field(s) for Column widget.
  ScrollController? columnController2;
  // Model for friendorequest component.
  late FriendorequestModel friendorequestModel;
  // Model for menu component.
  late MenuModel menuModel;

  @override
  void initState(BuildContext context) {
    columnController1 = ScrollController();
    columnController2 = ScrollController();
    friendorequestModel = createModel(context, () => FriendorequestModel());
    menuModel = createModel(context, () => MenuModel());
  }

  @override
  void dispose() {
    columnController1?.dispose();
    columnController2?.dispose();
    friendorequestModel.dispose();
    menuModel.dispose();
  }
}
