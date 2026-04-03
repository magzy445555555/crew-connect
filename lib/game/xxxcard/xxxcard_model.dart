import '/components/menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'xxxcard_widget.dart' show XxxcardWidget;
import 'package:flutter/material.dart';

class XxxcardModel extends FlutterFlowModel<XxxcardWidget> {
  ///  Local state fields for this page.

  String? xxxcazrd;

  int? xxxint;

  bool? instructy;

  ///  State fields for stateful widgets in this page.

  // State field(s) for Column widget.
  ScrollController? columnController1;
  // State field(s) for Column widget.
  ScrollController? columnController2;
  // Model for menu component.
  late MenuModel menuModel;

  @override
  void initState(BuildContext context) {
    columnController1 = ScrollController();
    columnController2 = ScrollController();
    menuModel = createModel(context, () => MenuModel());
  }

  @override
  void dispose() {
    columnController1?.dispose();
    columnController2?.dispose();
    menuModel.dispose();
  }
}
