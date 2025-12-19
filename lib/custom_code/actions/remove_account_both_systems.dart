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

import 'index.dart'; // Imports other custom actions

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!

import 'package:firebase_auth/firebase_auth.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Remove a conta do usuário no Firebase e no Supabase.
/// Requer que o usuário atual esteja logado e reautenticado (Firebase).
/// E também, no Supabase, geralmente exige permissão de admin
/// ou políticas que permitam o usuário se auto-excluir.
Future removeAccountBothSystems(
  Future Function(String? message, bool? success)? onMessage,
) async {
  try {
    // 1) Remover conta do Firebase
    final firebaseUser = FirebaseAuth.instance.currentUser;

    if (firebaseUser == null) {
      await onMessage?.call('Não há usuário logado no Firebase.', false);
      return;
    }

    // IMPORTANTE: Em muitos casos, é preciso reautenticar antes de chamar delete().
    // Exemplo (caso o login tenha ocorrido há muito tempo):
    // await firebaseUser.reauthenticateWithCredential(...);

    await firebaseUser.delete();

    // 2) Remover conta do Supabase
    final supabase = Supabase.instance.client;
    final supabaseUser = supabase.auth.currentUser;

    if (supabaseUser == null) {
      // Se não há usuário logado no Supabase, consideramos que ele já não existe
      // ou que não foi criado. Caso esteja sempre sincronizado, podemos encerrar aqui.
      await onMessage?.call(
          'Não há usuário logado no Supabase. Firebase conta removida.', true);
      return;
    }

    // Para excluir um usuário do Supabase, normalmente precisamos do método Admin:
    //   supabase.auth.admin.deleteUser(userId)
    // Isso requer uma "service key" ou permissões avançadas.
    // Exemplo:
    try {
      final userId = supabaseUser.id;
      final adminAuth = Supabase.instance.client.auth.admin;
      await adminAuth.deleteUser(userId);

      // Se chegou aqui, a conta no Supabase foi removida
      await onMessage?.call('Conta removida nos dois sistemas!', true);
    } catch (supabaseError) {
      // Caso não tenha permissões ou ocorra erro
      await onMessage?.call(
          'Falha ao remover conta no Supabase: $supabaseError', false);
    }
  } catch (error) {
    // Caso haja erro ao remover no Firebase
    await onMessage?.call('Erro ao remover conta no Firebase: $error', false);
  }
}
