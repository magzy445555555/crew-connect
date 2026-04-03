import '/components/menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'detailspost_widget.dart' show DetailspostWidget;
import 'package:flutter/material.dart';

class DetailspostModel extends FlutterFlowModel<DetailspostWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for content_Column widget.
  ScrollController? contentColumnScrollController;
  // Model for menu component.
  late MenuModel menuModel;

  @override
  void initState(BuildContext context) {
    contentColumnScrollController = ScrollController();
    menuModel = createModel(context, () => MenuModel());
  }

  @override
  void dispose() {
    contentColumnScrollController?.dispose();
    menuModel.dispose();
  }
}
