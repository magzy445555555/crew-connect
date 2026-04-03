import '/backend/backend.dart';
import '/components/side_nav04_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'matchitem_widget.dart' show MatchitemWidget;
import 'package:flutter/material.dart';

class MatchitemModel extends FlutterFlowModel<MatchitemWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<ChatsRecord>? chatcheck;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  ChatsRecord? newchat;
  // Model for SideNav04 component.
  late SideNav04Model sideNav04Model;

  @override
  void initState(BuildContext context) {
    sideNav04Model = createModel(context, () => SideNav04Model());
  }

  @override
  void dispose() {
    sideNav04Model.dispose();
  }
}
