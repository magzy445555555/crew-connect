import '/components/menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'details04_event_widget.dart' show Details04EventWidget;
import 'package:flutter/material.dart';

class Details04EventModel extends FlutterFlowModel<Details04EventWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for parent_Column widget.
  ScrollController? parentColumnScrollController;
  // State field(s) for content_Column widget.
  ScrollController? contentColumnScrollController;
  // State field(s) for Row widget.
  ScrollController? rowController;
  // Model for menu component.
  late MenuModel menuModel;

  @override
  void initState(BuildContext context) {
    parentColumnScrollController = ScrollController();
    contentColumnScrollController = ScrollController();
    rowController = ScrollController();
    menuModel = createModel(context, () => MenuModel());
  }

  @override
  void dispose() {
    parentColumnScrollController?.dispose();
    contentColumnScrollController?.dispose();
    rowController?.dispose();
    menuModel.dispose();
  }
}
