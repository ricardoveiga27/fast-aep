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

Future<bool> validDocumento(
  String? documento,
  String? tipo,
) async {
  if (documento == null || documento.trim().isEmpty) return false;

  final cleanedDoc = documento.replaceAll(RegExp(r'\D'), '');

  if (tipo?.toUpperCase() == 'CPF') {
    return _validarCPF(cleanedDoc);
  } else if (tipo?.toUpperCase() == 'CNPJ') {
    return _validarCNPJ(cleanedDoc);
  }
  return false;
}

bool _validarCPF(String cpf) {
  if (cpf.length != 11 || RegExp(r'^(\d)\1{10}$').hasMatch(cpf)) {
    return false;
  }

  final digits = cpf.split('').map(int.parse).toList();

  final soma1 =
      List.generate(9, (i) => digits[i] * (10 - i)).reduce((a, b) => a + b);
  var dig1 = soma1 % 11;
  dig1 = (dig1 < 2) ? 0 : 11 - dig1;

  if (digits[9] != dig1) return false;

  final soma2 =
      List.generate(10, (i) => digits[i] * (11 - i)).reduce((a, b) => a + b);
  var dig2 = soma2 % 11;
  dig2 = (dig2 < 2) ? 0 : 11 - dig2;

  return digits[10] == dig2;
}

bool _validarCNPJ(String cnpj) {
  if (cnpj.length != 14 || RegExp(r'^(\d)\1{13}$').hasMatch(cnpj)) {
    return false;
  }

  final digits = cnpj.split('').map(int.parse).toList();

  final peso1 = [5, 4, 3, 2, 9, 8, 7, 6, 5, 4, 3, 2];
  final peso2 = [6, 5, 4, 3, 2, 9, 8, 7, 6, 5, 4, 3, 2];

  final soma1 =
      List.generate(12, (i) => digits[i] * peso1[i]).reduce((a, b) => a + b);
  var dig1 = soma1 % 11;
  dig1 = (dig1 < 2) ? 0 : 11 - dig1;

  if (digits[12] != dig1) return false;

  final soma2 =
      List.generate(13, (i) => digits[i] * peso2[i]).reduce((a, b) => a + b);
  var dig2 = soma2 % 11;
  dig2 = (dig2 < 2) ? 0 : 11 - dig2;

  return digits[13] == dig2;
}
