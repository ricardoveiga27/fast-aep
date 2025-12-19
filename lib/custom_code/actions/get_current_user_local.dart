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

import 'package:supabase_flutter/supabase_flutter.dart' as sb;

Future<String?> getCurrentUserLocal() async {
  // Add your function code here!

  try {
    final supabaseClient = sb.Supabase.instance.client;
    return supabaseClient.auth.currentUser?.email;
  } catch (e) {
    // Se der algum erro (ex.: Supabase não inicializado), tratamos aqui.
    print('Erro ao obter usuário do Supabase: $e');
    return 'Erro ao obter usuário do Supabase: $e';
  }
  return null;
}
