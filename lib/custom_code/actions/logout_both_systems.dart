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

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!

import 'package:firebase_auth/firebase_auth.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future logoutBothSystems(
  Future Function(String? message, bool? isLoggedOut)? onMessage,
) async {
  try {
    // 1) Deslogar do Firebase
    await FirebaseAuth.instance.signOut();

    // 2) Deslogar do Supabase
    final supabase = Supabase.instance.client;
    await supabase.auth.signOut();

    // Se chegou aqui, não houve exceção: sucesso
    // await onMessage?.call('Deslogado de ambos os sistemas com sucesso!', true);
  } catch (error) {
    // Caso qualquer erro ocorra em um dos processos de logout
    // await onMessage?.call('Erro ao deslogar: $error', true);
  }
}
