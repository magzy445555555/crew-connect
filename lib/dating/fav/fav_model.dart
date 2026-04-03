import '/backend/backend.dart';
import '/components/side_nav04_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'fav_widget.dart' show FavWidget;
import 'package:flutter/material.dart';

class FavModel extends FlutterFlowModel<FavWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in fav widget.
  List<UserRecord>? docuy;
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
