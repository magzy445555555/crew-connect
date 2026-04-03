import '/backend/backend.dart';
import '/backend/schema/enums/enums.dart';
import '/components/menu_widget.dart';
import '/components/showskill_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'profileotheruser_widget.dart' show ProfileotheruserWidget;
import 'package:flutter/material.dart';

class ProfileotheruserModel extends FlutterFlowModel<ProfileotheruserWidget> {
  ///  Local state fields for this page.

  bool? show;

  bool? showskill;

  Interests? interest;

  bool? about;

  ///  State fields for stateful widgets in this page.

  // State field(s) for Column widget.
  ScrollController? columnController1;
  // State field(s) for Row widget.
  ScrollController? rowController;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<FriendrequestsRecord>? docs;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  FriendrequestsRecord? doc;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<ChatsRecord>? query;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  ChatsRecord? newchat;
  // Model for showskill component.
  late ShowskillModel showskillModel;
  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // State field(s) for Column widget.
  ScrollController? columnController2;
  // State field(s) for scrollableContent widget.
  ScrollController? scrollableContentScrollController;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  FriendrequestsRecord? requesto;
  // Model for menu component.
  late MenuModel menuModel;

  @override
  void initState(BuildContext context) {
    columnController1 = ScrollController();
    rowController = ScrollController();
    showskillModel = createModel(context, () => ShowskillModel());
    columnController2 = ScrollController();
    scrollableContentScrollController = ScrollController();
    menuModel = createModel(context, () => MenuModel());
  }

  @override
  void dispose() {
    columnController1?.dispose();
    rowController?.dispose();
    showskillModel.dispose();
    tabBarController?.dispose();
    columnController2?.dispose();
    scrollableContentScrollController?.dispose();
    menuModel.dispose();
  }
}
