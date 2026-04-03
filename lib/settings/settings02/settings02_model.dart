import '/components/deleteaccouint_widget.dart';
import '/components/menu_widget.dart';
import '/components/userlistblocked_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'settings02_widget.dart' show Settings02Widget;
import 'package:flutter/material.dart';

class Settings02Model extends FlutterFlowModel<Settings02Widget> {
  ///  Local state fields for this page.

  bool? show;

  bool? privacy;

  bool? terms;

  bool? delete;

  ///  State fields for stateful widgets in this page.

  // State field(s) for Column widget.
  ScrollController? columnController;
  // Model for userlistblocked component.
  late UserlistblockedModel userlistblockedModel;
  // Model for deleteaccouint component.
  late DeleteaccouintModel deleteaccouintModel;
  // Model for menu component.
  late MenuModel menuModel;

  @override
  void initState(BuildContext context) {
    columnController = ScrollController();
    userlistblockedModel = createModel(context, () => UserlistblockedModel());
    deleteaccouintModel = createModel(context, () => DeleteaccouintModel());
    menuModel = createModel(context, () => MenuModel());
  }

  @override
  void dispose() {
    columnController?.dispose();
    userlistblockedModel.dispose();
    deleteaccouintModel.dispose();
    menuModel.dispose();
  }
}
