import '/backend/backend.dart';
import '/components/menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'home_widget.dart' show HomeWidget;
import 'package:flutter/material.dart';

class HomeModel extends FlutterFlowModel<HomeWidget> {
  ///  Local state fields for this page.

  bool? message;

  DocumentReference? post;

  bool? intshow;

  List<String> mergedfeed = [];
  void addToMergedfeed(String item) => mergedfeed.add(item);
  void removeFromMergedfeed(String item) => mergedfeed.remove(item);
  void removeAtIndexFromMergedfeed(int index) => mergedfeed.removeAt(index);
  void insertAtIndexInMergedfeed(int index, String item) =>
      mergedfeed.insert(index, item);
  void updateMergedfeedAtIndex(int index, Function(String) updateFn) =>
      mergedfeed[index] = updateFn(mergedfeed[index]);

  List<DocumentReference> postss = [];
  void addToPostss(DocumentReference item) => postss.add(item);
  void removeFromPostss(DocumentReference item) => postss.remove(item);
  void removeAtIndexFromPostss(int index) => postss.removeAt(index);
  void insertAtIndexInPostss(int index, DocumentReference item) =>
      postss.insert(index, item);
  void updatePostssAtIndex(int index, Function(DocumentReference) updateFn) =>
      postss[index] = updateFn(postss[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in Home widget.
  List<PostsRecord>? postsy;
  // Model for menu component.
  late MenuModel menuModel;
  // State field(s) for Column widget.
  ScrollController? columnController1;
  // State field(s) for Column widget.
  ScrollController? columnController2;
  // State field(s) for Column widget.
  ScrollController? columnController3;
  // State field(s) for Column widget.
  ScrollController? columnController4;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<FriendrequestsRecord>? docrequesto;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  FriendrequestsRecord? request;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  NotificationRecord? note;
  // Stores action output result for [Backend Call - Create Document] action in Icon widget.
  PostsRecord? doc;

  @override
  void initState(BuildContext context) {
    menuModel = createModel(context, () => MenuModel());
    columnController1 = ScrollController();
    columnController2 = ScrollController();
    columnController3 = ScrollController();
    columnController4 = ScrollController();
  }

  @override
  void dispose() {
    menuModel.dispose();
    columnController1?.dispose();
    columnController2?.dispose();
    columnController3?.dispose();
    columnController4?.dispose();
  }
}
