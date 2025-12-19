import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'auth_forgot_password_widget.dart' show AuthForgotPasswordWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class AuthForgotPasswordModel
    extends FlutterFlowModel<AuthForgotPasswordWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for emailForgot widget.
  FocusNode? emailForgotFocusNode;
  TextEditingController? emailForgotTextController;
  late MaskTextInputFormatter emailForgotMask;
  String? Function(BuildContext, String?)? emailForgotTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    emailForgotFocusNode?.dispose();
    emailForgotTextController?.dispose();
  }
}
