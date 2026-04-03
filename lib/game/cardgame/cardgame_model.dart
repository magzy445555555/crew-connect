import '/backend/backend.dart';
import '/components/menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'cardgame_widget.dart' show CardgameWidget;
import 'package:flutter/material.dart';

class CardgameModel extends FlutterFlowModel<CardgameWidget> {
  ///  Local state fields for this page.

  int? round = 0;

  bool? showaddfriend;

  DocumentReference? friend;

  String? answer;

  ///  State fields for stateful widgets in this page.

  // State field(s) for Column widget.
  ScrollController? columnController;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<FriendrequestsRecord>? doc;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  FriendrequestsRecord? request;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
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
    textFieldFocusNode?.dispose();
    textController?.dispose();

    menuModel.dispose();
  }
}
