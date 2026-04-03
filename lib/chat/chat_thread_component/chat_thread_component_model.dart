import '/backend/backend.dart';
import '/chat/chat_thread/chat_thread_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'chat_thread_component_widget.dart' show ChatThreadComponentWidget;
import 'package:flutter/material.dart';

class ChatThreadComponentModel
    extends FlutterFlowModel<ChatThreadComponentWidget> {
  ///  Local state fields for this component.

  List<String> imagesUploaded = [];
  void addToImagesUploaded(String item) => imagesUploaded.add(item);
  void removeFromImagesUploaded(String item) => imagesUploaded.remove(item);
  void removeAtIndexFromImagesUploaded(int index) =>
      imagesUploaded.removeAt(index);
  void insertAtIndexInImagesUploaded(int index, String item) =>
      imagesUploaded.insert(index, item);
  void updateImagesUploadedAtIndex(int index, Function(String) updateFn) =>
      imagesUploaded[index] = updateFn(imagesUploaded[index]);

  List<DocumentReference> lastseenby = [];
  void addToLastseenby(DocumentReference item) => lastseenby.add(item);
  void removeFromLastseenby(DocumentReference item) => lastseenby.remove(item);
  void removeAtIndexFromLastseenby(int index) => lastseenby.removeAt(index);
  void insertAtIndexInLastseenby(int index, DocumentReference item) =>
      lastseenby.insert(index, item);
  void updateLastseenbyAtIndex(
          int index, Function(DocumentReference) updateFn) =>
      lastseenby[index] = updateFn(lastseenby[index]);

  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  List<ChatMessagesRecord>? listViewPreviousSnapshot;
  // Models for chatThread dynamic component.
  late FlutterFlowDynamicModels<ChatThreadModel> chatThreadModels;
  // State field(s) for images widget.
  ScrollController? imagesScrollController;
  bool isDataUploading_uploadDataJub4 = false;
  FFUploadedFile uploadedLocalFile_uploadDataJub4 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataJub4 = '';

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Backend Call - Create Document] action in TextField widget.
  ChatMessagesRecord? newChatCopy;
  // Stores action output result for [Backend Call - Create Document] action in IconButton widget.
  ChatMessagesRecord? newChat;

  @override
  void initState(BuildContext context) {
    chatThreadModels = FlutterFlowDynamicModels(() => ChatThreadModel());
    imagesScrollController = ScrollController();
  }

  @override
  void dispose() {
    chatThreadModels.dispose();
    imagesScrollController?.dispose();
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
