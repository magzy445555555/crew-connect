import '/components/menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/interests/interests_list/interests_list_widget.dart';
import '/index.dart';
import 'profileuser_widget.dart' show ProfileuserWidget;
import 'package:flutter/material.dart';

class ProfileuserModel extends FlutterFlowModel<ProfileuserWidget> {
  ///  Local state fields for this page.

  bool? showint;

  bool? showfriend;

  bool? showskill;

  bool? showdetails;

  bool? showaddskill;

  String? skjill;

  bool? showgroup;

  ///  State fields for stateful widgets in this page.

  // State field(s) for Column widget.
  ScrollController? columnController1;
  bool isDataUploading_uploadDataQvt = false;
  FFUploadedFile uploadedLocalFile_uploadDataQvt =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataQvt = '';

  // Model for interestsList component.
  late InterestsListModel interestsListModel;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // State field(s) for Column widget.
  ScrollController? columnController2;
  // Model for menu component.
  late MenuModel menuModel;

  @override
  void initState(BuildContext context) {
    columnController1 = ScrollController();
    interestsListModel = createModel(context, () => InterestsListModel());
    columnController2 = ScrollController();
    menuModel = createModel(context, () => MenuModel());
  }

  @override
  void dispose() {
    columnController1?.dispose();
    interestsListModel.dispose();
    textFieldFocusNode?.dispose();
    textController?.dispose();

    columnController2?.dispose();
    menuModel.dispose();
  }
}
