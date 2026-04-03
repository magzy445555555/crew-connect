import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'answer4_widget.dart' show Answer4Widget;
import 'package:flutter/material.dart';

class Answer4Model extends FlutterFlowModel<Answer4Widget> {
  ///  Local state fields for this page.

  bool? show;

  ///  State fields for stateful widgets in this page.

  LobbyRecord? containerPreviousSnapshot;
  // State field(s) for Column widget.
  ScrollController? columnController;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  BlindsidedRecord? blinCopy;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  LobbyRecord? gamee1Copy;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  BackupsRecord? backup1;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  FriendsidedRecord? frieCopy;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  ThemeRecord? themCopy;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  LobbyRecord? gamer2Copy;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  BackupsRecord? backups2;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  BurnRecord? burCopy;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  LobbyRecord? gamer3Copy;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  BackupsRecord? backups3;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  XxxRecord? xxx;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  LobbyRecord? gamer4;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  BackupsRecord? backups4;

  @override
  void initState(BuildContext context) {
    columnController = ScrollController();
  }

  @override
  void dispose() {
    columnController?.dispose();
  }
}
