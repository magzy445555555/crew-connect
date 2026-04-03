import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'reply_widget.dart' show ReplyWidget;
import 'package:flutter/material.dart';

class ReplyModel extends FlutterFlowModel<ReplyWidget> {
  ///  Local state fields for this component.

  bool? show;

  ///  State fields for stateful widgets in this component.

  // State field(s) for Column widget.
  ScrollController? columnController1;
  // State field(s) for Column widget.
  ScrollController? columnController2;
  // State field(s) for shortBio widget.
  FocusNode? shortBioFocusNode;
  TextEditingController? shortBioTextController;
  String? Function(BuildContext, String?)? shortBioTextControllerValidator;
  bool isDataUploading_uploadDataHn79922 = false;
  FFUploadedFile uploadedLocalFile_uploadDataHn79922 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataHn79922 = '';

  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  PostreplyRecord? doc;

  @override
  void initState(BuildContext context) {
    columnController1 = ScrollController();
    columnController2 = ScrollController();
  }

  @override
  void dispose() {
    columnController1?.dispose();
    columnController2?.dispose();
    shortBioFocusNode?.dispose();
    shortBioTextController?.dispose();
  }
}
