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

import 'dart:convert'; // para utf8.encode
import 'package:crypto/crypto.dart'; // para md5

/// Gera um hash MD5 a partir do [email] e [secret].
/// Retorna a string em formato hexadecimal.
String generateMd5(String email, String secret) {
  // Monte a string de entrada conforme desejar.
  // Aqui usamos "email:secret".
  final input = '$email:$secret';

  // Converte a string para bytes UTF-8.
  final bytes = utf8.encode(input);

  // Calcula o MD5.
  final digest = md5.convert(bytes);

  // Converte para hexadecimal e retorna.
  return digest.toString(); // ex.: "9e107d9d372bb6826bd81d3542a419d6"
}
