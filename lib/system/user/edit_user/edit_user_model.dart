import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'edit_user_widget.dart' show EditUserWidget;
import 'package:flutter/material.dart';

class EditUserModel extends FlutterFlowModel<EditUserWidget> {
  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadDataS7bUSER = false;
  FFUploadedFile uploadedLocalFile_uploadDataS7bUSER =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataS7bUSER = '';

  // State field(s) for tf_DisplayName widget.
  FocusNode? tfDisplayNameFocusNode;
  TextEditingController? tfDisplayNameTextController;
  String? Function(BuildContext, String?)? tfDisplayNameTextControllerValidator;
  // State field(s) for tfEmail widget.
  FocusNode? tfEmailFocusNode;
  TextEditingController? tfEmailTextController;
  String? Function(BuildContext, String?)? tfEmailTextControllerValidator;
  // State field(s) for Switch_isEditor widget.
  bool? switchIsEditorValue;
  // State field(s) for Switch_isClientUser widget.
  bool? switchIsClientUserValue;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tfDisplayNameFocusNode?.dispose();
    tfDisplayNameTextController?.dispose();

    tfEmailFocusNode?.dispose();
    tfEmailTextController?.dispose();
  }
}
