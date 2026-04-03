import '/backend/backend.dart';
import '/components/side_nav04_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'datemain_widget.dart' show DatemainWidget;
import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';

class DatemainModel extends FlutterFlowModel<DatemainWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for Column widget.
  ScrollController? columnController;
  // State field(s) for SwipeableStack widget.
  late CardSwiperController swipeableStackController;
  // Stores action output result for [Backend Call - Create Document] action in SwipeableStack widget.
  ChatsRecord? newchatCopy;
  // Stores action output result for [Backend Call - Create Document] action in Container widget.
  NotificationRecord? note;
  // Model for SideNav04 component.
  late SideNav04Model sideNav04Model;

  @override
  void initState(BuildContext context) {
    columnController = ScrollController();
    swipeableStackController = CardSwiperController();
    sideNav04Model = createModel(context, () => SideNav04Model());
  }

  @override
  void dispose() {
    columnController?.dispose();
    sideNav04Model.dispose();
  }
}
