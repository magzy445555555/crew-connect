import '/backend/backend.dart';
import '/components/checkout2_payment_form_widget.dart';
import '/components/menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'create04_task_widget.dart' show Create04TaskWidget;
import 'package:flutter/material.dart';

class Create04TaskModel extends FlutterFlowModel<Create04TaskWidget> {
  ///  Local state fields for this page.

  bool? show;

  DocumentReference? help;

  List<String> skili = [];
  void addToSkili(String item) => skili.add(item);
  void removeFromSkili(String item) => skili.remove(item);
  void removeAtIndexFromSkili(int index) => skili.removeAt(index);
  void insertAtIndexInSkili(int index, String item) =>
      skili.insert(index, item);
  void updateSkiliAtIndex(int index, Function(String) updateFn) =>
      skili[index] = updateFn(skili[index]);

  bool? topad;

  bool? maxvis;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for Column widget.
  ScrollController? columnController;
  // State field(s) for scrolling_Column widget.
  ScrollController? scrollingColumnScrollController;
  // State field(s) for task widget.
  FocusNode? taskFocusNode1;
  TextEditingController? taskTextController1;
  String? Function(BuildContext, String?)? taskTextController1Validator;
  // State field(s) for task widget.
  FocusNode? taskFocusNode2;
  TextEditingController? taskTextController2;
  String? Function(BuildContext, String?)? taskTextController2Validator;
  // State field(s) for description widget.
  FocusNode? descriptionFocusNode;
  TextEditingController? descriptionTextController;
  String? Function(BuildContext, String?)? descriptionTextControllerValidator;
  bool isDataUploading_uploadData30u = false;
  List<FFUploadedFile> uploadedLocalFiles_uploadData30u = [];
  List<String> uploadedFileUrls_uploadData30u = [];

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController4;
  String? Function(BuildContext, String?)? textController4Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController5;
  String? Function(BuildContext, String?)? textController5Validator;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  HelpRecord? doc;
  // Model for Checkout2PaymentForm component.
  late Checkout2PaymentFormModel checkout2PaymentFormModel;
  // Model for menu component.
  late MenuModel menuModel;

  @override
  void initState(BuildContext context) {
    columnController = ScrollController();
    scrollingColumnScrollController = ScrollController();
    checkout2PaymentFormModel =
        createModel(context, () => Checkout2PaymentFormModel());
    menuModel = createModel(context, () => MenuModel());
  }

  @override
  void dispose() {
    columnController?.dispose();
    scrollingColumnScrollController?.dispose();
    taskFocusNode1?.dispose();
    taskTextController1?.dispose();

    taskFocusNode2?.dispose();
    taskTextController2?.dispose();

    descriptionFocusNode?.dispose();
    descriptionTextController?.dispose();

    textFieldFocusNode1?.dispose();
    textController4?.dispose();

    textFieldFocusNode2?.dispose();
    textController5?.dispose();

    checkout2PaymentFormModel.dispose();
    menuModel.dispose();
  }
}
