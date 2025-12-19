import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'listar_usuarios_firebase_widget.dart' show ListarUsuariosFirebaseWidget;
import 'package:flutter/material.dart';

class ListarUsuariosFirebaseModel
    extends FlutterFlowModel<ListarUsuariosFirebaseWidget> {
  ///  Local state fields for this component.

  List<DocumentReference> selecionados = [];
  void addToSelecionados(DocumentReference item) => selecionados.add(item);
  void removeFromSelecionados(DocumentReference item) =>
      selecionados.remove(item);
  void removeAtIndexFromSelecionados(int index) => selecionados.removeAt(index);
  void insertAtIndexInSelecionados(int index, DocumentReference item) =>
      selecionados.insert(index, item);
  void updateSelecionadosAtIndex(
          int index, Function(DocumentReference) updateFn) =>
      selecionados[index] = updateFn(selecionados[index]);

  ///  State fields for stateful widgets in this component.

  // State field(s) for CheckboxListTile widget.
  Map<UsersRecord, bool> checkboxListTileValueMap = {};
  List<UsersRecord> get checkboxListTileCheckedItems =>
      checkboxListTileValueMap.entries
          .where((e) => e.value)
          .map((e) => e.key)
          .toList();

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
