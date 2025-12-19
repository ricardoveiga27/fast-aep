// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:storage_client/src/types.dart';

/// Deleta um arquivo no Supabase Storage a partir da URL pública.
/// Retorna `"ok"` sempre que a chamada for executada (mesmo que o arquivo não exista).
Future<String> deleteFileFromSupabaseUrl(
  String fileUrl,
  String bucket,
) async {
  final supabase = Supabase.instance.client;

  final user = Supabase.instance.client.auth.currentUser;
  assert(user != null, 'Usuário não está autenticado!');
  print('DEBUG: usuário logado = ${user!.id}');

  // 1) Pega o path inteiro da URL (sem query)
  final uri = Uri.parse(fileUrl);
  final fullPath = uri.path;

  // 2) Quebra em "/public/{bucket}/" para extrair o caminho interno
  final splitToken = '/public/$bucket/';
  final parts = fullPath.split(splitToken);
  if (parts.length != 2) {
    // Se a URL estiver num formato inesperado, só logamos e encerramos
    print('WARN: URL não contém "$splitToken" => nada a deletar');
    return 'ok';
  }
  final filePath = parts[1];

  // 3) (Opcional) Debug: verificamos o conteúdo do diretório
  try {
    final dir = filePath.contains('/')
        ? filePath.substring(0, filePath.lastIndexOf('/'))
        : '';
    final existing = await supabase.storage.from(bucket).list(path: dir);
    print('DEBUG: Conteúdo de "$bucket/$dir": ${existing.map((e) => e.name)}');
  } catch (e) {
    print('DEBUG: falha ao listar diretório: $e');
  }

  // 4) Tenta remover — mesmo que não exista, não lançamos
  try {
    final List<FileObject> removed =
        await supabase.storage.from(bucket).remove([filePath]);

    print('DEBUG: remove() retornou ${removed.map((e) => e.name)}');
  } catch (e) {
    // Em caso de erro real (ex: permissão), relançamos
    throw Exception('Falha ao deletar arquivo: $e');
  }

  // 5) Sempre retorna ok
  return 'ok';
}
