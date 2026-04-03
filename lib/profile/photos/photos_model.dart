import '/components/menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'photos_widget.dart' show PhotosWidget;
import 'package:flutter/material.dart';

class PhotosModel extends FlutterFlowModel<PhotosWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for Column widget.
  ScrollController? columnController1;
  // State field(s) for Column widget.
  ScrollController? columnController2;
  bool isDataUploading_uploadData1hw = false;
  FFUploadedFile uploadedLocalFile_uploadData1hw =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadData1hw = '';

  // Model for menu component.
  late MenuModel menuModel;

  @override
  void initState(BuildContext context) {
    columnController1 = ScrollController();
    columnController2 = ScrollController();
    menuModel = createModel(context, () => MenuModel());
  }

  @override
  void dispose() {
    columnController1?.dispose();
    columnController2?.dispose();
    menuModel.dispose();
  }
}
