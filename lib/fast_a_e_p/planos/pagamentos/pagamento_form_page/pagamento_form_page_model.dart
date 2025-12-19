import '/backend/backend.dart';
import '/backend/supabase/supabase.dart';
import '/fast_a_e_p/componentes/plano_view_item2/plano_view_item2_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'pagamento_form_page_widget.dart' show PagamentoFormPageWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class PagamentoFormPageModel extends FlutterFlowModel<PagamentoFormPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for PlanoView_Item2 component.
  late PlanoViewItem2Model planoViewItem2Model;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController2;
  late MaskTextInputFormatter textFieldMask2;
  String? Function(BuildContext, String?)? textController2Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode3;
  TextEditingController? textController3;
  late MaskTextInputFormatter textFieldMask3;
  String? Function(BuildContext, String?)? textController3Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode4;
  TextEditingController? textController4;
  late MaskTextInputFormatter textFieldMask4;
  String? Function(BuildContext, String?)? textController4Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode5;
  TextEditingController? textController5;
  late MaskTextInputFormatter textFieldMask5;
  String? Function(BuildContext, String?)? textController5Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode6;
  TextEditingController? textController6;
  String? Function(BuildContext, String?)? textController6Validator;
  // Stores action output result for [Stripe Payment] action in Button widget.
  String? paymentId;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  AmbientesRow? ambienteCriado;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  UsersRecord? usuarioLogadoFirebase;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  AmbientesPagamentosRow? pagamentoCriado;

  @override
  void initState(BuildContext context) {
    planoViewItem2Model = createModel(context, () => PlanoViewItem2Model());
  }

  @override
  void dispose() {
    planoViewItem2Model.dispose();
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    textFieldFocusNode2?.dispose();
    textController2?.dispose();

    textFieldFocusNode3?.dispose();
    textController3?.dispose();

    textFieldFocusNode4?.dispose();
    textController4?.dispose();

    textFieldFocusNode5?.dispose();
    textController5?.dispose();

    textFieldFocusNode6?.dispose();
    textController6?.dispose();
  }
}
