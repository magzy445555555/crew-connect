import '/backend/backend.dart';
import '/components/menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'person_reviews_widget.dart' show PersonReviewsWidget;
import 'package:flutter/material.dart';

class PersonReviewsModel extends FlutterFlowModel<PersonReviewsWidget> {
  ///  Local state fields for this page.

  bool? reply;

  DocumentReference? reviewed;

  ///  State fields for stateful widgets in this page.

  // State field(s) for Column widget.
  ScrollController? columnController1;
  // State field(s) for Column widget.
  ScrollController? columnController2;
  // State field(s) for Column widget.
  ScrollController? columnController3;
  // State field(s) for shortBio widget.
  FocusNode? shortBioFocusNode;
  TextEditingController? shortBioTextController;
  String? Function(BuildContext, String?)? shortBioTextControllerValidator;
  // State field(s) for RatingBar widget.
  double? ratingBarValue2;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  PersonreviewRecord? doc;
  // Model for menu component.
  late MenuModel menuModel;

  @override
  void initState(BuildContext context) {
    columnController1 = ScrollController();
    columnController2 = ScrollController();
    columnController3 = ScrollController();
    menuModel = createModel(context, () => MenuModel());
  }

  @override
  void dispose() {
    columnController1?.dispose();
    columnController2?.dispose();
    columnController3?.dispose();
    shortBioFocusNode?.dispose();
    shortBioTextController?.dispose();

    menuModel.dispose();
  }
}
