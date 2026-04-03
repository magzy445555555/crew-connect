import '/backend/backend.dart';
import '/components/menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'postmessage_widget.dart' show PostmessageWidget;
import 'package:flutter/material.dart';

class PostmessageModel extends FlutterFlowModel<PostmessageWidget> {
  ///  Local state fields for this page.

  bool? showemessage;

  bool? showreply;

  ///  State fields for stateful widgets in this page.

  // State field(s) for Column widget.
  ScrollController? columnController1;
  // State field(s) for Column widget.
  ScrollController? columnController2;
  // State field(s) for Column widget.
  ScrollController? columnController3;
  // State field(s) for Column widget.
  ScrollController? columnController4;
  // State field(s) for shortBio widget.
  FocusNode? shortBioFocusNode;
  TextEditingController? shortBioTextController;
  String? Function(BuildContext, String?)? shortBioTextControllerValidator;
  bool isDataUploading_uploadDataHn79933 = false;
  FFUploadedFile uploadedLocalFile_uploadDataHn79933 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataHn79933 = '';

  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  PostreplyRecord? doc;
  // Model for menu component.
  late MenuModel menuModel;

  @override
  void initState(BuildContext context) {
    columnController1 = ScrollController();
    columnController2 = ScrollController();
    columnController3 = ScrollController();
    columnController4 = ScrollController();
    menuModel = createModel(context, () => MenuModel());
  }

  @override
  void dispose() {
    columnController1?.dispose();
    columnController2?.dispose();
    columnController3?.dispose();
    columnController4?.dispose();
    shortBioFocusNode?.dispose();
    shortBioTextController?.dispose();

    menuModel.dispose();
  }
}
