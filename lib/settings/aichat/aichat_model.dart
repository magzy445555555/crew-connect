import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'aichat_widget.dart' show AichatWidget;
import 'package:flutter/material.dart';

class AichatModel extends FlutterFlowModel<AichatWidget> {
  ///  Local state fields for this page.

  List<AichatStruct> aichats = [];
  void addToAichats(AichatStruct item) => aichats.add(item);
  void removeFromAichats(AichatStruct item) => aichats.remove(item);
  void removeAtIndexFromAichats(int index) => aichats.removeAt(index);
  void insertAtIndexInAichats(int index, AichatStruct item) =>
      aichats.insert(index, item);
  void updateAichatsAtIndex(int index, Function(AichatStruct) updateFn) =>
      aichats[index] = updateFn(aichats[index]);

  String? agentResponseText;

  ///  State fields for stateful widgets in this page.

  // State field(s) for Column widget.
  ScrollController? columnController1;
  // State field(s) for Column widget.
  ScrollController? columnController2;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [AI Agent - Send Message to friend finder] action in Button widget.
  String? agentresponse;

  @override
  void initState(BuildContext context) {
    columnController1 = ScrollController();
    columnController2 = ScrollController();
  }

  @override
  void dispose() {
    columnController1?.dispose();
    columnController2?.dispose();
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
