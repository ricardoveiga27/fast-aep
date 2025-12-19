import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/auth/firebase_auth/auth_util.dart';

Color? editaCorChips(String string) {
  // crie uma função para determinar a cor de acordo com a opção do chip, podendo ser Baixa, Média ou Alta, respectivamente as cores verde, amarelo e vermelho.
  switch (string) {
    case 'Baixa':
      return Colors.green;
    case 'Média':
      return Colors.yellow;
    case 'Alta':
      return Colors.red;
    default:
      return null;
  }
}

int incDec(
  int? valor,
  int? incDecNumero,
) {
  // return numero increment incDec
  if (valor != null && incDecNumero != null) {
    return valor + incDecNumero;
  } else {
    return 0;
  }
}

DateTime? applyTimeToDateTime(
  DateTime? data,
  String? hora,
) {
  if (data == null || hora == null || hora.isEmpty) return data;

  try {
    if (hora == "0" || hora == "00:00" || hora == "00:00:00") {
      // Configura para zero horas
      return DateTime(data.year, data.month, data.day, 0, 0, 0);
    } else if (hora == "24" || hora == "23:59" || hora == "23:59:59") {
      // Configura para a última hora do dia
      return DateTime(data.year, data.month, data.day, 23, 59, 59);
    } else {
      // Formato padrão, separa hora e minuto e configura
      List<String> partesHora = hora.split(":");
      int horas = int.parse(partesHora[0]);
      int minutos = partesHora.length > 1 ? int.parse(partesHora[1]) : 0;
      int segundos = partesHora.length > 2 ? int.parse(partesHora[2]) : 0;

      return DateTime(
          data.year, data.month, data.day, horas, minutos, segundos);
    }
  } catch (e) {
    return data;
  }
}

DateTime addDays(
  DateTime dataSet,
  int countDays,
) {
  // add days in data
  return dataSet.add(Duration(days: countDays));
}

List<dynamic>? listStringInJson(List<String>? listStr) {
  // convert list string in json
  if (listStr == null) return null; // Return null if input is null
  return listStr
      .map((str) => json.decode(str))
      .toList(); // Convert each string to JSON
}

List<AmbientesRiscosRow>? searcheRiscosErgonomicos(
  String? keyword,
  List<AmbientesRiscosRow>? allRows,
  List<String>? fieldsFilter,
) {
  print('\n=== INICIANDO BUSCA ===');
  print('🔍 Keyword recebida: "$keyword"');
  print('📋 Campos para buscar: $fieldsFilter');
  print('📦 Total de linhas recebidas: ${allRows?.length ?? 0}');

  if (keyword == null ||
      keyword.trim().isEmpty ||
      allRows == null ||
      fieldsFilter == null ||
      fieldsFilter.isEmpty) {
    print('⚠️ Dados insuficientes para busca. Retornando allRows.');
    return allRows;
  }

  final lowerKeyword = keyword.toLowerCase();
  print('🔑 Keyword normalizada (lowercase): "$lowerKeyword"\n');

  List<AmbientesRiscosRow> filteredRows = [];

  for (var i = 0; i < allRows.length; i++) {
    final row = allRows[i];
    print('➡️ Analisando linha ${i + 1}: ${row.data}');

    for (final field in fieldsFilter) {
      final value = row.data[field];
      final valueString = value?.toString().toLowerCase();

      print('   🔎 Campo "$field" → valor: "${value?.toString()}"');

      if (valueString != null && valueString.contains(lowerKeyword)) {
        print(
            '   ✅ MATCH encontrado em "$field" → "$valueString" contém "$lowerKeyword"');
        filteredRows.add(row);
        break; // Já achou em um campo, pula pra próxima linha
      }
    }
    print('');
  }

  print('✅ Total de linhas encontradas: ${filteredRows.length}');
  return filteredRows.isNotEmpty ? filteredRows : allRows;
}

List<AmbientesMelhoriasRow>? searcheMelhoriasErgonomicas(
  String? keyword,
  List<AmbientesMelhoriasRow>? allRows,
  List<String>? fieldsFilter,
) {
  print('\n=== INICIANDO BUSCA ===');
  print('🔍 Keyword recebida: "$keyword"');
  print('📋 Campos para buscar: $fieldsFilter');
  print('📦 Total de linhas recebidas: ${allRows?.length ?? 0}');

  if (keyword == null ||
      keyword.trim().isEmpty ||
      allRows == null ||
      fieldsFilter == null ||
      fieldsFilter.isEmpty) {
    print('⚠️ Dados insuficientes para busca. Retornando allRows.');
    return allRows;
  }

  final lowerKeyword = keyword.toLowerCase();
  print('🔑 Keyword normalizada (lowercase): "$lowerKeyword"\n');

  List<AmbientesMelhoriasRow> filteredRows = [];

  for (var i = 0; i < allRows.length; i++) {
    final row = allRows[i];
    print('➡️ Analisando linha ${i + 1}: ${row.data}');

    for (final field in fieldsFilter) {
      final value = row.data[field];
      final valueString = value?.toString().toLowerCase();

      print('   🔎 Campo "$field" → valor: "${value?.toString()}"');

      if (valueString != null && valueString.contains(lowerKeyword)) {
        print(
            '   ✅ MATCH encontrado em "$field" → "$valueString" contém "$lowerKeyword"');
        filteredRows.add(row);
        break; // Já achou em um campo, pula pra próxima linha
      }
    }
    print('');
  }

  print('✅ Total de linhas encontradas: ${filteredRows.length}');
  return filteredRows.isNotEmpty ? filteredRows : allRows;
}

List<AmbientesAutorizadosRow>? searcheAvaliadores(
  String? keyword,
  List<AmbientesAutorizadosRow>? allRows,
  List<String>? fieldsFilter,
) {
  print('\n=== INICIANDO BUSCA ===');
  print('🔍 Keyword recebida: "$keyword"');
  print('📋 Campos para buscar: $fieldsFilter');
  print('📦 Total de linhas recebidas: ${allRows?.length ?? 0}');

  if (keyword == null ||
      keyword.trim().isEmpty ||
      allRows == null ||
      fieldsFilter == null ||
      fieldsFilter.isEmpty) {
    print('⚠️ Dados insuficientes para busca. Retornando allRows.');
    return allRows;
  }

  final lowerKeyword = keyword.toLowerCase();
  print('🔑 Keyword normalizada (lowercase): "$lowerKeyword"\n');

  List<AmbientesAutorizadosRow> filteredRows = [];

  for (var i = 0; i < allRows.length; i++) {
    final row = allRows[i];
    print('➡️ Analisando linha ${i + 1}: ${row.data}');

    for (final field in fieldsFilter) {
      final value = row.data[field];
      final valueString = value?.toString().toLowerCase();

      print('   🔎 Campo "$field" → valor: "${value?.toString()}"');

      if (valueString != null && valueString.contains(lowerKeyword)) {
        print(
            '   ✅ MATCH encontrado em "$field" → "$valueString" contém "$lowerKeyword"');
        filteredRows.add(row);
        break; // Já achou em um campo, pula pra próxima linha
      }
    }
    print('');
  }

  print('✅ Total de linhas encontradas: ${filteredRows.length}');
  return filteredRows.isNotEmpty ? filteredRows : allRows;
}

List<EmpresasGheRow>? searcheGrupoHomogenio(
  String? keyword,
  List<EmpresasGheRow>? allRows,
  List<String>? fieldsFilter,
) {
  print('\n=== INICIANDO BUSCA ===');
  print('🔍 Keyword recebida: "$keyword"');
  print('📋 Campos para buscar: $fieldsFilter');
  print('📦 Total de linhas recebidas: ${allRows?.length ?? 0}');

  if (keyword == null ||
      keyword.trim().isEmpty ||
      allRows == null ||
      fieldsFilter == null ||
      fieldsFilter.isEmpty) {
    print('⚠️ Dados insuficientes para busca. Retornando allRows.');
    return allRows;
  }

  final lowerKeyword = keyword.toLowerCase();
  print('🔑 Keyword normalizada (lowercase): "$lowerKeyword"\n');

  List<EmpresasGheRow> filteredRows = [];

  for (var i = 0; i < allRows.length; i++) {
    final row = allRows[i];
    print('➡️ Analisando linha ${i + 1}: ${row.data}');

    for (final field in fieldsFilter) {
      final value = row.data[field];
      final valueString = value?.toString().toLowerCase();

      print('   🔎 Campo "$field" → valor: "${value?.toString()}"');

      if (valueString != null && valueString.contains(lowerKeyword)) {
        print(
            '   ✅ MATCH encontrado em "$field" → "$valueString" contém "$lowerKeyword"');
        filteredRows.add(row);
        break; // Já achou em um campo, pula pra próxima linha
      }
    }
    print('');
  }

  print('✅ Total de linhas encontradas: ${filteredRows.length}');
  return filteredRows.isNotEmpty ? filteredRows : allRows;
}

String normalize(String input) {
  return input
      .toLowerCase()
      .replaceAll(RegExp(r'[^\w\s]+'), '') // remove pontuação
      .replaceAllMapped(RegExp(r'[\u00C0-\u017F]'), (match) {
    // remove acentos manualmente (alternativa ao removeDiacritics do pacote 'diacritic')
    const Map<String, String> accents = {
      'á': 'a',
      'à': 'a',
      'ã': 'a',
      'â': 'a',
      'é': 'e',
      'ê': 'e',
      'í': 'i',
      'ó': 'o',
      'ô': 'o',
      'õ': 'o',
      'ú': 'u',
      'ç': 'c'
    };
    return accents[match.group(0)!] ?? match.group(0)!;
  });
}

List<EmpresasRow>? searcheEmpresas(
  String? keyword,
  List<EmpresasRow>? allRows,
  List<String>? fieldsFilter,
) {
  print('\n=== INICIANDO BUSCA ===');
  print('🔍 Keyword recebida: "$keyword"');
  print('📋 Campos para buscar: $fieldsFilter');
  print('📦 Total de linhas recebidas: ${allRows?.length ?? 0}');

  if (keyword == null ||
      keyword.trim().isEmpty ||
      allRows == null ||
      fieldsFilter == null ||
      fieldsFilter.isEmpty) {
    print('⚠️ Dados insuficientes para busca. Retornando allRows.');
    return allRows;
  }

  final lowerKeyword = keyword.toLowerCase();
  print('🔑 Keyword normalizada (lowercase): "$lowerKeyword"\n');

  List<EmpresasRow> filteredRows = [];

  for (var i = 0; i < allRows.length; i++) {
    final row = allRows[i];
    print('➡️ Analisando linha ${i + 1}: ${row.data}');

    for (final field in fieldsFilter) {
      final value = row.data[field];
      final valueString = value?.toString().toLowerCase();

      print('   🔎 Campo "$field" → valor: "${value?.toString()}"');

      if (valueString != null && valueString.contains(lowerKeyword)) {
        print(
            '   ✅ MATCH encontrado em "$field" → "$valueString" contém "$lowerKeyword"');
        filteredRows.add(row);
        break; // Já achou em um campo, pula pra próxima linha
      }
    }
    print('');
  }

  print('✅ Total de linhas encontradas: ${filteredRows.length}');
  return filteredRows.isNotEmpty ? filteredRows : allRows;
}

DateTime? converterData(String input) {
  try {
    final partes = input.split('/');
    if (partes.length != 3) return null;

    final dia = int.parse(partes[0]);
    final mes = int.parse(partes[1]);
    final ano = int.parse(partes[2]);

    return DateTime(ano, mes, dia); // retorno no formato DateTime ISO
  } catch (e) {
    return null;
  }
}

bool? validMail(String? strMail) {
  // crie um função para validar a estrutura de email
  if (strMail == null || strMail.isEmpty) return false;
  final RegExp emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );
  return emailRegex.hasMatch(strMail);
}

String? newCustomFunction(String? urlImage) {
  return urlImage;
}

int? strToInt(String? strNumber) {
  // string to int return
  if (strNumber == null) {
    return null; // Return null if the input is null
  }
  return int.tryParse(strNumber); // Attempt to parse the string to an integer
}

String? convertMinutosInhoraMinutos(int? countMinutos) {
  // retorne a hora:minutos a partir da quantidade de minutos informada, retorna em formato string "hh:mm"
  if (countMinutos == null) return null;
  int horas = countMinutos ~/ 60; // Calcula as horas
  int minutos = countMinutos % 60; // Calcula os minutos restantes
  return '${horas.toString().padLeft(2, '0')}:${minutos.toString().padLeft(2, '0')}'; // Formata como "hh:mm"
}

TipoUsuario? getEnumPapel(String? papel) {
  // return enum in  string
  return TipoUsuario.values.deserialize(papel);
}

String? currencyRemovePoint(double? valueCurrency) {
  // Exemplo: 29,90 => "2990"
  if (valueCurrency == null) return null;

  final fixedValue = valueCurrency.toStringAsFixed(2);
  final numericOnly = fixedValue.replaceAll(RegExp(r'[.,]'), '');

  print(
      'Valor original: $valueCurrency | Formatado: $fixedValue | Numérico: $numericOnly');

  return numericOnly;
}

int? countDaysBetween(
  DateTime? dataA,
  DateTime? dataB,
) {
  if (dataA == null || dataB == null) return 0;
  // diferença em dias, com sinal (positivo se dataA > dataB, negativo se dataA < dataB)
  return dataB.difference(dataA).inDays;
}

double? countProgressBar(
  int? totalDias,
  int? diasRestantes,
) {
  if (totalDias == null || totalDias <= 0) return 0.0;
  final diasUsados = (totalDias - (diasRestantes ?? 0)).clamp(0, totalDias);
  return diasUsados / totalDias;
}

double? sizeFileInMB(FFUploadedFile? arquivo) {
  // retorna null se não houver arquivo ou bytes
  if (arquivo?.bytes == null) return null;

  // tamanho em bytes
  final int lengthInBytes = arquivo!.bytes!.length;

  // converte para MB
  final double mb = lengthInBytes / (1024 * 1024);

  // arredonda para 3 casas decimais e retorna como double
  return double.parse(mb.toStringAsFixed(3));
}
