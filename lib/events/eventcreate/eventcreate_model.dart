import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_calendar.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'eventcreate_widget.dart' show EventcreateWidget;
import 'package:flutter/material.dart';

class EventcreateModel extends FlutterFlowModel<EventcreateWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for Column widget.
  ScrollController? columnController1;
  // State field(s) for Column widget.
  ScrollController? columnController2;
  bool isDataUploading_uploadDataY8z = false;
  FFUploadedFile uploadedLocalFile_uploadDataY8z =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataY8z = '';

  // State field(s) for Calendar widget.
  DateTimeRange? calendarSelectedDay;
  // State field(s) for projectName widget.
  FocusNode? projectNameFocusNode;
  TextEditingController? projectNameTextController;
  String? Function(BuildContext, String?)? projectNameTextControllerValidator;
  // State field(s) for description widget.
  FocusNode? descriptionFocusNode;
  TextEditingController? descriptionTextController;
  String? Function(BuildContext, String?)? descriptionTextControllerValidator;
  // State field(s) for projectURL widget.
  FocusNode? projectURLFocusNode;
  TextEditingController? projectURLTextController;
  String? Function(BuildContext, String?)? projectURLTextControllerValidator;
  // State field(s) for clonableURL widget.
  FocusNode? clonableURLFocusNode1;
  TextEditingController? clonableURLTextController1;
  String? Function(BuildContext, String?)? clonableURLTextController1Validator;
  // State field(s) for clonableURL widget.
  FocusNode? clonableURLFocusNode2;
  TextEditingController? clonableURLTextController2;
  String? Function(BuildContext, String?)? clonableURLTextController2Validator;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  EventsRecord? eventer;

  @override
  void initState(BuildContext context) {
    columnController1 = ScrollController();
    columnController2 = ScrollController();
    calendarSelectedDay = DateTimeRange(
      start: DateTime.now().startOfDay,
      end: DateTime.now().endOfDay,
    );
  }

  @override
  void dispose() {
    columnController1?.dispose();
    columnController2?.dispose();
    projectNameFocusNode?.dispose();
    projectNameTextController?.dispose();

    descriptionFocusNode?.dispose();
    descriptionTextController?.dispose();

    projectURLFocusNode?.dispose();
    projectURLTextController?.dispose();

    clonableURLFocusNode1?.dispose();
    clonableURLTextController1?.dispose();

    clonableURLFocusNode2?.dispose();
    clonableURLTextController2?.dispose();
  }
}
