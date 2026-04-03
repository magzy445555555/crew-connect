import '/backend/backend.dart';
import '/backend/schema/enums/enums.dart';
import '/components/menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'hobbylist_widget.dart' show HobbylistWidget;
import 'package:flutter/material.dart';

class HobbylistModel extends FlutterFlowModel<HobbylistWidget> {
  ///  Local state fields for this page.

  bool? skill;

  bool? skillhiude;

  int? level;

  Interests? interest;

  ///  State fields for stateful widgets in this page.

  // State field(s) for Column widget.
  ScrollController? columnController;
  // State field(s) for RadioButton widget.
  FormFieldController<String>? radioButtonValueController;
  // Stores action output result for [Backend Call - Create Document] action in RadioButton widget.
  InterestskilllevelRecord? inter;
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

  /// Additional helper methods.
  String? get radioButtonValue => radioButtonValueController?.value;
}
