import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'ambiente_form_page_widget.dart' show AmbienteFormPageWidget;
import 'package:flutter/material.dart';

class AmbienteFormPageModel extends FlutterFlowModel<AmbienteFormPageWidget> {
  ///  Local state fields for this page.

  AmbientesRow? docAmbiente;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for tfNomeAmbiente widget.
  FocusNode? tfNomeAmbienteFocusNode;
  TextEditingController? tfNomeAmbienteTextController;
  String? Function(BuildContext, String?)?
      tfNomeAmbienteTextControllerValidator;
  bool isDataUploading_uploadDataOb9 = false;
  FFUploadedFile uploadedLocalFile_uploadDataOb9 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataOb9 = '';

  // Stores action output result for [Backend Call - Update Row(s)] action in Button widget.
  List<AmbientesRow>? ambienteAtualizado;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  AmbientesRow? ambienteCriado;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tfNomeAmbienteFocusNode?.dispose();
    tfNomeAmbienteTextController?.dispose();
  }
}
