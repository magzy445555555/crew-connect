import '/flutter_flow/flutter_flow_util.dart';
import 'replyreply_widget.dart' show ReplyreplyWidget;
import 'package:flutter/material.dart';

class ReplyreplyModel extends FlutterFlowModel<ReplyreplyWidget> {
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
  bool isDataUploading_uploadDataHn766 = false;
  FFUploadedFile uploadedLocalFile_uploadDataHn766 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataHn766 = '';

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
