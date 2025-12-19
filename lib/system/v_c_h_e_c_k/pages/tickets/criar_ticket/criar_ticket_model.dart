import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/system/v_c_h_e_c_k/chips_gravidade/chips_gravidade_widget.dart';
import '/system/v_c_h_e_c_k/support_ticket/user_list_small/user_list_small_widget.dart';
import 'criar_ticket_widget.dart' show CriarTicketWidget;
import 'package:flutter/material.dart';

class CriarTicketModel extends FlutterFlowModel<CriarTicketWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;
  // Model for chipsGravidade component.
  late ChipsGravidadeModel chipsGravidadeModel;
  bool isDataUploading_uploadDataXhs = false;
  FFUploadedFile uploadedLocalFile_uploadDataXhs =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataXhs = '';

  // Stores action output result for [Bottom Sheet - user_List] action in Container widget.
  UsersRecord? userRefSelected;
  // Model for user_ListSmall component.
  late UserListSmallModel userListSmallModel;

  @override
  void initState(BuildContext context) {
    chipsGravidadeModel = createModel(context, () => ChipsGravidadeModel());
    userListSmallModel = createModel(context, () => UserListSmallModel());
  }

  @override
  void dispose() {
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    textFieldFocusNode2?.dispose();
    textController2?.dispose();

    chipsGravidadeModel.dispose();
    userListSmallModel.dispose();
  }
}
