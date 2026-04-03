import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'f_signup_profile_picture_widget.dart' show FSignupProfilePictureWidget;
import 'package:flutter/material.dart';

class FSignupProfilePictureModel
    extends FlutterFlowModel<FSignupProfilePictureWidget> {
  ///  Local state fields for this page.

  DateTime? bday;

  bool? show;

  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadDataNtw = false;
  FFUploadedFile uploadedLocalFile_uploadDataNtw =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataNtw = '';

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
