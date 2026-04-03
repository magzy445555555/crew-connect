import '/backend/backend.dart';
import '/components/menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'homepage_widget.dart' show HomepageWidget;
import 'package:flutter/material.dart';

class HomepageModel extends FlutterFlowModel<HomepageWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in homepage widget.
  List<LobbyRecord>? del;
  // State field(s) for Column widget.
  ScrollController? columnController;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  BlindsidedRecord? blind;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  LobbyRecord? game1;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  FriendsidedRecord? friend;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  ThemeRecord? theme;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  LobbyRecord? game2;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  BurnRecord? burn;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  LobbyRecord? game3;
  // Model for menu component.
  late MenuModel menuModel;

  @override
  void initState(BuildContext context) {
    columnController = ScrollController();
    menuModel = createModel(context, () => MenuModel());
  }

  @override
  void dispose() {
    columnController?.dispose();
    menuModel.dispose();
  }
}
