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

//import '/actions/actions.dart' as action_blocks;
//import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';

//import 'package:flutter_iconpicker/IconPicker/icons.dart';

import 'index.dart'; // Imports other custom actions

// Import do Icon Picker
//import 'package:flutter_iconpicker/flutter_iconpicker.dart';
//import 'package:flutter_iconpicker/Models/configuration.dart';

Future<String?> pickerIcon(BuildContext context) async {
  return '';
}

/*
final Map<String, IconPickerIcon> allIcons = {
  "kuniE900": IconPickerIcon(
    data: FFIcons.kuniE900,
    name: "kuniE900",
    pack: IconPack.custom,
  ),
  "kuniE901": IconPickerIcon(
    data: FFIcons.kuniE901,
    name: "kuniE901",
    pack: IconPack.custom,
  ),
  "kuniE902": IconPickerIcon(
    data: FFIcons.kuniE902,
    name: "kuniE902",
    pack: IconPack.custom,
  ),
  "kuniE903": IconPickerIcon(
    data: FFIcons.kuniE903,
    name: "kuniE903",
    pack: IconPack.custom,
  ),
  "kuniE904": IconPickerIcon(
    data: FFIcons.kuniE904,
    name: "kuniE904",
    pack: IconPack.custom,
  ),
  "kuniE905": IconPickerIcon(
    data: FFIcons.kuniE905,
    name: "kuniE905",
    pack: IconPack.custom,
  ),
  "kuniE906": IconPickerIcon(
    data: FFIcons.kuniE906,
    name: "kuniE906",
    pack: IconPack.custom,
  ),
  "kuniE907": IconPickerIcon(
    data: FFIcons.kuniE907,
    name: "kuniE907",
    pack: IconPack.custom,
  ),
  "kuniE908": IconPickerIcon(
    data: FFIcons.kuniE908,
    name: "kuniE908",
    pack: IconPack.custom,
  ),
  "kuniE909": IconPickerIcon(
    data: FFIcons.kuniE909,
    name: "kuniE909",
    pack: IconPack.custom,
  ),
  "kuniE90B": IconPickerIcon(
    data: FFIcons.kuniE90B,
    name: "kuniE90B",
    pack: IconPack.custom,
  ),
  "kuniE90A": IconPickerIcon(
    data: FFIcons.kuniE90A,
    name: "kuniE90A",
    pack: IconPack.custom,
  ),
  "kuniE90C": IconPickerIcon(
    data: FFIcons.kuniE90C,
    name: "kuniE90C",
    pack: IconPack.custom,
  ),
  "kuniE90D": IconPickerIcon(
    data: FFIcons.kuniE90D,
    name: "kuniE90D",
    pack: IconPack.custom,
  ),
  "kuniE90E": IconPickerIcon(
    data: FFIcons.kuniE90E,
    name: "kuniE90E",
    pack: IconPack.custom,
  ),
  "kuniE90F": IconPickerIcon(
    data: FFIcons.kuniE90F,
    name: "kuniE90F",
    pack: IconPack.custom,
  ),
  "kuniE910": IconPickerIcon(
    data: FFIcons.kuniE910,
    name: "kuniE910",
    pack: IconPack.custom,
  ),
  "kuniE911": IconPickerIcon(
    data: FFIcons.kuniE911,
    name: "kuniE911",
    pack: IconPack.custom,
  ),
  "kuniE912": IconPickerIcon(
    data: FFIcons.kuniE912,
    name: "kuniE912",
    pack: IconPack.custom,
  ),
  "kuniE913": IconPickerIcon(
    data: FFIcons.kuniE913,
    name: "kuniE913",
    pack: IconPack.custom,
  ),
  "kuniE914": IconPickerIcon(
    data: FFIcons.kuniE914,
    name: "kuniE914",
    pack: IconPack.custom,
  ),
  "kuniE915": IconPickerIcon(
    data: FFIcons.kuniE915,
    name: "kuniE915",
    pack: IconPack.custom,
  ),
  "kuniE916": IconPickerIcon(
    data: FFIcons.kuniE916,
    name: "kuniE916",
    pack: IconPack.custom,
  ),
  "kuniE917": IconPickerIcon(
    data: FFIcons.kuniE917,
    name: "kuniE917",
    pack: IconPack.custom,
  ),
  "kuniE918": IconPickerIcon(
    data: FFIcons.kuniE918,
    name: "kuniE918",
    pack: IconPack.custom,
  ),
  "kuniE919": IconPickerIcon(
    data: FFIcons.kuniE919,
    name: "kuniE919",
    pack: IconPack.custom,
  ),
  "kuniE91A": IconPickerIcon(
    data: FFIcons.kuniE91A,
    name: "kuniE91A",
    pack: IconPack.custom,
  ),
  "kuniE91B": IconPickerIcon(
    data: FFIcons.kuniE91B,
    name: "kuniE91B",
    pack: IconPack.custom,
  ),
  "kuniE91C": IconPickerIcon(
    data: FFIcons.kuniE91C,
    name: "kuniE91C",
    pack: IconPack.custom,
  ),
  "kuniE91D": IconPickerIcon(
    data: FFIcons.kuniE91D,
    name: "kuniE91D",
    pack: IconPack.custom,
  ),
  "kuniE91E": IconPickerIcon(
    data: FFIcons.kuniE91E,
    name: "kuniE91E",
    pack: IconPack.custom,
  ),
  "kuniE91F": IconPickerIcon(
    data: FFIcons.kuniE91F,
    name: "kuniE91F",
    pack: IconPack.custom,
  ),
  "kuniE920": IconPickerIcon(
    data: FFIcons.kuniE920,
    name: "kuniE920",
    pack: IconPack.custom,
  ),
  "kuniE921": IconPickerIcon(
    data: FFIcons.kuniE921,
    name: "kuniE921",
    pack: IconPack.custom,
  ),
  "kuniE922": IconPickerIcon(
    data: FFIcons.kuniE922,
    name: "kuniE922",
    pack: IconPack.custom,
  ),
  "kuniE923": IconPickerIcon(
    data: FFIcons.kuniE923,
    name: "kuniE923",
    pack: IconPack.custom,
  ),
  "kuniE924": IconPickerIcon(
    data: FFIcons.kuniE924,
    name: "kuniE924",
    pack: IconPack.custom,
  ),
  "kuniE925": IconPickerIcon(
    data: FFIcons.kuniE925,
    name: "kuniE925",
    pack: IconPack.custom,
  ),
  "kuniE926": IconPickerIcon(
    data: FFIcons.kuniE926,
    name: "kuniE926",
    pack: IconPack.custom,
  ),
  "kuniE927": IconPickerIcon(
    data: FFIcons.kuniE927,
    name: "kuniE927",
    pack: IconPack.custom,
  ),
  "kuniE928": IconPickerIcon(
    data: FFIcons.kuniE928,
    name: "kuniE928",
    pack: IconPack.custom,
  ),
  "kuniE929": IconPickerIcon(
    data: FFIcons.kuniE929,
    name: "kuniE929",
    pack: IconPack.custom,
  ),
  "kuniE92A": IconPickerIcon(
    data: FFIcons.kuniE92A,
    name: "kuniE92A",
    pack: IconPack.custom,
  ),
  "kuniE92B": IconPickerIcon(
    data: FFIcons.kuniE92B,
    name: "kuniE92B",
    pack: IconPack.custom,
  ),
  "kuniE92C": IconPickerIcon(
    data: FFIcons.kuniE92C,
    name: "kuniE92C",
    pack: IconPack.custom,
  ),
  "kuniE92D": IconPickerIcon(
    data: FFIcons.kuniE92D,
    name: "kuniE92D",
    pack: IconPack.custom,
  ),
  "kuniE92E": IconPickerIcon(
    data: FFIcons.kuniE92E,
    name: "kuniE92E",
    pack: IconPack.custom,
  ),
  "kuniE92F": IconPickerIcon(
    data: FFIcons.kuniE92F,
    name: "kuniE92F",
    pack: IconPack.custom,
  ),
  "kuniE930": IconPickerIcon(
    data: FFIcons.kuniE930,
    name: "kuniE930",
    pack: IconPack.custom,
  ),
  "kuniE931": IconPickerIcon(
    data: FFIcons.kuniE931,
    name: "kuniE931",
    pack: IconPack.custom,
  ),
  "kuniE932": IconPickerIcon(
    data: FFIcons.kuniE932,
    name: "kuniE932",
    pack: IconPack.custom,
  ),
  "kuniE933": IconPickerIcon(
    data: FFIcons.kuniE933,
    name: "kuniE933",
    pack: IconPack.custom,
  ),
  "kuniE934": IconPickerIcon(
    data: FFIcons.kuniE934,
    name: "kuniE934",
    pack: IconPack.custom,
  ),
  "kuniE935": IconPickerIcon(
    data: FFIcons.kuniE935,
    name: "kuniE935",
    pack: IconPack.custom,
  ),
  "kuniE936": IconPickerIcon(
    data: FFIcons.kuniE936,
    name: "kuniE936",
    pack: IconPack.custom,
  ),
  "kuniE937": IconPickerIcon(
    data: FFIcons.kuniE937,
    name: "kuniE937",
    pack: IconPack.custom,
  ),
  "kuniE938": IconPickerIcon(
    data: FFIcons.kuniE938,
    name: "kuniE938",
    pack: IconPack.custom,
  ),
  "kuniE939": IconPickerIcon(
    data: FFIcons.kuniE939,
    name: "kuniE939",
    pack: IconPack.custom,
  ),
  "kuniE93A": IconPickerIcon(
    data: FFIcons.kuniE93A,
    name: "kuniE93A",
    pack: IconPack.custom,
  ),
  "kuniE93B": IconPickerIcon(
    data: FFIcons.kuniE93B,
    name: "kuniE93B",
    pack: IconPack.custom,
  ),
  "kuniE93C": IconPickerIcon(
    data: FFIcons.kuniE93C,
    name: "kuniE93C",
    pack: IconPack.custom,
  ),
  "kuniE93D": IconPickerIcon(
    data: FFIcons.kuniE93D,
    name: "kuniE93D",
    pack: IconPack.custom,
  ),
  "kuniE93E": IconPickerIcon(
    data: FFIcons.kuniE93E,
    name: "kuniE93E",
    pack: IconPack.custom,
  ),
  "kuniE93F": IconPickerIcon(
    data: FFIcons.kuniE93F,
    name: "kuniE93F",
    pack: IconPack.custom,
  ),
  "kuniE940": IconPickerIcon(
    data: FFIcons.kuniE940,
    name: "kuniE940",
    pack: IconPack.custom,
  ),
  "kuniE941": IconPickerIcon(
    data: FFIcons.kuniE941,
    name: "kuniE941",
    pack: IconPack.custom,
  ),
  "kuniE942": IconPickerIcon(
    data: FFIcons.kuniE942,
    name: "kuniE942",
    pack: IconPack.custom,
  ),
  "kuniE943": IconPickerIcon(
    data: FFIcons.kuniE943,
    name: "kuniE943",
    pack: IconPack.custom,
  ),
  "kuniE944": IconPickerIcon(
    data: FFIcons.kuniE944,
    name: "kuniE944",
    pack: IconPack.custom,
  ),
  "kuniE945": IconPickerIcon(
    data: FFIcons.kuniE945,
    name: "kuniE945",
    pack: IconPack.custom,
  ),
  "kuniE946": IconPickerIcon(
    data: FFIcons.kuniE946,
    name: "kuniE946",
    pack: IconPack.custom,
  ),
  "kuniE947": IconPickerIcon(
    data: FFIcons.kuniE947,
    name: "kuniE947",
    pack: IconPack.custom,
  ),
  "kuniE948": IconPickerIcon(
    data: FFIcons.kuniE948,
    name: "kuniE948",
    pack: IconPack.custom,
  ),
  "kuniE949": IconPickerIcon(
    data: FFIcons.kuniE949,
    name: "kuniE949",
    pack: IconPack.custom,
  ),
  "kuniE94A": IconPickerIcon(
    data: FFIcons.kuniE94A,
    name: "kuniE94A",
    pack: IconPack.custom,
  ),
  "kuniE94B": IconPickerIcon(
    data: FFIcons.kuniE94B,
    name: "kuniE94B",
    pack: IconPack.custom,
  ),
  "kuniE94C": IconPickerIcon(
    data: FFIcons.kuniE94C,
    name: "kuniE94C",
    pack: IconPack.custom,
  ),
  "kuniE94D": IconPickerIcon(
    data: FFIcons.kuniE94D,
    name: "kuniE94D",
    pack: IconPack.custom,
  ),
  "kuniE94E": IconPickerIcon(
    data: FFIcons.kuniE94E,
    name: "kuniE94E",
    pack: IconPack.custom,
  ),
  "kuniE94F": IconPickerIcon(
    data: FFIcons.kuniE94F,
    name: "kuniE94F",
    pack: IconPack.custom,
  ),
  "kuniE950": IconPickerIcon(
    data: FFIcons.kuniE950,
    name: "kuniE950",
    pack: IconPack.custom,
  ),
  "kuniE951": IconPickerIcon(
    data: FFIcons.kuniE951,
    name: "kuniE951",
    pack: IconPack.custom,
  ),
  "kuniE952": IconPickerIcon(
    data: FFIcons.kuniE952,
    name: "kuniE952",
    pack: IconPack.custom,
  ),
  "kuniE953": IconPickerIcon(
    data: FFIcons.kuniE953,
    name: "kuniE953",
    pack: IconPack.custom,
  ),
  "kuniE954": IconPickerIcon(
    data: FFIcons.kuniE954,
    name: "kuniE954",
    pack: IconPack.custom,
  ),
  "kuniE955": IconPickerIcon(
    data: FFIcons.kuniE955,
    name: "kuniE955",
    pack: IconPack.custom,
  ),
  "kuniE956": IconPickerIcon(
    data: FFIcons.kuniE956,
    name: "kuniE956",
    pack: IconPack.custom,
  ),
  "kuniE957": IconPickerIcon(
    data: FFIcons.kuniE957,
    name: "kuniE957",
    pack: IconPack.custom,
  ),
  "kuniE958": IconPickerIcon(
    data: FFIcons.kuniE958,
    name: "kuniE958",
    pack: IconPack.custom,
  ),
  "kuniE959": IconPickerIcon(
    data: FFIcons.kuniE959,
    name: "kuniE959",
    pack: IconPack.custom,
  ),
  "kuniE95A": IconPickerIcon(
    data: FFIcons.kuniE95A,
    name: "kuniE95A",
    pack: IconPack.custom,
  ),
  "kuniE95B": IconPickerIcon(
    data: FFIcons.kuniE95B,
    name: "kuniE95B",
    pack: IconPack.custom,
  ),
  "kuniE95C": IconPickerIcon(
    data: FFIcons.kuniE95C,
    name: "kuniE95C",
    pack: IconPack.custom,
  ),
  "kuniE95D": IconPickerIcon(
    data: FFIcons.kuniE95D,
    name: "kuniE95D",
    pack: IconPack.custom,
  ),
  "kuniE95E": IconPickerIcon(
    data: FFIcons.kuniE95E,
    name: "kuniE95E",
    pack: IconPack.custom,
  ),
  "kuniE95F": IconPickerIcon(
    data: FFIcons.kuniE95F,
    name: "kuniE95F",
    pack: IconPack.custom,
  ),
  "kuniE960": IconPickerIcon(
    data: FFIcons.kuniE960,
    name: "kuniE960",
    pack: IconPack.custom,
  ),
  "kuniE961": IconPickerIcon(
    data: FFIcons.kuniE961,
    name: "kuniE961",
    pack: IconPack.custom,
  ),
  "kuniE962": IconPickerIcon(
    data: FFIcons.kuniE962,
    name: "kuniE962",
    pack: IconPack.custom,
  ),
  "kuniE963": IconPickerIcon(
    data: FFIcons.kuniE963,
    name: "kuniE963",
    pack: IconPack.custom,
  ),
  "kuniE964": IconPickerIcon(
    data: FFIcons.kuniE964,
    name: "kuniE964",
    pack: IconPack.custom,
  ),
  "kuniE965": IconPickerIcon(
    data: FFIcons.kuniE965,
    name: "kuniE965",
    pack: IconPack.custom,
  ),
  "kuniE966": IconPickerIcon(
    data: FFIcons.kuniE966,
    name: "kuniE966",
    pack: IconPack.custom,
  ),
  "kuniE967": IconPickerIcon(
    data: FFIcons.kuniE967,
    name: "kuniE967",
    pack: IconPack.custom,
  ),
  "kuniE968": IconPickerIcon(
    data: FFIcons.kuniE968,
    name: "kuniE968",
    pack: IconPack.custom,
  ),
  "kuniE969": IconPickerIcon(
    data: FFIcons.kuniE969,
    name: "kuniE969",
    pack: IconPack.custom,
  ),
  "kuniE96A": IconPickerIcon(
    data: FFIcons.kuniE96A,
    name: "kuniE96A",
    pack: IconPack.custom,
  ),
  "kuniE96B": IconPickerIcon(
    data: FFIcons.kuniE96B,
    name: "kuniE96B",
    pack: IconPack.custom,
  ),
  "kuniE96C": IconPickerIcon(
    data: FFIcons.kuniE96C,
    name: "kuniE96C",
    pack: IconPack.custom,
  ),
  "kuniE96D": IconPickerIcon(
    data: FFIcons.kuniE96D,
    name: "kuniE96D",
    pack: IconPack.custom,
  ),
  "kuniE96E": IconPickerIcon(
    data: FFIcons.kuniE96E,
    name: "kuniE96E",
    pack: IconPack.custom,
  ),
  "kuniE96F": IconPickerIcon(
    data: FFIcons.kuniE96F,
    name: "kuniE96F",
    pack: IconPack.custom,
  ),
  "kuniE970": IconPickerIcon(
    data: FFIcons.kuniE970,
    name: "kuniE970",
    pack: IconPack.custom,
  ),
  "kuniE971": IconPickerIcon(
    data: FFIcons.kuniE971,
    name: "kuniE971",
    pack: IconPack.custom,
  ),
  "kuniE972": IconPickerIcon(
    data: FFIcons.kuniE972,
    name: "kuniE972",
    pack: IconPack.custom,
  ),
  "kuniE973": IconPickerIcon(
    data: FFIcons.kuniE973,
    name: "kuniE973",
    pack: IconPack.custom,
  ),
  "kuniE974": IconPickerIcon(
    data: FFIcons.kuniE974,
    name: "kuniE974",
    pack: IconPack.custom,
  ),
  "kuniE975": IconPickerIcon(
    data: FFIcons.kuniE975,
    name: "kuniE975",
    pack: IconPack.custom,
  ),
  "kuniE976": IconPickerIcon(
    data: FFIcons.kuniE976,
    name: "kuniE976",
    pack: IconPack.custom,
  ),
  "kuniE977": IconPickerIcon(
    data: FFIcons.kuniE977,
    name: "kuniE977",
    pack: IconPack.custom,
  ),
  "kuniE978": IconPickerIcon(
    data: FFIcons.kuniE978,
    name: "kuniE978",
    pack: IconPack.custom,
  ),
  "kuniE979": IconPickerIcon(
    data: FFIcons.kuniE979,
    name: "kuniE979",
    pack: IconPack.custom,
  ),
  "kuniE97A": IconPickerIcon(
    data: FFIcons.kuniE97A,
    name: "kuniE97A",
    pack: IconPack.custom,
  ),
  "kuniE97B": IconPickerIcon(
    data: FFIcons.kuniE97B,
    name: "kuniE97B",
    pack: IconPack.custom,
  ),
  "kuniE97C": IconPickerIcon(
    data: FFIcons.kuniE97C,
    name: "kuniE97C",
    pack: IconPack.custom,
  ),
  "kuniE97D": IconPickerIcon(
    data: FFIcons.kuniE97D,
    name: "kuniE97D",
    pack: IconPack.custom,
  ),
  "kuniE97E": IconPickerIcon(
    data: FFIcons.kuniE97E,
    name: "kuniE97E",
    pack: IconPack.custom,
  ),
  "kuniE97F": IconPickerIcon(
    data: FFIcons.kuniE97F,
    name: "kuniE97F",
    pack: IconPack.custom,
  ),
  "kuniE980": IconPickerIcon(
    data: FFIcons.kuniE980,
    name: "kuniE980",
    pack: IconPack.custom,
  ),
  "kuniE981": IconPickerIcon(
    data: FFIcons.kuniE981,
    name: "kuniE981",
    pack: IconPack.custom,
  ),
  "kuniE982": IconPickerIcon(
    data: FFIcons.kuniE982,
    name: "kuniE982",
    pack: IconPack.custom,
  ),
  "kuniE983": IconPickerIcon(
    data: FFIcons.kuniE983,
    name: "kuniE983",
    pack: IconPack.custom,
  ),
  "kuniE984": IconPickerIcon(
    data: FFIcons.kuniE984,
    name: "kuniE984",
    pack: IconPack.custom,
  ),
  "kuniE985": IconPickerIcon(
    data: FFIcons.kuniE985,
    name: "kuniE985",
    pack: IconPack.custom,
  ),
  "kuniE986": IconPickerIcon(
    data: FFIcons.kuniE986,
    name: "kuniE986",
    pack: IconPack.custom,
  ),
  "kuniE987": IconPickerIcon(
    data: FFIcons.kuniE987,
    name: "kuniE987",
    pack: IconPack.custom,
  ),
  "kuniE988": IconPickerIcon(
    data: FFIcons.kuniE988,
    name: "kuniE988",
    pack: IconPack.custom,
  ),
  "kuniE989": IconPickerIcon(
    data: FFIcons.kuniE989,
    name: "kuniE989",
    pack: IconPack.custom,
  ),
  "kuniE98A": IconPickerIcon(
    data: FFIcons.kuniE98A,
    name: "kuniE98A",
    pack: IconPack.custom,
  ),
  "kuniE98B": IconPickerIcon(
    data: FFIcons.kuniE98B,
    name: "kuniE98B",
    pack: IconPack.custom,
  ),
  "kuniE98C": IconPickerIcon(
    data: FFIcons.kuniE98C,
    name: "kuniE98C",
    pack: IconPack.custom,
  ),
  "kuniE98D": IconPickerIcon(
    data: FFIcons.kuniE98D,
    name: "kuniE98D",
    pack: IconPack.custom,
  ),
  "kuniE98E": IconPickerIcon(
    data: FFIcons.kuniE98E,
    name: "kuniE98E",
    pack: IconPack.custom,
  ),
  "kuniE98F": IconPickerIcon(
    data: FFIcons.kuniE98F,
    name: "kuniE98F",
    pack: IconPack.custom,
  ),
  "kuniE990": IconPickerIcon(
    data: FFIcons.kuniE990,
    name: "kuniE990",
    pack: IconPack.custom,
  ),
  "kuniE991": IconPickerIcon(
    data: FFIcons.kuniE991,
    name: "kuniE991",
    pack: IconPack.custom,
  ),
  "kuniE992": IconPickerIcon(
    data: FFIcons.kuniE992,
    name: "kuniE992",
    pack: IconPack.custom,
  ),
  "kuniE993": IconPickerIcon(
    data: FFIcons.kuniE993,
    name: "kuniE993",
    pack: IconPack.custom,
  ),
  "kuniE994": IconPickerIcon(
    data: FFIcons.kuniE994,
    name: "kuniE994",
    pack: IconPack.custom,
  ),
  "kuniE995": IconPickerIcon(
    data: FFIcons.kuniE995,
    name: "kuniE995",
    pack: IconPack.custom,
  ),
  "kuniE996": IconPickerIcon(
    data: FFIcons.kuniE996,
    name: "kuniE996",
    pack: IconPack.custom,
  ),
  "kuniE997": IconPickerIcon(
    data: FFIcons.kuniE997,
    name: "kuniE997",
    pack: IconPack.custom,
  ),
  "kuniE998": IconPickerIcon(
    data: FFIcons.kuniE998,
    name: "kuniE998",
    pack: IconPack.custom,
  ),
  "kuniE999": IconPickerIcon(
    data: FFIcons.kuniE999,
    name: "kuniE999",
    pack: IconPack.custom,
  ),
  "kuniE99A": IconPickerIcon(
    data: FFIcons.kuniE99A,
    name: "kuniE99A",
    pack: IconPack.custom,
  ),
  "kuniE99B": IconPickerIcon(
    data: FFIcons.kuniE99B,
    name: "kuniE99B",
    pack: IconPack.custom,
  ),
  "kuniE99C": IconPickerIcon(
    data: FFIcons.kuniE99C,
    name: "kuniE99C",
    pack: IconPack.custom,
  ),
  "kuniE99D": IconPickerIcon(
    data: FFIcons.kuniE99D,
    name: "kuniE99D",
    pack: IconPack.custom,
  ),
  "kuniE99E": IconPickerIcon(
    data: FFIcons.kuniE99E,
    name: "kuniE99E",
    pack: IconPack.custom,
  ),
  "kuniE99F": IconPickerIcon(
    data: FFIcons.kuniE99F,
    name: "kuniE99F",
    pack: IconPack.custom,
  ),
  "kuniE9A0": IconPickerIcon(
    data: FFIcons.kuniE9A0,
    name: "kuniE9A0",
    pack: IconPack.custom,
  ),
  "kuniE9A1": IconPickerIcon(
    data: FFIcons.kuniE9A1,
    name: "kuniE9A1",
    pack: IconPack.custom,
  ),
  "kuniE9A2": IconPickerIcon(
    data: FFIcons.kuniE9A2,
    name: "kuniE9A2",
    pack: IconPack.custom,
  ),
  "kuniE9A3": IconPickerIcon(
    data: FFIcons.kuniE9A3,
    name: "kuniE9A3",
    pack: IconPack.custom,
  ),
  "kuniE9A4": IconPickerIcon(
    data: FFIcons.kuniE9A4,
    name: "kuniE9A4",
    pack: IconPack.custom,
  ),
  "kuniE9A5": IconPickerIcon(
    data: FFIcons.kuniE9A5,
    name: "kuniE9A5",
    pack: IconPack.custom,
  ),
  "kuniE9A6": IconPickerIcon(
    data: FFIcons.kuniE9A6,
    name: "kuniE9A6",
    pack: IconPack.custom,
  ),
  "kuniE9A7": IconPickerIcon(
    data: FFIcons.kuniE9A7,
    name: "kuniE9A7",
    pack: IconPack.custom,
  ),
  "kuniE9A8": IconPickerIcon(
    data: FFIcons.kuniE9A8,
    name: "kuniE9A8",
    pack: IconPack.custom,
  ),
  "kuniE9A9": IconPickerIcon(
    data: FFIcons.kuniE9A9,
    name: "kuniE9A9",
    pack: IconPack.custom,
  ),
  "kuniE9AA": IconPickerIcon(
    data: FFIcons.kuniE9AA,
    name: "kuniE9AA",
    pack: IconPack.custom,
  ),
  "kuniE9AB": IconPickerIcon(
    data: FFIcons.kuniE9AB,
    name: "kuniE9AB",
    pack: IconPack.custom,
  ),
  "kuniE9AC": IconPickerIcon(
    data: FFIcons.kuniE9AC,
    name: "kuniE9AC",
    pack: IconPack.custom,
  ),
  "kuniE9AD": IconPickerIcon(
    data: FFIcons.kuniE9AD,
    name: "kuniE9AD",
    pack: IconPack.custom,
  ),
  "kuniE9AE": IconPickerIcon(
    data: FFIcons.kuniE9AE,
    name: "kuniE9AE",
    pack: IconPack.custom,
  ),
  "kuniE9AF": IconPickerIcon(
    data: FFIcons.kuniE9AF,
    name: "kuniE9AF",
    pack: IconPack.custom,
  ),
  "kuniE9B0": IconPickerIcon(
    data: FFIcons.kuniE9B0,
    name: "kuniE9B0",
    pack: IconPack.custom,
  ),
  "kuniE9B1": IconPickerIcon(
    data: FFIcons.kuniE9B1,
    name: "kuniE9B1",
    pack: IconPack.custom,
  ),
  "kuniE9B2": IconPickerIcon(
    data: FFIcons.kuniE9B2,
    name: "kuniE9B2",
    pack: IconPack.custom,
  ),
  "kuniE9B3": IconPickerIcon(
    data: FFIcons.kuniE9B3,
    name: "kuniE9B3",
    pack: IconPack.custom,
  ),
  "kuniE9B4": IconPickerIcon(
    data: FFIcons.kuniE9B4,
    name: "kuniE9B4",
    pack: IconPack.custom,
  ),
  "kuniE9B5": IconPickerIcon(
    data: FFIcons.kuniE9B5,
    name: "kuniE9B5",
    pack: IconPack.custom,
  ),
  "kuniE9B6": IconPickerIcon(
    data: FFIcons.kuniE9B6,
    name: "kuniE9B6",
    pack: IconPack.custom,
  ),
  "kuniE9B7": IconPickerIcon(
    data: FFIcons.kuniE9B7,
    name: "kuniE9B7",
    pack: IconPack.custom,
  ),
  "kuniE9B8": IconPickerIcon(
    data: FFIcons.kuniE9B8,
    name: "kuniE9B8",
    pack: IconPack.custom,
  ),
  "kuniE9B9": IconPickerIcon(
    data: FFIcons.kuniE9B9,
    name: "kuniE9B9",
    pack: IconPack.custom,
  ),
  "kuniE9BA": IconPickerIcon(
    data: FFIcons.kuniE9BA,
    name: "kuniE9BA",
    pack: IconPack.custom,
  ),
  "kuniE9BB": IconPickerIcon(
    data: FFIcons.kuniE9BB,
    name: "kuniE9BB",
    pack: IconPack.custom,
  ),
  "kuniE9BC": IconPickerIcon(
    data: FFIcons.kuniE9BC,
    name: "kuniE9BC",
    pack: IconPack.custom,
  ),
  "kuniE9BD": IconPickerIcon(
    data: FFIcons.kuniE9BD,
    name: "kuniE9BD",
    pack: IconPack.custom,
  ),
  "kuniE9BE": IconPickerIcon(
    data: FFIcons.kuniE9BE,
    name: "kuniE9BE",
    pack: IconPack.custom,
  ),
  "kuniE9BF": IconPickerIcon(
    data: FFIcons.kuniE9BF,
    name: "kuniE9BF",
    pack: IconPack.custom,
  ),
  "kuniE9C0": IconPickerIcon(
    data: FFIcons.kuniE9C0,
    name: "kuniE9C0",
    pack: IconPack.custom,
  ),
  "kuniE9C1": IconPickerIcon(
    data: FFIcons.kuniE9C1,
    name: "kuniE9C1",
    pack: IconPack.custom,
  ),
  "kuniE9C2": IconPickerIcon(
    data: FFIcons.kuniE9C2,
    name: "kuniE9C2",
    pack: IconPack.custom,
  ),
  "kuniE9C3": IconPickerIcon(
    data: FFIcons.kuniE9C3,
    name: "kuniE9C3",
    pack: IconPack.custom,
  ),
  "kuniE9C4": IconPickerIcon(
    data: FFIcons.kuniE9C4,
    name: "kuniE9C4",
    pack: IconPack.custom,
  ),
  "kuniE9C5": IconPickerIcon(
    data: FFIcons.kuniE9C5,
    name: "kuniE9C5",
    pack: IconPack.custom,
  ),
  "kuniE9C6": IconPickerIcon(
    data: FFIcons.kuniE9C6,
    name: "kuniE9C6",
    pack: IconPack.custom,
  ),
  "kuniE9C7": IconPickerIcon(
    data: FFIcons.kuniE9C7,
    name: "kuniE9C7",
    pack: IconPack.custom,
  ),
  "kuniE9C8": IconPickerIcon(
    data: FFIcons.kuniE9C8,
    name: "kuniE9C8",
    pack: IconPack.custom,
  ),
  "kuniE9C9": IconPickerIcon(
    data: FFIcons.kuniE9C9,
    name: "kuniE9C9",
    pack: IconPack.custom,
  ),
  "kuniE9CA": IconPickerIcon(
    data: FFIcons.kuniE9CA,
    name: "kuniE9CA",
    pack: IconPack.custom,
  ),
  "kuniE9CB": IconPickerIcon(
    data: FFIcons.kuniE9CB,
    name: "kuniE9CB",
    pack: IconPack.custom,
  ),
  "kuniE9CC": IconPickerIcon(
    data: FFIcons.kuniE9CC,
    name: "kuniE9CC",
    pack: IconPack.custom,
  ),
  "kuniE9CD": IconPickerIcon(
    data: FFIcons.kuniE9CD,
    name: "kuniE9CD",
    pack: IconPack.custom,
  ),
  "kuniE9CE": IconPickerIcon(
    data: FFIcons.kuniE9CE,
    name: "kuniE9CE",
    pack: IconPack.custom,
  ),
  "kuniE9CF": IconPickerIcon(
    data: FFIcons.kuniE9CF,
    name: "kuniE9CF",
    pack: IconPack.custom,
  ),
  "kuniE9D0": IconPickerIcon(
    data: FFIcons.kuniE9D0,
    name: "kuniE9D0",
    pack: IconPack.custom,
  ),
  "kuniE9D1": IconPickerIcon(
    data: FFIcons.kuniE9D1,
    name: "kuniE9D1",
    pack: IconPack.custom,
  ),
  "kuniE9D2": IconPickerIcon(
    data: FFIcons.kuniE9D2,
    name: "kuniE9D2",
    pack: IconPack.custom,
  ),
  "kuniE9D3": IconPickerIcon(
    data: FFIcons.kuniE9D3,
    name: "kuniE9D3",
    pack: IconPack.custom,
  ),
  "kuniE9D4": IconPickerIcon(
    data: FFIcons.kuniE9D4,
    name: "kuniE9D4",
    pack: IconPack.custom,
  ),
  "kuniE9D5": IconPickerIcon(
    data: FFIcons.kuniE9D5,
    name: "kuniE9D5",
    pack: IconPack.custom,
  ),
  "kuniE9D6": IconPickerIcon(
    data: FFIcons.kuniE9D6,
    name: "kuniE9D6",
    pack: IconPack.custom,
  ),
  "kuniE9D7": IconPickerIcon(
    data: FFIcons.kuniE9D7,
    name: "kuniE9D7",
    pack: IconPack.custom,
  ),
  "kuniE9D8": IconPickerIcon(
    data: FFIcons.kuniE9D8,
    name: "kuniE9D8",
    pack: IconPack.custom,
  ),
  "kuniE9D9": IconPickerIcon(
    data: FFIcons.kuniE9D9,
    name: "kuniE9D9",
    pack: IconPack.custom,
  ),
  "kuniE9DA": IconPickerIcon(
    data: FFIcons.kuniE9DA,
    name: "kuniE9DA",
    pack: IconPack.custom,
  ),
  "kuniE9DB": IconPickerIcon(
    data: FFIcons.kuniE9DB,
    name: "kuniE9DB",
    pack: IconPack.custom,
  ),
  "kuniE9DC": IconPickerIcon(
    data: FFIcons.kuniE9DC,
    name: "kuniE9DC",
    pack: IconPack.custom,
  ),
  "kuniE9DD": IconPickerIcon(
    data: FFIcons.kuniE9DD,
    name: "kuniE9DD",
    pack: IconPack.custom,
  ),
  "kuniE9DE": IconPickerIcon(
    data: FFIcons.kuniE9DE,
    name: "kuniE9DE",
    pack: IconPack.custom,
  ),
  "kuniE9DF": IconPickerIcon(
    data: FFIcons.kuniE9DF,
    name: "kuniE9DF",
    pack: IconPack.custom,
  ),
  "kuniE9E0": IconPickerIcon(
    data: FFIcons.kuniE9E0,
    name: "kuniE9E0",
    pack: IconPack.custom,
  ),
  "kuniE9E1": IconPickerIcon(
    data: FFIcons.kuniE9E1,
    name: "kuniE9E1",
    pack: IconPack.custom,
  ),
  "kuniE9E2": IconPickerIcon(
    data: FFIcons.kuniE9E2,
    name: "kuniE9E2",
    pack: IconPack.custom,
  ),
  "kuniE9E3": IconPickerIcon(
    data: FFIcons.kuniE9E3,
    name: "kuniE9E3",
    pack: IconPack.custom,
  ),
  "kuniE9E4": IconPickerIcon(
    data: FFIcons.kuniE9E4,
    name: "kuniE9E4",
    pack: IconPack.custom,
  ),
  "kuniE9E5": IconPickerIcon(
    data: FFIcons.kuniE9E5,
    name: "kuniE9E5",
    pack: IconPack.custom,
  ),
  "kuniE9E6": IconPickerIcon(
    data: FFIcons.kuniE9E6,
    name: "kuniE9E6",
    pack: IconPack.custom,
  ),
  "kuniE9E7": IconPickerIcon(
    data: FFIcons.kuniE9E7,
    name: "kuniE9E7",
    pack: IconPack.custom,
  ),
  "kuniE9E8": IconPickerIcon(
    data: FFIcons.kuniE9E8,
    name: "kuniE9E8",
    pack: IconPack.custom,
  ),
  "kuniE9E9": IconPickerIcon(
    data: FFIcons.kuniE9E9,
    name: "kuniE9E9",
    pack: IconPack.custom,
  ),
  "kuniE9EA": IconPickerIcon(
    data: FFIcons.kuniE9EA,
    name: "kuniE9EA",
    pack: IconPack.custom,
  ),
  "kuniE9EB": IconPickerIcon(
    data: FFIcons.kuniE9EB,
    name: "kuniE9EB",
    pack: IconPack.custom,
  ),
  "kuniE9EC": IconPickerIcon(
    data: FFIcons.kuniE9EC,
    name: "kuniE9EC",
    pack: IconPack.custom,
  ),
  "kuniE9ED": IconPickerIcon(
    data: FFIcons.kuniE9ED,
    name: "kuniE9ED",
    pack: IconPack.custom,
  ),
  "kuniE9EE": IconPickerIcon(
    data: FFIcons.kuniE9EE,
    name: "kuniE9EE",
    pack: IconPack.custom,
  ),
  "kuniE9EF": IconPickerIcon(
    data: FFIcons.kuniE9EF,
    name: "kuniE9EF",
    pack: IconPack.custom,
  ),
  "kuniE9F0": IconPickerIcon(
    data: FFIcons.kuniE9F0,
    name: "kuniE9F0",
    pack: IconPack.custom,
  ),
  "kuniE9F1": IconPickerIcon(
    data: FFIcons.kuniE9F1,
    name: "kuniE9F1",
    pack: IconPack.custom,
  ),
  "kuniE9F2": IconPickerIcon(
    data: FFIcons.kuniE9F2,
    name: "kuniE9F2",
    pack: IconPack.custom,
  ),
  "kuniE9F3": IconPickerIcon(
    data: FFIcons.kuniE9F3,
    name: "kuniE9F3",
    pack: IconPack.custom,
  ),
  "kuniE9F4": IconPickerIcon(
    data: FFIcons.kuniE9F4,
    name: "kuniE9F4",
    pack: IconPack.custom,
  ),
  "kuniE9F5": IconPickerIcon(
    data: FFIcons.kuniE9F5,
    name: "kuniE9F5",
    pack: IconPack.custom,
  ),
  "kuniE9F6": IconPickerIcon(
    data: FFIcons.kuniE9F6,
    name: "kuniE9F6",
    pack: IconPack.custom,
  ),
  "kuniE9F7": IconPickerIcon(
    data: FFIcons.kuniE9F7,
    name: "kuniE9F7",
    pack: IconPack.custom,
  ),
  "kuniE9F8": IconPickerIcon(
    data: FFIcons.kuniE9F8,
    name: "kuniE9F8",
    pack: IconPack.custom,
  ),
  "kuniE9F9": IconPickerIcon(
    data: FFIcons.kuniE9F9,
    name: "kuniE9F9",
    pack: IconPack.custom,
  ),
  "kuniE9FA": IconPickerIcon(
    data: FFIcons.kuniE9FA,
    name: "kuniE9FA",
    pack: IconPack.custom,
  ),
  "kuniE9FB": IconPickerIcon(
    data: FFIcons.kuniE9FB,
    name: "kuniE9FB",
    pack: IconPack.custom,
  ),
  "kuniE9FC": IconPickerIcon(
    data: FFIcons.kuniE9FC,
    name: "kuniE9FC",
    pack: IconPack.custom,
  ),
  "kuniE9FD": IconPickerIcon(
    data: FFIcons.kuniE9FD,
    name: "kuniE9FD",
    pack: IconPack.custom,
  ),
  "kuniE9FE": IconPickerIcon(
    data: FFIcons.kuniE9FE,
    name: "kuniE9FE",
    pack: IconPack.custom,
  ),
  "kuniE9FF": IconPickerIcon(
    data: FFIcons.kuniE9FF,
    name: "kuniE9FF",
    pack: IconPack.custom,
  ),
  "kuniEA00": IconPickerIcon(
    data: FFIcons.kuniEA00,
    name: "kuniEA00",
    pack: IconPack.custom,
  ),
  "kuniEA01": IconPickerIcon(
    data: FFIcons.kuniEA01,
    name: "kuniEA01",
    pack: IconPack.custom,
  ),
  "kuniEA02": IconPickerIcon(
    data: FFIcons.kuniEA02,
    name: "kuniEA02",
    pack: IconPack.custom,
  ),
  "kuniEA03": IconPickerIcon(
    data: FFIcons.kuniEA03,
    name: "kuniEA03",
    pack: IconPack.custom,
  ),
  "kuniEA04": IconPickerIcon(
    data: FFIcons.kuniEA04,
    name: "kuniEA04",
    pack: IconPack.custom,
  ),
  "kuniEA05": IconPickerIcon(
    data: FFIcons.kuniEA05,
    name: "kuniEA05",
    pack: IconPack.custom,
  ),
  "kuniEA06": IconPickerIcon(
    data: FFIcons.kuniEA06,
    name: "kuniEA06",
    pack: IconPack.custom,
  ),
  "kuniEA07": IconPickerIcon(
    data: FFIcons.kuniEA07,
    name: "kuniEA07",
    pack: IconPack.custom,
  ),
  "kuniEA08": IconPickerIcon(
    data: FFIcons.kuniEA08,
    name: "kuniEA08",
    pack: IconPack.custom,
  ),
  "kuniEA09": IconPickerIcon(
    data: FFIcons.kuniEA09,
    name: "kuniEA09",
    pack: IconPack.custom,
  ),
  "kuniEA0A": IconPickerIcon(
    data: FFIcons.kuniEA0A,
    name: "kuniEA0A",
    pack: IconPack.custom,
  ),
  "kuniEA0B": IconPickerIcon(
    data: FFIcons.kuniEA0B,
    name: "kuniEA0B",
    pack: IconPack.custom,
  ),
  "kuniEA0C": IconPickerIcon(
    data: FFIcons.kuniEA0C,
    name: "kuniEA0C",
    pack: IconPack.custom,
  ),
  "kuniEA0D": IconPickerIcon(
    data: FFIcons.kuniEA0D,
    name: "kuniEA0D",
    pack: IconPack.custom,
  ),
  "kuniEA0E": IconPickerIcon(
    data: FFIcons.kuniEA0E,
    name: "kuniEA0E",
    pack: IconPack.custom,
  ),
  "kuniEA0F": IconPickerIcon(
    data: FFIcons.kuniEA0F,
    name: "kuniEA0F",
    pack: IconPack.custom,
  ),
  "kuniEA10": IconPickerIcon(
    data: FFIcons.kuniEA10,
    name: "kuniEA10",
    pack: IconPack.custom,
  ),
  "kuniEA11": IconPickerIcon(
    data: FFIcons.kuniEA11,
    name: "kuniEA11",
    pack: IconPack.custom,
  ),
  "kuniEA12": IconPickerIcon(
    data: FFIcons.kuniEA12,
    name: "kuniEA12",
    pack: IconPack.custom,
  ),
  "kuniEA13": IconPickerIcon(
    data: FFIcons.kuniEA13,
    name: "kuniEA13",
    pack: IconPack.custom,
  ),
  "kuniEA14": IconPickerIcon(
    data: FFIcons.kuniEA14,
    name: "kuniEA14",
    pack: IconPack.custom,
  ),
  "kuniEA15": IconPickerIcon(
    data: FFIcons.kuniEA15,
    name: "kuniEA15",
    pack: IconPack.custom,
  ),
  "kuniEA16": IconPickerIcon(
    data: FFIcons.kuniEA16,
    name: "kuniEA16",
    pack: IconPack.custom,
  ),
  "kuniEA17": IconPickerIcon(
    data: FFIcons.kuniEA17,
    name: "kuniEA17",
    pack: IconPack.custom,
  ),
  "kuniEA18": IconPickerIcon(
    data: FFIcons.kuniEA18,
    name: "kuniEA18",
    pack: IconPack.custom,
  ),
  "kuniEA19": IconPickerIcon(
    data: FFIcons.kuniEA19,
    name: "kuniEA19",
    pack: IconPack.custom,
  ),
  "kuniEA1A": IconPickerIcon(
    data: FFIcons.kuniEA1A,
    name: "kuniEA1A",
    pack: IconPack.custom,
  ),
  "kuniEA1B": IconPickerIcon(
    data: FFIcons.kuniEA1B,
    name: "kuniEA1B",
    pack: IconPack.custom,
  ),
  "kuniEA1C": IconPickerIcon(
    data: FFIcons.kuniEA1C,
    name: "kuniEA1C",
    pack: IconPack.custom,
  ),
  "kuniEA1D": IconPickerIcon(
    data: FFIcons.kuniEA1D,
    name: "kuniEA1D",
    pack: IconPack.custom,
  ),
  "kuniEA1E": IconPickerIcon(
    data: FFIcons.kuniEA1E,
    name: "kuniEA1E",
    pack: IconPack.custom,
  ),
  "kuniEA1F": IconPickerIcon(
    data: FFIcons.kuniEA1F,
    name: "kuniEA1F",
    pack: IconPack.custom,
  ),
  "kuniEA20": IconPickerIcon(
    data: FFIcons.kuniEA20,
    name: "kuniEA20",
    pack: IconPack.custom,
  ),
  "kuniEA21": IconPickerIcon(
    data: FFIcons.kuniEA21,
    name: "kuniEA21",
    pack: IconPack.custom,
  ),
  "kuniEA22": IconPickerIcon(
    data: FFIcons.kuniEA22,
    name: "kuniEA22",
    pack: IconPack.custom,
  ),
  "kuniEA23": IconPickerIcon(
    data: FFIcons.kuniEA23,
    name: "kuniEA23",
    pack: IconPack.custom,
  ),
  "kuniEA24": IconPickerIcon(
    data: FFIcons.kuniEA24,
    name: "kuniEA24",
    pack: IconPack.custom,
  ),
  "kuniEA25": IconPickerIcon(
    data: FFIcons.kuniEA25,
    name: "kuniEA25",
    pack: IconPack.custom,
  ),
  "kuniEA26": IconPickerIcon(
    data: FFIcons.kuniEA26,
    name: "kuniEA26",
    pack: IconPack.custom,
  ),
  "kuniEA27": IconPickerIcon(
    data: FFIcons.kuniEA27,
    name: "kuniEA27",
    pack: IconPack.custom,
  ),
  "kuniEA28": IconPickerIcon(
    data: FFIcons.kuniEA28,
    name: "kuniEA28",
    pack: IconPack.custom,
  ),
  "kuniEA29": IconPickerIcon(
    data: FFIcons.kuniEA29,
    name: "kuniEA29",
    pack: IconPack.custom,
  ),
  "kuniEA2A": IconPickerIcon(
    data: FFIcons.kuniEA2A,
    name: "kuniEA2A",
    pack: IconPack.custom,
  ),
  "kuniEA2B": IconPickerIcon(
    data: FFIcons.kuniEA2B,
    name: "kuniEA2B",
    pack: IconPack.custom,
  ),
  "kuniEA2C": IconPickerIcon(
    data: FFIcons.kuniEA2C,
    name: "kuniEA2C",
    pack: IconPack.custom,
  ),
  "kuniEA2D": IconPickerIcon(
    data: FFIcons.kuniEA2D,
    name: "kuniEA2D",
    pack: IconPack.custom,
  ),
  "kuniEA2E": IconPickerIcon(
    data: FFIcons.kuniEA2E,
    name: "kuniEA2E",
    pack: IconPack.custom,
  ),
  "kuniEA2F": IconPickerIcon(
    data: FFIcons.kuniEA2F,
    name: "kuniEA2F",
    pack: IconPack.custom,
  ),
  "kuniEA30": IconPickerIcon(
    data: FFIcons.kuniEA30,
    name: "kuniEA30",
    pack: IconPack.custom,
  ),
  "kuniEA31": IconPickerIcon(
    data: FFIcons.kuniEA31,
    name: "kuniEA31",
    pack: IconPack.custom,
  ),
  "kuniEA32": IconPickerIcon(
    data: FFIcons.kuniEA32,
    name: "kuniEA32",
    pack: IconPack.custom,
  ),
  "kuniEA33": IconPickerIcon(
    data: FFIcons.kuniEA33,
    name: "kuniEA33",
    pack: IconPack.custom,
  ),
  "kuniEA34": IconPickerIcon(
    data: FFIcons.kuniEA34,
    name: "kuniEA34",
    pack: IconPack.custom,
  ),
  "kuniEA35": IconPickerIcon(
    data: FFIcons.kuniEA35,
    name: "kuniEA35",
    pack: IconPack.custom,
  ),
  "kuniEA36": IconPickerIcon(
    data: FFIcons.kuniEA36,
    name: "kuniEA36",
    pack: IconPack.custom,
  ),
  "kuniEA37": IconPickerIcon(
    data: FFIcons.kuniEA37,
    name: "kuniEA37",
    pack: IconPack.custom,
  ),
  "kuniEA38": IconPickerIcon(
    data: FFIcons.kuniEA38,
    name: "kuniEA38",
    pack: IconPack.custom,
  ),
  "kuniEA39": IconPickerIcon(
    data: FFIcons.kuniEA39,
    name: "kuniEA39",
    pack: IconPack.custom,
  ),
  "kuniEA3A": IconPickerIcon(
    data: FFIcons.kuniEA3A,
    name: "kuniEA3A",
    pack: IconPack.custom,
  ),
  "kuniEA3B": IconPickerIcon(
    data: FFIcons.kuniEA3B,
    name: "kuniEA3B",
    pack: IconPack.custom,
  ),
  "kuniEA3C": IconPickerIcon(
    data: FFIcons.kuniEA3C,
    name: "kuniEA3C",
    pack: IconPack.custom,
  ),
  "kuniEA3D": IconPickerIcon(
    data: FFIcons.kuniEA3D,
    name: "kuniEA3D",
    pack: IconPack.custom,
  ),
  "kuniEA3E": IconPickerIcon(
    data: FFIcons.kuniEA3E,
    name: "kuniEA3E",
    pack: IconPack.custom,
  ),
  "kuniEA3F": IconPickerIcon(
    data: FFIcons.kuniEA3F,
    name: "kuniEA3F",
    pack: IconPack.custom,
  ),
  "kuniEA40": IconPickerIcon(
    data: FFIcons.kuniEA40,
    name: "kuniEA40",
    pack: IconPack.custom,
  ),
  "kuniEA41": IconPickerIcon(
    data: FFIcons.kuniEA41,
    name: "kuniEA41",
    pack: IconPack.custom,
  ),
  "kuniEA42": IconPickerIcon(
    data: FFIcons.kuniEA42,
    name: "kuniEA42",
    pack: IconPack.custom,
  ),
  "kuniEA43": IconPickerIcon(
    data: FFIcons.kuniEA43,
    name: "kuniEA43",
    pack: IconPack.custom,
  ),
  "kuniEA44": IconPickerIcon(
    data: FFIcons.kuniEA44,
    name: "kuniEA44",
    pack: IconPack.custom,
  ),
  "kuniEA45": IconPickerIcon(
    data: FFIcons.kuniEA45,
    name: "kuniEA45",
    pack: IconPack.custom,
  ),
  "kuniEA46": IconPickerIcon(
    data: FFIcons.kuniEA46,
    name: "kuniEA46",
    pack: IconPack.custom,
  ),
  "kuniEA47": IconPickerIcon(
    data: FFIcons.kuniEA47,
    name: "kuniEA47",
    pack: IconPack.custom,
  ),
  "kuniEA48": IconPickerIcon(
    data: FFIcons.kuniEA48,
    name: "kuniEA48",
    pack: IconPack.custom,
  ),
  "kuniEA49": IconPickerIcon(
    data: FFIcons.kuniEA49,
    name: "kuniEA49",
    pack: IconPack.custom,
  ),
  "kuniEA4A": IconPickerIcon(
    data: FFIcons.kuniEA4A,
    name: "kuniEA4A",
    pack: IconPack.custom,
  ),
  "kuniEA4B": IconPickerIcon(
    data: FFIcons.kuniEA4B,
    name: "kuniEA4B",
    pack: IconPack.custom,
  ),
  "kuniEA4C": IconPickerIcon(
    data: FFIcons.kuniEA4C,
    name: "kuniEA4C",
    pack: IconPack.custom,
  ),
  "kuniEA4D": IconPickerIcon(
    data: FFIcons.kuniEA4D,
    name: "kuniEA4D",
    pack: IconPack.custom,
  ),
  "kuniEA4E": IconPickerIcon(
    data: FFIcons.kuniEA4E,
    name: "kuniEA4E",
    pack: IconPack.custom,
  ),
  "kuniEA4F": IconPickerIcon(
    data: FFIcons.kuniEA4F,
    name: "kuniEA4F",
    pack: IconPack.custom,
  ),
  "kuniEA50": IconPickerIcon(
    data: FFIcons.kuniEA50,
    name: "kuniEA50",
    pack: IconPack.custom,
  ),
  "kuniEA51": IconPickerIcon(
    data: FFIcons.kuniEA51,
    name: "kuniEA51",
    pack: IconPack.custom,
  ),
  "kuniEA52": IconPickerIcon(
    data: FFIcons.kuniEA52,
    name: "kuniEA52",
    pack: IconPack.custom,
  ),
  "kuniEA53": IconPickerIcon(
    data: FFIcons.kuniEA53,
    name: "kuniEA53",
    pack: IconPack.custom,
  ),
  "kuniEA54": IconPickerIcon(
    data: FFIcons.kuniEA54,
    name: "kuniEA54",
    pack: IconPack.custom,
  ),
  "kuniEA55": IconPickerIcon(
    data: FFIcons.kuniEA55,
    name: "kuniEA55",
    pack: IconPack.custom,
  ),
  "kuniEA56": IconPickerIcon(
    data: FFIcons.kuniEA56,
    name: "kuniEA56",
    pack: IconPack.custom,
  ),
  "kuniEA57": IconPickerIcon(
    data: FFIcons.kuniEA57,
    name: "kuniEA57",
    pack: IconPack.custom,
  ),
  "kuniEA58": IconPickerIcon(
    data: FFIcons.kuniEA58,
    name: "kuniEA58",
    pack: IconPack.custom,
  ),
  "kuniEA59": IconPickerIcon(
    data: FFIcons.kuniEA59,
    name: "kuniEA59",
    pack: IconPack.custom,
  ),
  "kuniEA5A": IconPickerIcon(
    data: FFIcons.kuniEA5A,
    name: "kuniEA5A",
    pack: IconPack.custom,
  ),
  "kuniEA5B": IconPickerIcon(
    data: FFIcons.kuniEA5B,
    name: "kuniEA5B",
    pack: IconPack.custom,
  ),
  "kuniEA5C": IconPickerIcon(
    data: FFIcons.kuniEA5C,
    name: "kuniEA5C",
    pack: IconPack.custom,
  ),
  "kuniEA5D": IconPickerIcon(
    data: FFIcons.kuniEA5D,
    name: "kuniEA5D",
    pack: IconPack.custom,
  ),
  "kuniEA5E": IconPickerIcon(
    data: FFIcons.kuniEA5E,
    name: "kuniEA5E",
    pack: IconPack.custom,
  ),
  "kuniEA5F": IconPickerIcon(
    data: FFIcons.kuniEA5F,
    name: "kuniEA5F",
    pack: IconPack.custom,
  ),
  "kuniEA60": IconPickerIcon(
    data: FFIcons.kuniEA60,
    name: "kuniEA60",
    pack: IconPack.custom,
  ),
  "kuniEA61": IconPickerIcon(
    data: FFIcons.kuniEA61,
    name: "kuniEA61",
    pack: IconPack.custom,
  ),
  "kuniEA62": IconPickerIcon(
    data: FFIcons.kuniEA62,
    name: "kuniEA62",
    pack: IconPack.custom,
  ),
  "kuniEA63": IconPickerIcon(
    data: FFIcons.kuniEA63,
    name: "kuniEA63",
    pack: IconPack.custom,
  ),
  "kuniEA64": IconPickerIcon(
    data: FFIcons.kuniEA64,
    name: "kuniEA64",
    pack: IconPack.custom,
  ),
  "kuniEA65": IconPickerIcon(
    data: FFIcons.kuniEA65,
    name: "kuniEA65",
    pack: IconPack.custom,
  ),
  "kuniEA66": IconPickerIcon(
    data: FFIcons.kuniEA66,
    name: "kuniEA66",
    pack: IconPack.custom,
  ),
  "kuniEA67": IconPickerIcon(
    data: FFIcons.kuniEA67,
    name: "kuniEA67",
    pack: IconPack.custom,
  ),
  "kuniEA68": IconPickerIcon(
    data: FFIcons.kuniEA68,
    name: "kuniEA68",
    pack: IconPack.custom,
  ),
  "kuniEA69": IconPickerIcon(
    data: FFIcons.kuniEA69,
    name: "kuniEA69",
    pack: IconPack.custom,
  ),
  "kuniEA6A": IconPickerIcon(
    data: FFIcons.kuniEA6A,
    name: "kuniEA6A",
    pack: IconPack.custom,
  ),
  "kuniEA6B": IconPickerIcon(
    data: FFIcons.kuniEA6B,
    name: "kuniEA6B",
    pack: IconPack.custom,
  ),
  "kuniEA6C": IconPickerIcon(
    data: FFIcons.kuniEA6C,
    name: "kuniEA6C",
    pack: IconPack.custom,
  ),
  "kuniEA6D": IconPickerIcon(
    data: FFIcons.kuniEA6D,
    name: "kuniEA6D",
    pack: IconPack.custom,
  ),
  "kuniEA6E": IconPickerIcon(
    data: FFIcons.kuniEA6E,
    name: "kuniEA6E",
    pack: IconPack.custom,
  ),
  "kuniEA6F": IconPickerIcon(
    data: FFIcons.kuniEA6F,
    name: "kuniEA6F",
    pack: IconPack.custom,
  ),
  "kuniEA70": IconPickerIcon(
    data: FFIcons.kuniEA70,
    name: "kuniEA70",
    pack: IconPack.custom,
  ),
  "kuniEA71": IconPickerIcon(
    data: FFIcons.kuniEA71,
    name: "kuniEA71",
    pack: IconPack.custom,
  ),
  "kuniEA72": IconPickerIcon(
    data: FFIcons.kuniEA72,
    name: "kuniEA72",
    pack: IconPack.custom,
  ),
  "kuniEA73": IconPickerIcon(
    data: FFIcons.kuniEA73,
    name: "kuniEA73",
    pack: IconPack.custom,
  ),
  "kuniEA74": IconPickerIcon(
    data: FFIcons.kuniEA74,
    name: "kuniEA74",
    pack: IconPack.custom,
  ),
  "kuniEA75": IconPickerIcon(
    data: FFIcons.kuniEA75,
    name: "kuniEA75",
    pack: IconPack.custom,
  ),
  "kuniEA76": IconPickerIcon(
    data: FFIcons.kuniEA76,
    name: "kuniEA76",
    pack: IconPack.custom,
  ),
  "kuniEA77": IconPickerIcon(
    data: FFIcons.kuniEA77,
    name: "kuniEA77",
    pack: IconPack.custom,
  ),
  "kuniEA78": IconPickerIcon(
    data: FFIcons.kuniEA78,
    name: "kuniEA78",
    pack: IconPack.custom,
  ),
  "kuniEA79": IconPickerIcon(
    data: FFIcons.kuniEA79,
    name: "kuniEA79",
    pack: IconPack.custom,
  ),
  "kuniEA7A": IconPickerIcon(
    data: FFIcons.kuniEA7A,
    name: "kuniEA7A",
    pack: IconPack.custom,
  ),
  "kuniEA7B": IconPickerIcon(
    data: FFIcons.kuniEA7B,
    name: "kuniEA7B",
    pack: IconPack.custom,
  ),
  "kuniEA7C": IconPickerIcon(
    data: FFIcons.kuniEA7C,
    name: "kuniEA7C",
    pack: IconPack.custom,
  ),
  "kuniEA7D": IconPickerIcon(
    data: FFIcons.kuniEA7D,
    name: "kuniEA7D",
    pack: IconPack.custom,
  ),
  "kuniEA7E": IconPickerIcon(
    data: FFIcons.kuniEA7E,
    name: "kuniEA7E",
    pack: IconPack.custom,
  ),
  "kuniEA7F": IconPickerIcon(
    data: FFIcons.kuniEA7F,
    name: "kuniEA7F",
    pack: IconPack.custom,
  ),
  "kuniEA80": IconPickerIcon(
    data: FFIcons.kuniEA80,
    name: "kuniEA80",
    pack: IconPack.custom,
  ),
  "kuniEA81": IconPickerIcon(
    data: FFIcons.kuniEA81,
    name: "kuniEA81",
    pack: IconPack.custom,
  ),
  "kuniEA82": IconPickerIcon(
    data: FFIcons.kuniEA82,
    name: "kuniEA82",
    pack: IconPack.custom,
  ),
  "kuniEA83": IconPickerIcon(
    data: FFIcons.kuniEA83,
    name: "kuniEA83",
    pack: IconPack.custom,
  ),
  "kuniEA84": IconPickerIcon(
    data: FFIcons.kuniEA84,
    name: "kuniEA84",
    pack: IconPack.custom,
  ),
  "kuniEA85": IconPickerIcon(
    data: FFIcons.kuniEA85,
    name: "kuniEA85",
    pack: IconPack.custom,
  ),
  "kuniEA86": IconPickerIcon(
    data: FFIcons.kuniEA86,
    name: "kuniEA86",
    pack: IconPack.custom,
  ),
  "kuniEA87": IconPickerIcon(
    data: FFIcons.kuniEA87,
    name: "kuniEA87",
    pack: IconPack.custom,
  ),
  "kuniEA88": IconPickerIcon(
    data: FFIcons.kuniEA88,
    name: "kuniEA88",
    pack: IconPack.custom,
  ),
  "kuniEA89": IconPickerIcon(
    data: FFIcons.kuniEA89,
    name: "kuniEA89",
    pack: IconPack.custom,
  ),
  "kuniEA8A": IconPickerIcon(
    data: FFIcons.kuniEA8A,
    name: "kuniEA8A",
    pack: IconPack.custom,
  ),
  "kuniEA8B": IconPickerIcon(
    data: FFIcons.kuniEA8B,
    name: "kuniEA8B",
    pack: IconPack.custom,
  ),
  "kuniEA8C": IconPickerIcon(
    data: FFIcons.kuniEA8C,
    name: "kuniEA8C",
    pack: IconPack.custom,
  ),
  "kuniEA8D": IconPickerIcon(
    data: FFIcons.kuniEA8D,
    name: "kuniEA8D",
    pack: IconPack.custom,
  ),
  "kuniEA8E": IconPickerIcon(
    data: FFIcons.kuniEA8E,
    name: "kuniEA8E",
    pack: IconPack.custom,
  ),
  "kuniEA8F": IconPickerIcon(
    data: FFIcons.kuniEA8F,
    name: "kuniEA8F",
    pack: IconPack.custom,
  ),
  "kuniEA90": IconPickerIcon(
    data: FFIcons.kuniEA90,
    name: "kuniEA90",
    pack: IconPack.custom,
  ),
  "kuniEA91": IconPickerIcon(
    data: FFIcons.kuniEA91,
    name: "kuniEA91",
    pack: IconPack.custom,
  ),
  "kuniEA92": IconPickerIcon(
    data: FFIcons.kuniEA92,
    name: "kuniEA92",
    pack: IconPack.custom,
  ),
  "kuniEA93": IconPickerIcon(
    data: FFIcons.kuniEA93,
    name: "kuniEA93",
    pack: IconPack.custom,
  ),
  "kuniEA94": IconPickerIcon(
    data: FFIcons.kuniEA94,
    name: "kuniEA94",
    pack: IconPack.custom,
  ),
  "kuniEA95": IconPickerIcon(
    data: FFIcons.kuniEA95,
    name: "kuniEA95",
    pack: IconPack.custom,
  ),
  "kuniEA96": IconPickerIcon(
    data: FFIcons.kuniEA96,
    name: "kuniEA96",
    pack: IconPack.custom,
  ),
  "kuniEA97": IconPickerIcon(
    data: FFIcons.kuniEA97,
    name: "kuniEA97",
    pack: IconPack.custom,
  ),
  "kuniEA98": IconPickerIcon(
    data: FFIcons.kuniEA98,
    name: "kuniEA98",
    pack: IconPack.custom,
  ),
  "kuniEA99": IconPickerIcon(
    data: FFIcons.kuniEA99,
    name: "kuniEA99",
    pack: IconPack.custom,
  ),
  "kuniEA9A": IconPickerIcon(
    data: FFIcons.kuniEA9A,
    name: "kuniEA9A",
    pack: IconPack.custom,
  ),
  "kuniEA9B": IconPickerIcon(
    data: FFIcons.kuniEA9B,
    name: "kuniEA9B",
    pack: IconPack.custom,
  ),
  "kuniEA9C": IconPickerIcon(
    data: FFIcons.kuniEA9C,
    name: "kuniEA9C",
    pack: IconPack.custom,
  ),
  "kuniEA9D": IconPickerIcon(
    data: FFIcons.kuniEA9D,
    name: "kuniEA9D",
    pack: IconPack.custom,
  ),
  "kuniEA9E": IconPickerIcon(
    data: FFIcons.kuniEA9E,
    name: "kuniEA9E",
    pack: IconPack.custom,
  ),
  "kuniEA9F": IconPickerIcon(
    data: FFIcons.kuniEA9F,
    name: "kuniEA9F",
    pack: IconPack.custom,
  ),
  "kuniEAA0": IconPickerIcon(
    data: FFIcons.kuniEAA0,
    name: "kuniEAA0",
    pack: IconPack.custom,
  ),
  "kuniEAA1": IconPickerIcon(
    data: FFIcons.kuniEAA1,
    name: "kuniEAA1",
    pack: IconPack.custom,
  ),
  "kuniEAA2": IconPickerIcon(
    data: FFIcons.kuniEAA2,
    name: "kuniEAA2",
    pack: IconPack.custom,
  ),
  "kuniEAA3": IconPickerIcon(
    data: FFIcons.kuniEAA3,
    name: "kuniEAA3",
    pack: IconPack.custom,
  ),
  "kuniEAA4": IconPickerIcon(
    data: FFIcons.kuniEAA4,
    name: "kuniEAA4",
    pack: IconPack.custom,
  ),
  "kuniEAA5": IconPickerIcon(
    data: FFIcons.kuniEAA5,
    name: "kuniEAA5",
    pack: IconPack.custom,
  ),
  "kuniEAA6": IconPickerIcon(
    data: FFIcons.kuniEAA6,
    name: "kuniEAA6",
    pack: IconPack.custom,
  ),
  "kuniEAA7": IconPickerIcon(
    data: FFIcons.kuniEAA7,
    name: "kuniEAA7",
    pack: IconPack.custom,
  ),
  "kuniEAA8": IconPickerIcon(
    data: FFIcons.kuniEAA8,
    name: "kuniEAA8",
    pack: IconPack.custom,
  ),
  "kuniEAA9": IconPickerIcon(
    data: FFIcons.kuniEAA9,
    name: "kuniEAA9",
    pack: IconPack.custom,
  ),
  "kuniEAAA": IconPickerIcon(
    data: FFIcons.kuniEAAA,
    name: "kuniEAAA",
    pack: IconPack.custom,
  ),
  "kuniEAAB": IconPickerIcon(
    data: FFIcons.kuniEAAB,
    name: "kuniEAAB",
    pack: IconPack.custom,
  ),
  "kuniEAAC": IconPickerIcon(
    data: FFIcons.kuniEAAC,
    name: "kuniEAAC",
    pack: IconPack.custom,
  ),
  "kuniEAAD": IconPickerIcon(
    data: FFIcons.kuniEAAD,
    name: "kuniEAAD",
    pack: IconPack.custom,
  ),
  "kuniEAAE": IconPickerIcon(
    data: FFIcons.kuniEAAE,
    name: "kuniEAAE",
    pack: IconPack.custom,
  ),
  "kuniEAAF": IconPickerIcon(
    data: FFIcons.kuniEAAF,
    name: "kuniEAAF",
    pack: IconPack.custom,
  ),
  "kuniEAB0": IconPickerIcon(
    data: FFIcons.kuniEAB0,
    name: "kuniEAB0",
    pack: IconPack.custom,
  ),
  "kuniEAB1": IconPickerIcon(
    data: FFIcons.kuniEAB1,
    name: "kuniEAB1",
    pack: IconPack.custom,
  ),
  "kuniEAB2": IconPickerIcon(
    data: FFIcons.kuniEAB2,
    name: "kuniEAB2",
    pack: IconPack.custom,
  ),
  "kuniEAB3": IconPickerIcon(
    data: FFIcons.kuniEAB3,
    name: "kuniEAB3",
    pack: IconPack.custom,
  ),
  "kuniEAB4": IconPickerIcon(
    data: FFIcons.kuniEAB4,
    name: "kuniEAB4",
    pack: IconPack.custom,
  ),
  "kuniEAB5": IconPickerIcon(
    data: FFIcons.kuniEAB5,
    name: "kuniEAB5",
    pack: IconPack.custom,
  ),
  "kuniEAB6": IconPickerIcon(
    data: FFIcons.kuniEAB6,
    name: "kuniEAB6",
    pack: IconPack.custom,
  ),
  "kuniEAB7": IconPickerIcon(
    data: FFIcons.kuniEAB7,
    name: "kuniEAB7",
    pack: IconPack.custom,
  ),
  "kuniEAB8": IconPickerIcon(
    data: FFIcons.kuniEAB8,
    name: "kuniEAB8",
    pack: IconPack.custom,
  ),
  "kuniEAB9": IconPickerIcon(
    data: FFIcons.kuniEAB9,
    name: "kuniEAB9",
    pack: IconPack.custom,
  ),
  "kuniEABA": IconPickerIcon(
    data: FFIcons.kuniEABA,
    name: "kuniEABA",
    pack: IconPack.custom,
  ),
  "kuniEABB": IconPickerIcon(
    data: FFIcons.kuniEABB,
    name: "kuniEABB",
    pack: IconPack.custom,
  ),
  "kuniEABC": IconPickerIcon(
    data: FFIcons.kuniEABC,
    name: "kuniEABC",
    pack: IconPack.custom,
  ),
  "kuniEABD": IconPickerIcon(
    data: FFIcons.kuniEABD,
    name: "kuniEABD",
    pack: IconPack.custom,
  ),
  "kuniEABE": IconPickerIcon(
    data: FFIcons.kuniEABE,
    name: "kuniEABE",
    pack: IconPack.custom,
  ),
  "kuniEABF": IconPickerIcon(
    data: FFIcons.kuniEABF,
    name: "kuniEABF",
    pack: IconPack.custom,
  ),
  "kuniEAC0": IconPickerIcon(
    data: FFIcons.kuniEAC0,
    name: "kuniEAC0",
    pack: IconPack.custom,
  ),
  "kuniEAC1": IconPickerIcon(
    data: FFIcons.kuniEAC1,
    name: "kuniEAC1",
    pack: IconPack.custom,
  ),
  "kuniEAC2": IconPickerIcon(
    data: FFIcons.kuniEAC2,
    name: "kuniEAC2",
    pack: IconPack.custom,
  ),
  "kuniEAC3": IconPickerIcon(
    data: FFIcons.kuniEAC3,
    name: "kuniEAC3",
    pack: IconPack.custom,
  ),
  "kuniEAC4": IconPickerIcon(
    data: FFIcons.kuniEAC4,
    name: "kuniEAC4",
    pack: IconPack.custom,
  ),
  "kuniEAC5": IconPickerIcon(
    data: FFIcons.kuniEAC5,
    name: "kuniEAC5",
    pack: IconPack.custom,
  ),
  "kuniEAC6": IconPickerIcon(
    data: FFIcons.kuniEAC6,
    name: "kuniEAC6",
    pack: IconPack.custom,
  ),
  "kuniEAC7": IconPickerIcon(
    data: FFIcons.kuniEAC7,
    name: "kuniEAC7",
    pack: IconPack.custom,
  ),
  "kuniEAC8": IconPickerIcon(
    data: FFIcons.kuniEAC8,
    name: "kuniEAC8",
    pack: IconPack.custom,
  ),
  "kuniEAC9": IconPickerIcon(
    data: FFIcons.kuniEAC9,
    name: "kuniEAC9",
    pack: IconPack.custom,
  ),
  "kuniEACA": IconPickerIcon(
    data: FFIcons.kuniEACA,
    name: "kuniEACA",
    pack: IconPack.custom,
  ),
  "kuniEACB": IconPickerIcon(
    data: FFIcons.kuniEACB,
    name: "kuniEACB",
    pack: IconPack.custom,
  ),
  "kuniEACC": IconPickerIcon(
    data: FFIcons.kuniEACC,
    name: "kuniEACC",
    pack: IconPack.custom,
  ),
  "kuniEACD": IconPickerIcon(
    data: FFIcons.kuniEACD,
    name: "kuniEACD",
    pack: IconPack.custom,
  ),
  "kuniEACE": IconPickerIcon(
    data: FFIcons.kuniEACE,
    name: "kuniEACE",
    pack: IconPack.custom,
  ),
  "kuniEACF": IconPickerIcon(
    data: FFIcons.kuniEACF,
    name: "kuniEACF",
    pack: IconPack.custom,
  ),
  "kuniEAD0": IconPickerIcon(
    data: FFIcons.kuniEAD0,
    name: "kuniEAD0",
    pack: IconPack.custom,
  ),
  "kuniEAD1": IconPickerIcon(
    data: FFIcons.kuniEAD1,
    name: "kuniEAD1",
    pack: IconPack.custom,
  ),
  "kuniEAD2": IconPickerIcon(
    data: FFIcons.kuniEAD2,
    name: "kuniEAD2",
    pack: IconPack.custom,
  ),
  "kuniEAD3": IconPickerIcon(
    data: FFIcons.kuniEAD3,
    name: "kuniEAD3",
    pack: IconPack.custom,
  ),
  "kuniEAD4": IconPickerIcon(
    data: FFIcons.kuniEAD4,
    name: "kuniEAD4",
    pack: IconPack.custom,
  ),
  "kuniEAD5": IconPickerIcon(
    data: FFIcons.kuniEAD5,
    name: "kuniEAD5",
    pack: IconPack.custom,
  ),
  "kuniEAD6": IconPickerIcon(
    data: FFIcons.kuniEAD6,
    name: "kuniEAD6",
    pack: IconPack.custom,
  ),
  "kuniEAD7": IconPickerIcon(
    data: FFIcons.kuniEAD7,
    name: "kuniEAD7",
    pack: IconPack.custom,
  ),
  "kuniEAD8": IconPickerIcon(
    data: FFIcons.kuniEAD8,
    name: "kuniEAD8",
    pack: IconPack.custom,
  ),
  "kuniEAD9": IconPickerIcon(
    data: FFIcons.kuniEAD9,
    name: "kuniEAD9",
    pack: IconPack.custom,
  ),
  "kuniEADA": IconPickerIcon(
    data: FFIcons.kuniEADA,
    name: "kuniEADA",
    pack: IconPack.custom,
  ),
  "kuniEADB": IconPickerIcon(
    data: FFIcons.kuniEADB,
    name: "kuniEADB",
    pack: IconPack.custom,
  ),
  "kuniEADC": IconPickerIcon(
    data: FFIcons.kuniEADC,
    name: "kuniEADC",
    pack: IconPack.custom,
  ),
  "kuniEADD": IconPickerIcon(
    data: FFIcons.kuniEADD,
    name: "kuniEADD",
    pack: IconPack.custom,
  ),
  "kuniEADE": IconPickerIcon(
    data: FFIcons.kuniEADE,
    name: "kuniEADE",
    pack: IconPack.custom,
  ),
  "kuniEADF": IconPickerIcon(
    data: FFIcons.kuniEADF,
    name: "kuniEADF",
    pack: IconPack.custom,
  ),
  "kuniEAE0": IconPickerIcon(
    data: FFIcons.kuniEAE0,
    name: "kuniEAE0",
    pack: IconPack.custom,
  ),
  "kuniEAE1": IconPickerIcon(
    data: FFIcons.kuniEAE1,
    name: "kuniEAE1",
    pack: IconPack.custom,
  ),
  "kuniEAE2": IconPickerIcon(
    data: FFIcons.kuniEAE2,
    name: "kuniEAE2",
    pack: IconPack.custom,
  ),
  "kuniEAE3": IconPickerIcon(
    data: FFIcons.kuniEAE3,
    name: "kuniEAE3",
    pack: IconPack.custom,
  ),
  "kuniEAE4": IconPickerIcon(
    data: FFIcons.kuniEAE4,
    name: "kuniEAE4",
    pack: IconPack.custom,
  ),
  "kuniEAE5": IconPickerIcon(
    data: FFIcons.kuniEAE5,
    name: "kuniEAE5",
    pack: IconPack.custom,
  ),
  "kuniEAE6": IconPickerIcon(
    data: FFIcons.kuniEAE6,
    name: "kuniEAE6",
    pack: IconPack.custom,
  ),
  "kuniEAE7": IconPickerIcon(
    data: FFIcons.kuniEAE7,
    name: "kuniEAE7",
    pack: IconPack.custom,
  ),
  "kuniEAE8": IconPickerIcon(
    data: FFIcons.kuniEAE8,
    name: "kuniEAE8",
    pack: IconPack.custom,
  ),
  "kuniEAE9": IconPickerIcon(
    data: FFIcons.kuniEAE9,
    name: "kuniEAE9",
    pack: IconPack.custom,
  ),
  "kuniEAEA": IconPickerIcon(
    data: FFIcons.kuniEAEA,
    name: "kuniEAEA",
    pack: IconPack.custom,
  ),
  "kuniEAEB": IconPickerIcon(
    data: FFIcons.kuniEAEB,
    name: "kuniEAEB",
    pack: IconPack.custom,
  ),
  "kuniEAEC": IconPickerIcon(
    data: FFIcons.kuniEAEC,
    name: "kuniEAEC",
    pack: IconPack.custom,
  ),
  "kuniEAED": IconPickerIcon(
    data: FFIcons.kuniEAED,
    name: "kuniEAED",
    pack: IconPack.custom,
  ),
  "kuniEAEE": IconPickerIcon(
    data: FFIcons.kuniEAEE,
    name: "kuniEAEE",
    pack: IconPack.custom,
  ),
  "kuniEAEF": IconPickerIcon(
    data: FFIcons.kuniEAEF,
    name: "kuniEAEF",
    pack: IconPack.custom,
  ),
  "kuniEAF0": IconPickerIcon(
    data: FFIcons.kuniEAF0,
    name: "kuniEAF0",
    pack: IconPack.custom,
  ),
  "kuniEAF1": IconPickerIcon(
    data: FFIcons.kuniEAF1,
    name: "kuniEAF1",
    pack: IconPack.custom,
  ),
  "kuniEAF2": IconPickerIcon(
    data: FFIcons.kuniEAF2,
    name: "kuniEAF2",
    pack: IconPack.custom,
  ),
  "kuniEAF3": IconPickerIcon(
    data: FFIcons.kuniEAF3,
    name: "kuniEAF3",
    pack: IconPack.custom,
  ),
  "kuniEAF4": IconPickerIcon(
    data: FFIcons.kuniEAF4,
    name: "kuniEAF4",
    pack: IconPack.custom,
  ),
  "kuniEAF5": IconPickerIcon(
    data: FFIcons.kuniEAF5,
    name: "kuniEAF5",
    pack: IconPack.custom,
  ),
  "kuniEAF6": IconPickerIcon(
    data: FFIcons.kuniEAF6,
    name: "kuniEAF6",
    pack: IconPack.custom,
  ),
  "kuniEAF7": IconPickerIcon(
    data: FFIcons.kuniEAF7,
    name: "kuniEAF7",
    pack: IconPack.custom,
  ),
  "kuniEAF8": IconPickerIcon(
    data: FFIcons.kuniEAF8,
    name: "kuniEAF8",
    pack: IconPack.custom,
  ),
  "kuniEAF9": IconPickerIcon(
    data: FFIcons.kuniEAF9,
    name: "kuniEAF9",
    pack: IconPack.custom,
  ),
  "kuniEAFA": IconPickerIcon(
    data: FFIcons.kuniEAFA,
    name: "kuniEAFA",
    pack: IconPack.custom,
  ),
  "kuniEAFB": IconPickerIcon(
    data: FFIcons.kuniEAFB,
    name: "kuniEAFB",
    pack: IconPack.custom,
  ),
  "kuniEAFC": IconPickerIcon(
    data: FFIcons.kuniEAFC,
    name: "kuniEAFC",
    pack: IconPack.custom,
  ),
  "kuniEAFD": IconPickerIcon(
    data: FFIcons.kuniEAFD,
    name: "kuniEAFD",
    pack: IconPack.custom,
  ),
  "kuniEAFE": IconPickerIcon(
    data: FFIcons.kuniEAFE,
    name: "kuniEAFE",
    pack: IconPack.custom,
  ),
  "kuniEAFF": IconPickerIcon(
    data: FFIcons.kuniEAFF,
    name: "kuniEAFF",
    pack: IconPack.custom,
  ),
  "kuniEB00": IconPickerIcon(
    data: FFIcons.kuniEB00,
    name: "kuniEB00",
    pack: IconPack.custom,
  ),
  "kuniEB01": IconPickerIcon(
    data: FFIcons.kuniEB01,
    name: "kuniEB01",
    pack: IconPack.custom,
  ),
  "kuniEB02": IconPickerIcon(
    data: FFIcons.kuniEB02,
    name: "kuniEB02",
    pack: IconPack.custom,
  ),
  "kuniEB03": IconPickerIcon(
    data: FFIcons.kuniEB03,
    name: "kuniEB03",
    pack: IconPack.custom,
  ),
  "kuniEB04": IconPickerIcon(
    data: FFIcons.kuniEB04,
    name: "kuniEB04",
    pack: IconPack.custom,
  ),
  "kuniEB05": IconPickerIcon(
    data: FFIcons.kuniEB05,
    name: "kuniEB05",
    pack: IconPack.custom,
  ),
  "kuniEB06": IconPickerIcon(
    data: FFIcons.kuniEB06,
    name: "kuniEB06",
    pack: IconPack.custom,
  ),
  "kuniEB07": IconPickerIcon(
    data: FFIcons.kuniEB07,
    name: "kuniEB07",
    pack: IconPack.custom,
  ),
  "kuniEB08": IconPickerIcon(
    data: FFIcons.kuniEB08,
    name: "kuniEB08",
    pack: IconPack.custom,
  ),
  "kuniEB09": IconPickerIcon(
    data: FFIcons.kuniEB09,
    name: "kuniEB09",
    pack: IconPack.custom,
  ),
  "kuniEB0A": IconPickerIcon(
    data: FFIcons.kuniEB0A,
    name: "kuniEB0A",
    pack: IconPack.custom,
  ),
  "kuniEB0B": IconPickerIcon(
    data: FFIcons.kuniEB0B,
    name: "kuniEB0B",
    pack: IconPack.custom,
  ),
  "kuniEB0C": IconPickerIcon(
    data: FFIcons.kuniEB0C,
    name: "kuniEB0C",
    pack: IconPack.custom,
  ),
  "kuniEB0D": IconPickerIcon(
    data: FFIcons.kuniEB0D,
    name: "kuniEB0D",
    pack: IconPack.custom,
  ),
  "kuniEB0E": IconPickerIcon(
    data: FFIcons.kuniEB0E,
    name: "kuniEB0E",
    pack: IconPack.custom,
  ),
  "kuniEB0F": IconPickerIcon(
    data: FFIcons.kuniEB0F,
    name: "kuniEB0F",
    pack: IconPack.custom,
  ),
  "kuniEB10": IconPickerIcon(
    data: FFIcons.kuniEB10,
    name: "kuniEB10",
    pack: IconPack.custom,
  ),
  "kuniEB11": IconPickerIcon(
    data: FFIcons.kuniEB11,
    name: "kuniEB11",
    pack: IconPack.custom,
  ),
  "kuniEB12": IconPickerIcon(
    data: FFIcons.kuniEB12,
    name: "kuniEB12",
    pack: IconPack.custom,
  ),
  "kuniEB13": IconPickerIcon(
    data: FFIcons.kuniEB13,
    name: "kuniEB13",
    pack: IconPack.custom,
  ),
  "kuniEB14": IconPickerIcon(
    data: FFIcons.kuniEB14,
    name: "kuniEB14",
    pack: IconPack.custom,
  ),
  "kuniEB15": IconPickerIcon(
    data: FFIcons.kuniEB15,
    name: "kuniEB15",
    pack: IconPack.custom,
  ),
  "kuniEB16": IconPickerIcon(
    data: FFIcons.kuniEB16,
    name: "kuniEB16",
    pack: IconPack.custom,
  ),
  "kuniEB17": IconPickerIcon(
    data: FFIcons.kuniEB17,
    name: "kuniEB17",
    pack: IconPack.custom,
  ),
  "kuniEB18": IconPickerIcon(
    data: FFIcons.kuniEB18,
    name: "kuniEB18",
    pack: IconPack.custom,
  ),
  "kuniEB19": IconPickerIcon(
    data: FFIcons.kuniEB19,
    name: "kuniEB19",
    pack: IconPack.custom,
  ),
  "kuniEB1A": IconPickerIcon(
    data: FFIcons.kuniEB1A,
    name: "kuniEB1A",
    pack: IconPack.custom,
  ),
  "kuniEB1B": IconPickerIcon(
    data: FFIcons.kuniEB1B,
    name: "kuniEB1B",
    pack: IconPack.custom,
  ),
  "kuniEB1C": IconPickerIcon(
    data: FFIcons.kuniEB1C,
    name: "kuniEB1C",
    pack: IconPack.custom,
  ),
  "kuniEB1D": IconPickerIcon(
    data: FFIcons.kuniEB1D,
    name: "kuniEB1D",
    pack: IconPack.custom,
  ),
  "kuniEB1E": IconPickerIcon(
    data: FFIcons.kuniEB1E,
    name: "kuniEB1E",
    pack: IconPack.custom,
  ),
  "kuniEB1F": IconPickerIcon(
    data: FFIcons.kuniEB1F,
    name: "kuniEB1F",
    pack: IconPack.custom,
  ),
  "kuniEB20": IconPickerIcon(
    data: FFIcons.kuniEB20,
    name: "kuniEB20",
    pack: IconPack.custom,
  ),
  "kuniEB21": IconPickerIcon(
    data: FFIcons.kuniEB21,
    name: "kuniEB21",
    pack: IconPack.custom,
  ),
  "kuniEB22": IconPickerIcon(
    data: FFIcons.kuniEB22,
    name: "kuniEB22",
    pack: IconPack.custom,
  ),
  "kuniEB23": IconPickerIcon(
    data: FFIcons.kuniEB23,
    name: "kuniEB23",
    pack: IconPack.custom,
  ),
  "kuniEB24": IconPickerIcon(
    data: FFIcons.kuniEB24,
    name: "kuniEB24",
    pack: IconPack.custom,
  ),
  "kuniEB25": IconPickerIcon(
    data: FFIcons.kuniEB25,
    name: "kuniEB25",
    pack: IconPack.custom,
  ),
  "kuniEB26": IconPickerIcon(
    data: FFIcons.kuniEB26,
    name: "kuniEB26",
    pack: IconPack.custom,
  ),
  "kuniEB27": IconPickerIcon(
    data: FFIcons.kuniEB27,
    name: "kuniEB27",
    pack: IconPack.custom,
  ),
  "kuniEB28": IconPickerIcon(
    data: FFIcons.kuniEB28,
    name: "kuniEB28",
    pack: IconPack.custom,
  ),
  "kuniEB29": IconPickerIcon(
    data: FFIcons.kuniEB29,
    name: "kuniEB29",
    pack: IconPack.custom,
  ),
  "kuniEB2A": IconPickerIcon(
    data: FFIcons.kuniEB2A,
    name: "kuniEB2A",
    pack: IconPack.custom,
  ),
  "kuniEB2B": IconPickerIcon(
    data: FFIcons.kuniEB2B,
    name: "kuniEB2B",
    pack: IconPack.custom,
  ),
  "kuniEB2C": IconPickerIcon(
    data: FFIcons.kuniEB2C,
    name: "kuniEB2C",
    pack: IconPack.custom,
  ),
  "kuniEB2D": IconPickerIcon(
    data: FFIcons.kuniEB2D,
    name: "kuniEB2D",
    pack: IconPack.custom,
  ),
  "kuniEB2E": IconPickerIcon(
    data: FFIcons.kuniEB2E,
    name: "kuniEB2E",
    pack: IconPack.custom,
  ),
  "kuniEB2F": IconPickerIcon(
    data: FFIcons.kuniEB2F,
    name: "kuniEB2F",
    pack: IconPack.custom,
  ),
  "kuniEB30": IconPickerIcon(
    data: FFIcons.kuniEB30,
    name: "kuniEB30",
    pack: IconPack.custom,
  ),
  "kuniEB31": IconPickerIcon(
    data: FFIcons.kuniEB31,
    name: "kuniEB31",
    pack: IconPack.custom,
  ),
  "kuniEB32": IconPickerIcon(
    data: FFIcons.kuniEB32,
    name: "kuniEB32",
    pack: IconPack.custom,
  ),
  "kuniEB33": IconPickerIcon(
    data: FFIcons.kuniEB33,
    name: "kuniEB33",
    pack: IconPack.custom,
  ),
  "kuniEB34": IconPickerIcon(
    data: FFIcons.kuniEB34,
    name: "kuniEB34",
    pack: IconPack.custom,
  ),
  "kuniEB35": IconPickerIcon(
    data: FFIcons.kuniEB35,
    name: "kuniEB35",
    pack: IconPack.custom,
  ),
  "kuniEB36": IconPickerIcon(
    data: FFIcons.kuniEB36,
    name: "kuniEB36",
    pack: IconPack.custom,
  ),
  "kuniEB37": IconPickerIcon(
    data: FFIcons.kuniEB37,
    name: "kuniEB37",
    pack: IconPack.custom,
  ),
  "kuniEB38": IconPickerIcon(
    data: FFIcons.kuniEB38,
    name: "kuniEB38",
    pack: IconPack.custom,
  ),
  "kuniEB39": IconPickerIcon(
    data: FFIcons.kuniEB39,
    name: "kuniEB39",
    pack: IconPack.custom,
  ),
  "kuniEB3A": IconPickerIcon(
    data: FFIcons.kuniEB3A,
    name: "kuniEB3A",
    pack: IconPack.custom,
  ),
  "kuniEB3B": IconPickerIcon(
    data: FFIcons.kuniEB3B,
    name: "kuniEB3B",
    pack: IconPack.custom,
  ),
  "kuniEB3C": IconPickerIcon(
    data: FFIcons.kuniEB3C,
    name: "kuniEB3C",
    pack: IconPack.custom,
  ),
  "kuniEB3D": IconPickerIcon(
    data: FFIcons.kuniEB3D,
    name: "kuniEB3D",
    pack: IconPack.custom,
  ),
  "kuniEB3E": IconPickerIcon(
    data: FFIcons.kuniEB3E,
    name: "kuniEB3E",
    pack: IconPack.custom,
  ),
  "kuniEB3F": IconPickerIcon(
    data: FFIcons.kuniEB3F,
    name: "kuniEB3F",
    pack: IconPack.custom,
  ),
  "kuniEB40": IconPickerIcon(
    data: FFIcons.kuniEB40,
    name: "kuniEB40",
    pack: IconPack.custom,
  ),
  "kuniEB41": IconPickerIcon(
    data: FFIcons.kuniEB41,
    name: "kuniEB41",
    pack: IconPack.custom,
  ),
  "kuniEB42": IconPickerIcon(
    data: FFIcons.kuniEB42,
    name: "kuniEB42",
    pack: IconPack.custom,
  ),
  "kuniEB43": IconPickerIcon(
    data: FFIcons.kuniEB43,
    name: "kuniEB43",
    pack: IconPack.custom,
  ),
  "kuniEB44": IconPickerIcon(
    data: FFIcons.kuniEB44,
    name: "kuniEB44",
    pack: IconPack.custom,
  ),
  "kuniEB45": IconPickerIcon(
    data: FFIcons.kuniEB45,
    name: "kuniEB45",
    pack: IconPack.custom,
  ),
  "kuniEB46": IconPickerIcon(
    data: FFIcons.kuniEB46,
    name: "kuniEB46",
    pack: IconPack.custom,
  ),
  "kuniEB47": IconPickerIcon(
    data: FFIcons.kuniEB47,
    name: "kuniEB47",
    pack: IconPack.custom,
  ),
  "kuniEB48": IconPickerIcon(
    data: FFIcons.kuniEB48,
    name: "kuniEB48",
    pack: IconPack.custom,
  ),
  "kuniEB49": IconPickerIcon(
    data: FFIcons.kuniEB49,
    name: "kuniEB49",
    pack: IconPack.custom,
  ),
  "kuniEB4A": IconPickerIcon(
    data: FFIcons.kuniEB4A,
    name: "kuniEB4A",
    pack: IconPack.custom,
  ),
  "kuniEB4B": IconPickerIcon(
    data: FFIcons.kuniEB4B,
    name: "kuniEB4B",
    pack: IconPack.custom,
  ),
  "kuniEB4C": IconPickerIcon(
    data: FFIcons.kuniEB4C,
    name: "kuniEB4C",
    pack: IconPack.custom,
  ),
  "kuniEB4D": IconPickerIcon(
    data: FFIcons.kuniEB4D,
    name: "kuniEB4D",
    pack: IconPack.custom,
  ),
  "kuniEB4E": IconPickerIcon(
    data: FFIcons.kuniEB4E,
    name: "kuniEB4E",
    pack: IconPack.custom,
  ),
  "kuniEB4F": IconPickerIcon(
    data: FFIcons.kuniEB4F,
    name: "kuniEB4F",
    pack: IconPack.custom,
  ),
  "kuniEB50": IconPickerIcon(
    data: FFIcons.kuniEB50,
    name: "kuniEB50",
    pack: IconPack.custom,
  ),
  "kuniEB51": IconPickerIcon(
    data: FFIcons.kuniEB51,
    name: "kuniEB51",
    pack: IconPack.custom,
  ),
  "kuniEB52": IconPickerIcon(
    data: FFIcons.kuniEB52,
    name: "kuniEB52",
    pack: IconPack.custom,
  ),
  "kuniEB53": IconPickerIcon(
    data: FFIcons.kuniEB53,
    name: "kuniEB53",
    pack: IconPack.custom,
  ),
  "kuniEB54": IconPickerIcon(
    data: FFIcons.kuniEB54,
    name: "kuniEB54",
    pack: IconPack.custom,
  ),
  "kuniEB55": IconPickerIcon(
    data: FFIcons.kuniEB55,
    name: "kuniEB55",
    pack: IconPack.custom,
  ),
  "kuniEB56": IconPickerIcon(
    data: FFIcons.kuniEB56,
    name: "kuniEB56",
    pack: IconPack.custom,
  ),
  "kuniEB57": IconPickerIcon(
    data: FFIcons.kuniEB57,
    name: "kuniEB57",
    pack: IconPack.custom,
  ),
  "kuniEB58": IconPickerIcon(
    data: FFIcons.kuniEB58,
    name: "kuniEB58",
    pack: IconPack.custom,
  ),
  "kuniEB59": IconPickerIcon(
    data: FFIcons.kuniEB59,
    name: "kuniEB59",
    pack: IconPack.custom,
  ),
  "kuniEB5A": IconPickerIcon(
    data: FFIcons.kuniEB5A,
    name: "kuniEB5A",
    pack: IconPack.custom,
  ),
  "kuniEB5B": IconPickerIcon(
    data: FFIcons.kuniEB5B,
    name: "kuniEB5B",
    pack: IconPack.custom,
  ),
  "kuniEB5C": IconPickerIcon(
    data: FFIcons.kuniEB5C,
    name: "kuniEB5C",
    pack: IconPack.custom,
  ),
  "kuniEB5D": IconPickerIcon(
    data: FFIcons.kuniEB5D,
    name: "kuniEB5D",
    pack: IconPack.custom,
  ),
  "kuniEB5E": IconPickerIcon(
    data: FFIcons.kuniEB5E,
    name: "kuniEB5E",
    pack: IconPack.custom,
  ),
  "kuniEB5F": IconPickerIcon(
    data: FFIcons.kuniEB5F,
    name: "kuniEB5F",
    pack: IconPack.custom,
  ),
  "kuniEB60": IconPickerIcon(
    data: FFIcons.kuniEB60,
    name: "kuniEB60",
    pack: IconPack.custom,
  ),
  "kuniEB61": IconPickerIcon(
    data: FFIcons.kuniEB61,
    name: "kuniEB61",
    pack: IconPack.custom,
  ),
  "kuniEB62": IconPickerIcon(
    data: FFIcons.kuniEB62,
    name: "kuniEB62",
    pack: IconPack.custom,
  ),
  "kuniEB63": IconPickerIcon(
    data: FFIcons.kuniEB63,
    name: "kuniEB63",
    pack: IconPack.custom,
  ),
  "kuniEB64": IconPickerIcon(
    data: FFIcons.kuniEB64,
    name: "kuniEB64",
    pack: IconPack.custom,
  ),
  "kuniEB65": IconPickerIcon(
    data: FFIcons.kuniEB65,
    name: "kuniEB65",
    pack: IconPack.custom,
  ),
  "kuniEB66": IconPickerIcon(
    data: FFIcons.kuniEB66,
    name: "kuniEB66",
    pack: IconPack.custom,
  ),
  "kuniEB67": IconPickerIcon(
    data: FFIcons.kuniEB67,
    name: "kuniEB67",
    pack: IconPack.custom,
  ),
  "kuniEB68": IconPickerIcon(
    data: FFIcons.kuniEB68,
    name: "kuniEB68",
    pack: IconPack.custom,
  ),
  "kuniEB69": IconPickerIcon(
    data: FFIcons.kuniEB69,
    name: "kuniEB69",
    pack: IconPack.custom,
  ),
  "kuniEB6A": IconPickerIcon(
    data: FFIcons.kuniEB6A,
    name: "kuniEB6A",
    pack: IconPack.custom,
  ),
  "kuniEB6B": IconPickerIcon(
    data: FFIcons.kuniEB6B,
    name: "kuniEB6B",
    pack: IconPack.custom,
  ),
  "kuniEB6C": IconPickerIcon(
    data: FFIcons.kuniEB6C,
    name: "kuniEB6C",
    pack: IconPack.custom,
  ),
  "kuniEB6D": IconPickerIcon(
    data: FFIcons.kuniEB6D,
    name: "kuniEB6D",
    pack: IconPack.custom,
  ),
  "kuniEB6E": IconPickerIcon(
    data: FFIcons.kuniEB6E,
    name: "kuniEB6E",
    pack: IconPack.custom,
  ),
  "kuniEB6F": IconPickerIcon(
    data: FFIcons.kuniEB6F,
    name: "kuniEB6F",
    pack: IconPack.custom,
  ),
  "kuniEB70": IconPickerIcon(
    data: FFIcons.kuniEB70,
    name: "kuniEB70",
    pack: IconPack.custom,
  ),
  "kuniEB71": IconPickerIcon(
    data: FFIcons.kuniEB71,
    name: "kuniEB71",
    pack: IconPack.custom,
  ),
  "kuniEB72": IconPickerIcon(
    data: FFIcons.kuniEB72,
    name: "kuniEB72",
    pack: IconPack.custom,
  ),
  "kuniEB73": IconPickerIcon(
    data: FFIcons.kuniEB73,
    name: "kuniEB73",
    pack: IconPack.custom,
  ),
  "kuniEB74": IconPickerIcon(
    data: FFIcons.kuniEB74,
    name: "kuniEB74",
    pack: IconPack.custom,
  ),
  "kuniEB75": IconPickerIcon(
    data: FFIcons.kuniEB75,
    name: "kuniEB75",
    pack: IconPack.custom,
  ),
  "kuniEB76": IconPickerIcon(
    data: FFIcons.kuniEB76,
    name: "kuniEB76",
    pack: IconPack.custom,
  ),
  "kuniEB77": IconPickerIcon(
    data: FFIcons.kuniEB77,
    name: "kuniEB77",
    pack: IconPack.custom,
  ),
  "kuniEB78": IconPickerIcon(
    data: FFIcons.kuniEB78,
    name: "kuniEB78",
    pack: IconPack.custom,
  ),
  "kuniEB79": IconPickerIcon(
    data: FFIcons.kuniEB79,
    name: "kuniEB79",
    pack: IconPack.custom,
  ),
  "kuniEB7A": IconPickerIcon(
    data: FFIcons.kuniEB7A,
    name: "kuniEB7A",
    pack: IconPack.custom,
  ),
  "kuniEB7B": IconPickerIcon(
    data: FFIcons.kuniEB7B,
    name: "kuniEB7B",
    pack: IconPack.custom,
  ),
  "kuniEB7C": IconPickerIcon(
    data: FFIcons.kuniEB7C,
    name: "kuniEB7C",
    pack: IconPack.custom,
  ),
  "kuniEB7D": IconPickerIcon(
    data: FFIcons.kuniEB7D,
    name: "kuniEB7D",
    pack: IconPack.custom,
  ),
  "kuniEB7E": IconPickerIcon(
    data: FFIcons.kuniEB7E,
    name: "kuniEB7E",
    pack: IconPack.custom,
  ),
  "kuniEB7F": IconPickerIcon(
    data: FFIcons.kuniEB7F,
    name: "kuniEB7F",
    pack: IconPack.custom,
  ),
  "kuniEB80": IconPickerIcon(
    data: FFIcons.kuniEB80,
    name: "kuniEB80",
    pack: IconPack.custom,
  ),
  "kuniEB81": IconPickerIcon(
    data: FFIcons.kuniEB81,
    name: "kuniEB81",
    pack: IconPack.custom,
  ),
  "kuniEB82": IconPickerIcon(
    data: FFIcons.kuniEB82,
    name: "kuniEB82",
    pack: IconPack.custom,
  ),
  "kuniEB83": IconPickerIcon(
    data: FFIcons.kuniEB83,
    name: "kuniEB83",
    pack: IconPack.custom,
  ),
  "kuniEB84": IconPickerIcon(
    data: FFIcons.kuniEB84,
    name: "kuniEB84",
    pack: IconPack.custom,
  ),
  "kuniEB85": IconPickerIcon(
    data: FFIcons.kuniEB85,
    name: "kuniEB85",
    pack: IconPack.custom,
  ),
  "kuniEB86": IconPickerIcon(
    data: FFIcons.kuniEB86,
    name: "kuniEB86",
    pack: IconPack.custom,
  ),
  "kuniEB87": IconPickerIcon(
    data: FFIcons.kuniEB87,
    name: "kuniEB87",
    pack: IconPack.custom,
  ),
  "kuniEB88": IconPickerIcon(
    data: FFIcons.kuniEB88,
    name: "kuniEB88",
    pack: IconPack.custom,
  ),
  "kuniEB89": IconPickerIcon(
    data: FFIcons.kuniEB89,
    name: "kuniEB89",
    pack: IconPack.custom,
  ),
  "kuniEB8A": IconPickerIcon(
    data: FFIcons.kuniEB8A,
    name: "kuniEB8A",
    pack: IconPack.custom,
  ),
  "kuniEB8B": IconPickerIcon(
    data: FFIcons.kuniEB8B,
    name: "kuniEB8B",
    pack: IconPack.custom,
  ),
  "kuniEB8C": IconPickerIcon(
    data: FFIcons.kuniEB8C,
    name: "kuniEB8C",
    pack: IconPack.custom,
  ),
  "kuniEB8D": IconPickerIcon(
    data: FFIcons.kuniEB8D,
    name: "kuniEB8D",
    pack: IconPack.custom,
  ),
  "kuniEB8E": IconPickerIcon(
    data: FFIcons.kuniEB8E,
    name: "kuniEB8E",
    pack: IconPack.custom,
  ),
  "kuniEB8F": IconPickerIcon(
    data: FFIcons.kuniEB8F,
    name: "kuniEB8F",
    pack: IconPack.custom,
  ),
  "kuniEB90": IconPickerIcon(
    data: FFIcons.kuniEB90,
    name: "kuniEB90",
    pack: IconPack.custom,
  ),
  "kuniEB91": IconPickerIcon(
    data: FFIcons.kuniEB91,
    name: "kuniEB91",
    pack: IconPack.custom,
  ),
  "kuniEB92": IconPickerIcon(
    data: FFIcons.kuniEB92,
    name: "kuniEB92",
    pack: IconPack.custom,
  ),
  "kuniEB93": IconPickerIcon(
    data: FFIcons.kuniEB93,
    name: "kuniEB93",
    pack: IconPack.custom,
  ),
  "kuniEB94": IconPickerIcon(
    data: FFIcons.kuniEB94,
    name: "kuniEB94",
    pack: IconPack.custom,
  ),
  "kuniEB95": IconPickerIcon(
    data: FFIcons.kuniEB95,
    name: "kuniEB95",
    pack: IconPack.custom,
  ),
  "kuniEB96": IconPickerIcon(
    data: FFIcons.kuniEB96,
    name: "kuniEB96",
    pack: IconPack.custom,
  ),
  "kuniEB97": IconPickerIcon(
    data: FFIcons.kuniEB97,
    name: "kuniEB97",
    pack: IconPack.custom,
  ),
  "kuniEB98": IconPickerIcon(
    data: FFIcons.kuniEB98,
    name: "kuniEB98",
    pack: IconPack.custom,
  ),
  "kuniEB99": IconPickerIcon(
    data: FFIcons.kuniEB99,
    name: "kuniEB99",
    pack: IconPack.custom,
  ),
  "kuniEB9A": IconPickerIcon(
    data: FFIcons.kuniEB9A,
    name: "kuniEB9A",
    pack: IconPack.custom,
  ),
  "kuniEB9B": IconPickerIcon(
    data: FFIcons.kuniEB9B,
    name: "kuniEB9B",
    pack: IconPack.custom,
  ),
  "kuniEB9C": IconPickerIcon(
    data: FFIcons.kuniEB9C,
    name: "kuniEB9C",
    pack: IconPack.custom,
  ),
  "kuniEB9D": IconPickerIcon(
    data: FFIcons.kuniEB9D,
    name: "kuniEB9D",
    pack: IconPack.custom,
  ),
  "kuniEB9E": IconPickerIcon(
    data: FFIcons.kuniEB9E,
    name: "kuniEB9E",
    pack: IconPack.custom,
  ),
  "kuniEB9F": IconPickerIcon(
    data: FFIcons.kuniEB9F,
    name: "kuniEB9F",
    pack: IconPack.custom,
  ),
  "kuniEBA0": IconPickerIcon(
    data: FFIcons.kuniEBA0,
    name: "kuniEBA0",
    pack: IconPack.custom,
  ),
  "kuniEBA1": IconPickerIcon(
    data: FFIcons.kuniEBA1,
    name: "kuniEBA1",
    pack: IconPack.custom,
  ),
  "kuniEBA2": IconPickerIcon(
    data: FFIcons.kuniEBA2,
    name: "kuniEBA2",
    pack: IconPack.custom,
  ),
  "kuniEBA3": IconPickerIcon(
    data: FFIcons.kuniEBA3,
    name: "kuniEBA3",
    pack: IconPack.custom,
  ),
  "kuniEBA4": IconPickerIcon(
    data: FFIcons.kuniEBA4,
    name: "kuniEBA4",
    pack: IconPack.custom,
  ),
  "kuniEBA5": IconPickerIcon(
    data: FFIcons.kuniEBA5,
    name: "kuniEBA5",
    pack: IconPack.custom,
  ),
  "kuniEBA6": IconPickerIcon(
    data: FFIcons.kuniEBA6,
    name: "kuniEBA6",
    pack: IconPack.custom,
  ),
  "kuniEBA7": IconPickerIcon(
    data: FFIcons.kuniEBA7,
    name: "kuniEBA7",
    pack: IconPack.custom,
  ),
  "kuniEBA8": IconPickerIcon(
    data: FFIcons.kuniEBA8,
    name: "kuniEBA8",
    pack: IconPack.custom,
  ),
  "kuniEBA9": IconPickerIcon(
    data: FFIcons.kuniEBA9,
    name: "kuniEBA9",
    pack: IconPack.custom,
  ),
  "kuniEBAA": IconPickerIcon(
    data: FFIcons.kuniEBAA,
    name: "kuniEBAA",
    pack: IconPack.custom,
  ),
  "kuniEBAB": IconPickerIcon(
    data: FFIcons.kuniEBAB,
    name: "kuniEBAB",
    pack: IconPack.custom,
  ),
  "kuniEBAC": IconPickerIcon(
    data: FFIcons.kuniEBAC,
    name: "kuniEBAC",
    pack: IconPack.custom,
  ),
  "kuniEBAD": IconPickerIcon(
    data: FFIcons.kuniEBAD,
    name: "kuniEBAD",
    pack: IconPack.custom,
  ),
  "kuniEBAE": IconPickerIcon(
    data: FFIcons.kuniEBAE,
    name: "kuniEBAE",
    pack: IconPack.custom,
  ),
  "kuniEBAF": IconPickerIcon(
    data: FFIcons.kuniEBAF,
    name: "kuniEBAF",
    pack: IconPack.custom,
  ),
  "kuniEBB0": IconPickerIcon(
    data: FFIcons.kuniEBB0,
    name: "kuniEBB0",
    pack: IconPack.custom,
  ),
  "kuniEBB1": IconPickerIcon(
    data: FFIcons.kuniEBB1,
    name: "kuniEBB1",
    pack: IconPack.custom,
  ),
  "kuniEBB2": IconPickerIcon(
    data: FFIcons.kuniEBB2,
    name: "kuniEBB2",
    pack: IconPack.custom,
  ),
  "kuniEBB3": IconPickerIcon(
    data: FFIcons.kuniEBB3,
    name: "kuniEBB3",
    pack: IconPack.custom,
  ),
  "kuniEBB4": IconPickerIcon(
    data: FFIcons.kuniEBB4,
    name: "kuniEBB4",
    pack: IconPack.custom,
  ),
  "kuniEBB5": IconPickerIcon(
    data: FFIcons.kuniEBB5,
    name: "kuniEBB5",
    pack: IconPack.custom,
  ),
  "kuniEBB6": IconPickerIcon(
    data: FFIcons.kuniEBB6,
    name: "kuniEBB6",
    pack: IconPack.custom,
  ),
  "kuniEBB7": IconPickerIcon(
    data: FFIcons.kuniEBB7,
    name: "kuniEBB7",
    pack: IconPack.custom,
  ),
  "kuniEBB8": IconPickerIcon(
    data: FFIcons.kuniEBB8,
    name: "kuniEBB8",
    pack: IconPack.custom,
  ),
  "kuniEBB9": IconPickerIcon(
    data: FFIcons.kuniEBB9,
    name: "kuniEBB9",
    pack: IconPack.custom,
  ),
  "kuniEBBA": IconPickerIcon(
    data: FFIcons.kuniEBBA,
    name: "kuniEBBA",
    pack: IconPack.custom,
  ),
  "kuniEBBC": IconPickerIcon(
    data: FFIcons.kuniEBBC,
    name: "kuniEBBC",
    pack: IconPack.custom,
  ),
  "kuniEBBD": IconPickerIcon(
    data: FFIcons.kuniEBBD,
    name: "kuniEBBD",
    pack: IconPack.custom,
  ),
  "kuniEBBE": IconPickerIcon(
    data: FFIcons.kuniEBBE,
    name: "kuniEBBE",
    pack: IconPack.custom,
  ),
  "kuniEBBF": IconPickerIcon(
    data: FFIcons.kuniEBBF,
    name: "kuniEBBF",
    pack: IconPack.custom,
  ),
  "kuniEBC0": IconPickerIcon(
    data: FFIcons.kuniEBC0,
    name: "kuniEBC0",
    pack: IconPack.custom,
  ),
  "kuniEBC1": IconPickerIcon(
    data: FFIcons.kuniEBC1,
    name: "kuniEBC1",
    pack: IconPack.custom,
  ),
  "kuniEBC2": IconPickerIcon(
    data: FFIcons.kuniEBC2,
    name: "kuniEBC2",
    pack: IconPack.custom,
  ),
  "kuniEBC3": IconPickerIcon(
    data: FFIcons.kuniEBC3,
    name: "kuniEBC3",
    pack: IconPack.custom,
  ),
  "kuniEBC4": IconPickerIcon(
    data: FFIcons.kuniEBC4,
    name: "kuniEBC4",
    pack: IconPack.custom,
  ),
  "kuniEBC6": IconPickerIcon(
    data: FFIcons.kuniEBC6,
    name: "kuniEBC6",
    pack: IconPack.custom,
  ),
  "kuniEBC7": IconPickerIcon(
    data: FFIcons.kuniEBC7,
    name: "kuniEBC7",
    pack: IconPack.custom,
  ),
  "kuniEBC8": IconPickerIcon(
    data: FFIcons.kuniEBC8,
    name: "kuniEBC8",
    pack: IconPack.custom,
  ),
  "kuniEBC9": IconPickerIcon(
    data: FFIcons.kuniEBC9,
    name: "kuniEBC9",
    pack: IconPack.custom,
  ),
  "kuniEBCA": IconPickerIcon(
    data: FFIcons.kuniEBCA,
    name: "kuniEBCA",
    pack: IconPack.custom,
  ),
  "kuniEBCC": IconPickerIcon(
    data: FFIcons.kuniEBCC,
    name: "kuniEBCC",
    pack: IconPack.custom,
  ),
  "kuniEBCD": IconPickerIcon(
    data: FFIcons.kuniEBCD,
    name: "kuniEBCD",
    pack: IconPack.custom,
  ),
  "kuniEBCE": IconPickerIcon(
    data: FFIcons.kuniEBCE,
    name: "kuniEBCE",
    pack: IconPack.custom,
  ),
  "kuniEBCF": IconPickerIcon(
    data: FFIcons.kuniEBCF,
    name: "kuniEBCF",
    pack: IconPack.custom,
  ),
  "kuniEBD0": IconPickerIcon(
    data: FFIcons.kuniEBD0,
    name: "kuniEBD0",
    pack: IconPack.custom,
  ),
  "kuniEBD1": IconPickerIcon(
    data: FFIcons.kuniEBD1,
    name: "kuniEBD1",
    pack: IconPack.custom,
  ),
  "kuniEBD2": IconPickerIcon(
    data: FFIcons.kuniEBD2,
    name: "kuniEBD2",
    pack: IconPack.custom,
  ),
  "kuniEBD3": IconPickerIcon(
    data: FFIcons.kuniEBD3,
    name: "kuniEBD3",
    pack: IconPack.custom,
  ),
  "kuniEBD4": IconPickerIcon(
    data: FFIcons.kuniEBD4,
    name: "kuniEBD4",
    pack: IconPack.custom,
  ),
  "kuniEBD5": IconPickerIcon(
    data: FFIcons.kuniEBD5,
    name: "kuniEBD5",
    pack: IconPack.custom,
  ),
  "kuniEBD6": IconPickerIcon(
    data: FFIcons.kuniEBD6,
    name: "kuniEBD6",
    pack: IconPack.custom,
  ),
  "kuniEBD7": IconPickerIcon(
    data: FFIcons.kuniEBD7,
    name: "kuniEBD7",
    pack: IconPack.custom,
  ),
  "kuniEBD8": IconPickerIcon(
    data: FFIcons.kuniEBD8,
    name: "kuniEBD8",
    pack: IconPack.custom,
  ),
  "kuniEBD9": IconPickerIcon(
    data: FFIcons.kuniEBD9,
    name: "kuniEBD9",
    pack: IconPack.custom,
  ),
  "kuniEBDA": IconPickerIcon(
    data: FFIcons.kuniEBDA,
    name: "kuniEBDA",
    pack: IconPack.custom,
  ),
  "kuniEBDB": IconPickerIcon(
    data: FFIcons.kuniEBDB,
    name: "kuniEBDB",
    pack: IconPack.custom,
  ),
  "kuniEBDC": IconPickerIcon(
    data: FFIcons.kuniEBDC,
    name: "kuniEBDC",
    pack: IconPack.custom,
  ),
  "kuniEBDD": IconPickerIcon(
    data: FFIcons.kuniEBDD,
    name: "kuniEBDD",
    pack: IconPack.custom,
  ),
  "kuniEBDE": IconPickerIcon(
    data: FFIcons.kuniEBDE,
    name: "kuniEBDE",
    pack: IconPack.custom,
  ),
  "kuniEBDF": IconPickerIcon(
    data: FFIcons.kuniEBDF,
    name: "kuniEBDF",
    pack: IconPack.custom,
  ),
  "kuniEBE0": IconPickerIcon(
    data: FFIcons.kuniEBE0,
    name: "kuniEBE0",
    pack: IconPack.custom,
  ),
  "kuniEBE1": IconPickerIcon(
    data: FFIcons.kuniEBE1,
    name: "kuniEBE1",
    pack: IconPack.custom,
  ),
  "kuniEBE2": IconPickerIcon(
    data: FFIcons.kuniEBE2,
    name: "kuniEBE2",
    pack: IconPack.custom,
  ),
  "kuniEBE3": IconPickerIcon(
    data: FFIcons.kuniEBE3,
    name: "kuniEBE3",
    pack: IconPack.custom,
  ),
  "kuniEBE4": IconPickerIcon(
    data: FFIcons.kuniEBE4,
    name: "kuniEBE4",
    pack: IconPack.custom,
  ),
  "kuniEBE5": IconPickerIcon(
    data: FFIcons.kuniEBE5,
    name: "kuniEBE5",
    pack: IconPack.custom,
  ),
  "kuniEBE6": IconPickerIcon(
    data: FFIcons.kuniEBE6,
    name: "kuniEBE6",
    pack: IconPack.custom,
  ),
  "kuniEBE7": IconPickerIcon(
    data: FFIcons.kuniEBE7,
    name: "kuniEBE7",
    pack: IconPack.custom,
  ),
  "kuniEBE8": IconPickerIcon(
    data: FFIcons.kuniEBE8,
    name: "kuniEBE8",
    pack: IconPack.custom,
  ),
  "kuniEBE9": IconPickerIcon(
    data: FFIcons.kuniEBE9,
    name: "kuniEBE9",
    pack: IconPack.custom,
  ),
  "kuniEBEA": IconPickerIcon(
    data: FFIcons.kuniEBEA,
    name: "kuniEBEA",
    pack: IconPack.custom,
  ),
  "kuniEBEB": IconPickerIcon(
    data: FFIcons.kuniEBEB,
    name: "kuniEBEB",
    pack: IconPack.custom,
  ),
  "kuniEBEC": IconPickerIcon(
    data: FFIcons.kuniEBEC,
    name: "kuniEBEC",
    pack: IconPack.custom,
  ),
  "kuniEBED": IconPickerIcon(
    data: FFIcons.kuniEBED,
    name: "kuniEBED",
    pack: IconPack.custom,
  ),
  "kuniEBEE": IconPickerIcon(
    data: FFIcons.kuniEBEE,
    name: "kuniEBEE",
    pack: IconPack.custom,
  ),
  "kuniEBEF": IconPickerIcon(
    data: FFIcons.kuniEBEF,
    name: "kuniEBEF",
    pack: IconPack.custom,
  ),
  "kuniEBF0": IconPickerIcon(
    data: FFIcons.kuniEBF0,
    name: "kuniEBF0",
    pack: IconPack.custom,
  ),
  "kuniEBF1": IconPickerIcon(
    data: FFIcons.kuniEBF1,
    name: "kuniEBF1",
    pack: IconPack.custom,
  ),
  "kuniEBF2": IconPickerIcon(
    data: FFIcons.kuniEBF2,
    name: "kuniEBF2",
    pack: IconPack.custom,
  ),
  "kuniEBF3": IconPickerIcon(
    data: FFIcons.kuniEBF3,
    name: "kuniEBF3",
    pack: IconPack.custom,
  ),
  "kuniEBF4": IconPickerIcon(
    data: FFIcons.kuniEBF4,
    name: "kuniEBF4",
    pack: IconPack.custom,
  ),
  "kuniEBF5": IconPickerIcon(
    data: FFIcons.kuniEBF5,
    name: "kuniEBF5",
    pack: IconPack.custom,
  ),
  "kuniEBF6": IconPickerIcon(
    data: FFIcons.kuniEBF6,
    name: "kuniEBF6",
    pack: IconPack.custom,
  ),
  "kuniEBF7": IconPickerIcon(
    data: FFIcons.kuniEBF7,
    name: "kuniEBF7",
    pack: IconPack.custom,
  ),
  "kuniEBF8": IconPickerIcon(
    data: FFIcons.kuniEBF8,
    name: "kuniEBF8",
    pack: IconPack.custom,
  ),
  "kuniEC08": IconPickerIcon(
    data: FFIcons.kuniEC08,
    name: "kuniEC08",
    pack: IconPack.custom,
  ),
  "kuniEC09": IconPickerIcon(
    data: FFIcons.kuniEC09,
    name: "kuniEC09",
    pack: IconPack.custom,
  ),
  "kuniEC0A": IconPickerIcon(
    data: FFIcons.kuniEC0A,
    name: "kuniEC0A",
    pack: IconPack.custom,
  ),
  "kuniEC0B": IconPickerIcon(
    data: FFIcons.kuniEC0B,
    name: "kuniEC0B",
    pack: IconPack.custom,
  ),
  "kuniEC0C": IconPickerIcon(
    data: FFIcons.kuniEC0C,
    name: "kuniEC0C",
    pack: IconPack.custom,
  ),
  "kuniEC0D": IconPickerIcon(
    data: FFIcons.kuniEC0D,
    name: "kuniEC0D",
    pack: IconPack.custom,
  ),
  "kuniEC0E": IconPickerIcon(
    data: FFIcons.kuniEC0E,
    name: "kuniEC0E",
    pack: IconPack.custom,
  ),
  "kuniEC0F": IconPickerIcon(
    data: FFIcons.kuniEC0F,
    name: "kuniEC0F",
    pack: IconPack.custom,
  ),
  "kuniEC10": IconPickerIcon(
    data: FFIcons.kuniEC10,
    name: "kuniEC10",
    pack: IconPack.custom,
  ),
  "kuniEC11": IconPickerIcon(
    data: FFIcons.kuniEC11,
    name: "kuniEC11",
    pack: IconPack.custom,
  ),
  "kuniEC12": IconPickerIcon(
    data: FFIcons.kuniEC12,
    name: "kuniEC12",
    pack: IconPack.custom,
  ),
  "kuniEC13": IconPickerIcon(
    data: FFIcons.kuniEC13,
    name: "kuniEC13",
    pack: IconPack.custom,
  ),
  "kuniEC16": IconPickerIcon(
    data: FFIcons.kuniEC16,
    name: "kuniEC16",
    pack: IconPack.custom,
  ),
  "kuniEC17": IconPickerIcon(
    data: FFIcons.kuniEC17,
    name: "kuniEC17",
    pack: IconPack.custom,
  ),
  "kuniEC18": IconPickerIcon(
    data: FFIcons.kuniEC18,
    name: "kuniEC18",
    pack: IconPack.custom,
  ),
  "kuniEC1A": IconPickerIcon(
    data: FFIcons.kuniEC1A,
    name: "kuniEC1A",
    pack: IconPack.custom,
  ),
  "kuniEC1B": IconPickerIcon(
    data: FFIcons.kuniEC1B,
    name: "kuniEC1B",
    pack: IconPack.custom,
  ),
  "kuniEC1C": IconPickerIcon(
    data: FFIcons.kuniEC1C,
    name: "kuniEC1C",
    pack: IconPack.custom,
  ),
  "kuniECB6": IconPickerIcon(
    data: FFIcons.kuniECB6,
    name: "kuniECB6",
    pack: IconPack.custom,
  ),
  "kuniECB7": IconPickerIcon(
    data: FFIcons.kuniECB7,
    name: "kuniECB7",
    pack: IconPack.custom,
  ),
  "kuniECB8": IconPickerIcon(
    data: FFIcons.kuniECB8,
    name: "kuniECB8",
    pack: IconPack.custom,
  ),
  "kuniECB9": IconPickerIcon(
    data: FFIcons.kuniECB9,
    name: "kuniECB9",
    pack: IconPack.custom,
  ),
  "kuniECBA": IconPickerIcon(
    data: FFIcons.kuniECBA,
    name: "kuniECBA",
    pack: IconPack.custom,
  ),
  "kuniECBB": IconPickerIcon(
    data: FFIcons.kuniECBB,
    name: "kuniECBB",
    pack: IconPack.custom,
  ),
  "kuniECBC": IconPickerIcon(
    data: FFIcons.kuniECBC,
    name: "kuniECBC",
    pack: IconPack.custom,
  ),
  "kuniECBD": IconPickerIcon(
    data: FFIcons.kuniECBD,
    name: "kuniECBD",
    pack: IconPack.custom,
  ),
  "kuniECBE": IconPickerIcon(
    data: FFIcons.kuniECBE,
    name: "kuniECBE",
    pack: IconPack.custom,
  ),
  "kuniECBF": IconPickerIcon(
    data: FFIcons.kuniECBF,
    name: "kuniECBF",
    pack: IconPack.custom,
  ),
  "kuniECC0": IconPickerIcon(
    data: FFIcons.kuniECC0,
    name: "kuniECC0",
    pack: IconPack.custom,
  ),
  "kuniECC1": IconPickerIcon(
    data: FFIcons.kuniECC1,
    name: "kuniECC1",
    pack: IconPack.custom,
  ),
  "kuniECC2": IconPickerIcon(
    data: FFIcons.kuniECC2,
    name: "kuniECC2",
    pack: IconPack.custom,
  ),
  "kuniECC3": IconPickerIcon(
    data: FFIcons.kuniECC3,
    name: "kuniECC3",
    pack: IconPack.custom,
  ),
  "kuniECC4": IconPickerIcon(
    data: FFIcons.kuniECC4,
    name: "kuniECC4",
    pack: IconPack.custom,
  ),
  "kuniECC5": IconPickerIcon(
    data: FFIcons.kuniECC5,
    name: "kuniECC5",
    pack: IconPack.custom,
  ),
  "kuniECC6": IconPickerIcon(
    data: FFIcons.kuniECC6,
    name: "kuniECC6",
    pack: IconPack.custom,
  ),
  "kuniECC7": IconPickerIcon(
    data: FFIcons.kuniECC7,
    name: "kuniECC7",
    pack: IconPack.custom,
  ),
  "kuniECC8": IconPickerIcon(
    data: FFIcons.kuniECC8,
    name: "kuniECC8",
    pack: IconPack.custom,
  ),
  "kuniECC9": IconPickerIcon(
    data: FFIcons.kuniECC9,
    name: "kuniECC9",
    pack: IconPack.custom,
  ),
  "kuniECCA": IconPickerIcon(
    data: FFIcons.kuniECCA,
    name: "kuniECCA",
    pack: IconPack.custom,
  ),
  "kuniECCB": IconPickerIcon(
    data: FFIcons.kuniECCB,
    name: "kuniECCB",
    pack: IconPack.custom,
  ),
  "kuniECCC": IconPickerIcon(
    data: FFIcons.kuniECCC,
    name: "kuniECCC",
    pack: IconPack.custom,
  ),
  "kuniECCD": IconPickerIcon(
    data: FFIcons.kuniECCD,
    name: "kuniECCD",
    pack: IconPack.custom,
  ),
  "kuniECCE": IconPickerIcon(
    data: FFIcons.kuniECCE,
    name: "kuniECCE",
    pack: IconPack.custom,
  ),
  "kuniECCF": IconPickerIcon(
    data: FFIcons.kuniECCF,
    name: "kuniECCF",
    pack: IconPack.custom,
  ),
  "kuniECD0": IconPickerIcon(
    data: FFIcons.kuniECD0,
    name: "kuniECD0",
    pack: IconPack.custom,
  ),
  "kuniECD1": IconPickerIcon(
    data: FFIcons.kuniECD1,
    name: "kuniECD1",
    pack: IconPack.custom,
  ),
  "kuniECD2": IconPickerIcon(
    data: FFIcons.kuniECD2,
    name: "kuniECD2",
    pack: IconPack.custom,
  ),
  "kuniECD3": IconPickerIcon(
    data: FFIcons.kuniECD3,
    name: "kuniECD3",
    pack: IconPack.custom,
  ),
  "kuniECD4": IconPickerIcon(
    data: FFIcons.kuniECD4,
    name: "kuniECD4",
    pack: IconPack.custom,
  ),
  "kuniECD5": IconPickerIcon(
    data: FFIcons.kuniECD5,
    name: "kuniECD5",
    pack: IconPack.custom,
  ),
  "kuniECD6": IconPickerIcon(
    data: FFIcons.kuniECD6,
    name: "kuniECD6",
    pack: IconPack.custom,
  ),
  "kuniECD7": IconPickerIcon(
    data: FFIcons.kuniECD7,
    name: "kuniECD7",
    pack: IconPack.custom,
  ),
  "kuniECD8": IconPickerIcon(
    data: FFIcons.kuniECD8,
    name: "kuniECD8",
    pack: IconPack.custom,
  ),
  "kuniECD9": IconPickerIcon(
    data: FFIcons.kuniECD9,
    name: "kuniECD9",
    pack: IconPack.custom,
  ),
  "kuniECDA": IconPickerIcon(
    data: FFIcons.kuniECDA,
    name: "kuniECDA",
    pack: IconPack.custom,
  ),
  "kuniECDB": IconPickerIcon(
    data: FFIcons.kuniECDB,
    name: "kuniECDB",
    pack: IconPack.custom,
  ),
  "kuniECDC": IconPickerIcon(
    data: FFIcons.kuniECDC,
    name: "kuniECDC",
    pack: IconPack.custom,
  ),
  "kuniECDD": IconPickerIcon(
    data: FFIcons.kuniECDD,
    name: "kuniECDD",
    pack: IconPack.custom,
  ),
  "kuniECDE": IconPickerIcon(
    data: FFIcons.kuniECDE,
    name: "kuniECDE",
    pack: IconPack.custom,
  ),
  "kuniECDF": IconPickerIcon(
    data: FFIcons.kuniECDF,
    name: "kuniECDF",
    pack: IconPack.custom,
  ),
  "kuniECE0": IconPickerIcon(
    data: FFIcons.kuniECE0,
    name: "kuniECE0",
    pack: IconPack.custom,
  ),
  "kuniECE1": IconPickerIcon(
    data: FFIcons.kuniECE1,
    name: "kuniECE1",
    pack: IconPack.custom,
  ),
  "kuniECE2": IconPickerIcon(
    data: FFIcons.kuniECE2,
    name: "kuniECE2",
    pack: IconPack.custom,
  ),
  "kuniECE3": IconPickerIcon(
    data: FFIcons.kuniECE3,
    name: "kuniECE3",
    pack: IconPack.custom,
  ),
  "kuniECE4": IconPickerIcon(
    data: FFIcons.kuniECE4,
    name: "kuniECE4",
    pack: IconPack.custom,
  ),
  "kuniECE5": IconPickerIcon(
    data: FFIcons.kuniECE5,
    name: "kuniECE5",
    pack: IconPack.custom,
  ),
  "kuniECE6": IconPickerIcon(
    data: FFIcons.kuniECE6,
    name: "kuniECE6",
    pack: IconPack.custom,
  ),
  "kuniECE7": IconPickerIcon(
    data: FFIcons.kuniECE7,
    name: "kuniECE7",
    pack: IconPack.custom,
  ),
  "kuniECE8": IconPickerIcon(
    data: FFIcons.kuniECE8,
    name: "kuniECE8",
    pack: IconPack.custom,
  ),
  "kuniECE9": IconPickerIcon(
    data: FFIcons.kuniECE9,
    name: "kuniECE9",
    pack: IconPack.custom,
  ),
  "kuniECEA": IconPickerIcon(
    data: FFIcons.kuniECEA,
    name: "kuniECEA",
    pack: IconPack.custom,
  ),
  "kuniECEB": IconPickerIcon(
    data: FFIcons.kuniECEB,
    name: "kuniECEB",
    pack: IconPack.custom,
  ),
  "kuniECEC": IconPickerIcon(
    data: FFIcons.kuniECEC,
    name: "kuniECEC",
    pack: IconPack.custom,
  ),
  "kuniECED": IconPickerIcon(
    data: FFIcons.kuniECED,
    name: "kuniECED",
    pack: IconPack.custom,
  ),
  "kuniECEE": IconPickerIcon(
    data: FFIcons.kuniECEE,
    name: "kuniECEE",
    pack: IconPack.custom,
  ),
  "kuniECEF": IconPickerIcon(
    data: FFIcons.kuniECEF,
    name: "kuniECEF",
    pack: IconPack.custom,
  ),
  "kuniECF0": IconPickerIcon(
    data: FFIcons.kuniECF0,
    name: "kuniECF0",
    pack: IconPack.custom,
  ),
  "kuniECF1": IconPickerIcon(
    data: FFIcons.kuniECF1,
    name: "kuniECF1",
    pack: IconPack.custom,
  ),
  "kuniECF2": IconPickerIcon(
    data: FFIcons.kuniECF2,
    name: "kuniECF2",
    pack: IconPack.custom,
  ),
  "kuniECF3": IconPickerIcon(
    data: FFIcons.kuniECF3,
    name: "kuniECF3",
    pack: IconPack.custom,
  ),
  "kuniECF4": IconPickerIcon(
    data: FFIcons.kuniECF4,
    name: "kuniECF4",
    pack: IconPack.custom,
  ),
  "kuniECF5": IconPickerIcon(
    data: FFIcons.kuniECF5,
    name: "kuniECF5",
    pack: IconPack.custom,
  ),
  "kuniECF6": IconPickerIcon(
    data: FFIcons.kuniECF6,
    name: "kuniECF6",
    pack: IconPack.custom,
  ),
  "kuniECF7": IconPickerIcon(
    data: FFIcons.kuniECF7,
    name: "kuniECF7",
    pack: IconPack.custom,
  ),
  "kuniECF8": IconPickerIcon(
    data: FFIcons.kuniECF8,
    name: "kuniECF8",
    pack: IconPack.custom,
  ),
  "kuniECF9": IconPickerIcon(
    data: FFIcons.kuniECF9,
    name: "kuniECF9",
    pack: IconPack.custom,
  ),
  "kuniECFA": IconPickerIcon(
    data: FFIcons.kuniECFA,
    name: "kuniECFA",
    pack: IconPack.custom,
  ),
  "kuniECFB": IconPickerIcon(
    data: FFIcons.kuniECFB,
    name: "kuniECFB",
    pack: IconPack.custom,
  ),
  "kuniECFC": IconPickerIcon(
    data: FFIcons.kuniECFC,
    name: "kuniECFC",
    pack: IconPack.custom,
  ),
  "kuniECFD": IconPickerIcon(
    data: FFIcons.kuniECFD,
    name: "kuniECFD",
    pack: IconPack.custom,
  ),
  "kuniECFE": IconPickerIcon(
    data: FFIcons.kuniECFE,
    name: "kuniECFE",
    pack: IconPack.custom,
  ),
  "kuniECFF": IconPickerIcon(
    data: FFIcons.kuniECFF,
    name: "kuniECFF",
    pack: IconPack.custom,
  ),
  "kuniED00": IconPickerIcon(
    data: FFIcons.kuniED00,
    name: "kuniED00",
    pack: IconPack.custom,
  ),
  "kuniED01": IconPickerIcon(
    data: FFIcons.kuniED01,
    name: "kuniED01",
    pack: IconPack.custom,
  ),
  "kuniED02": IconPickerIcon(
    data: FFIcons.kuniED02,
    name: "kuniED02",
    pack: IconPack.custom,
  ),
  "kuniED03": IconPickerIcon(
    data: FFIcons.kuniED03,
    name: "kuniED03",
    pack: IconPack.custom,
  ),
  "kuniED04": IconPickerIcon(
    data: FFIcons.kuniED04,
    name: "kuniED04",
    pack: IconPack.custom,
  ),
  "kuniED05": IconPickerIcon(
    data: FFIcons.kuniED05,
    name: "kuniED05",
    pack: IconPack.custom,
  ),
  "kuniED06": IconPickerIcon(
    data: FFIcons.kuniED06,
    name: "kuniED06",
    pack: IconPack.custom,
  ),
  "kuniED07": IconPickerIcon(
    data: FFIcons.kuniED07,
    name: "kuniED07",
    pack: IconPack.custom,
  ),
  "kuniED08": IconPickerIcon(
    data: FFIcons.kuniED08,
    name: "kuniED08",
    pack: IconPack.custom,
  ),
  "kuniED09": IconPickerIcon(
    data: FFIcons.kuniED09,
    name: "kuniED09",
    pack: IconPack.custom,
  ),
  "kuniED0A": IconPickerIcon(
    data: FFIcons.kuniED0A,
    name: "kuniED0A",
    pack: IconPack.custom,
  ),
  "kuniED0B": IconPickerIcon(
    data: FFIcons.kuniED0B,
    name: "kuniED0B",
    pack: IconPack.custom,
  ),
  "kuniED0C": IconPickerIcon(
    data: FFIcons.kuniED0C,
    name: "kuniED0C",
    pack: IconPack.custom,
  ),
  "kuniED0D": IconPickerIcon(
    data: FFIcons.kuniED0D,
    name: "kuniED0D",
    pack: IconPack.custom,
  ),
  "kuniED0E": IconPickerIcon(
    data: FFIcons.kuniED0E,
    name: "kuniED0E",
    pack: IconPack.custom,
  ),
  "kuniED0F": IconPickerIcon(
    data: FFIcons.kuniED0F,
    name: "kuniED0F",
    pack: IconPack.custom,
  ),
  "kuniED10": IconPickerIcon(
    data: FFIcons.kuniED10,
    name: "kuniED10",
    pack: IconPack.custom,
  ),
  "kuniED11": IconPickerIcon(
    data: FFIcons.kuniED11,
    name: "kuniED11",
    pack: IconPack.custom,
  ),
  "kuniED12": IconPickerIcon(
    data: FFIcons.kuniED12,
    name: "kuniED12",
    pack: IconPack.custom,
  ),
  "kuniED13": IconPickerIcon(
    data: FFIcons.kuniED13,
    name: "kuniED13",
    pack: IconPack.custom,
  ),
  "kuniED14": IconPickerIcon(
    data: FFIcons.kuniED14,
    name: "kuniED14",
    pack: IconPack.custom,
  ),
  "kuniED15": IconPickerIcon(
    data: FFIcons.kuniED15,
    name: "kuniED15",
    pack: IconPack.custom,
  ),
  "kuniED16": IconPickerIcon(
    data: FFIcons.kuniED16,
    name: "kuniED16",
    pack: IconPack.custom,
  ),
  "kuniED17": IconPickerIcon(
    data: FFIcons.kuniED17,
    name: "kuniED17",
    pack: IconPack.custom,
  ),
  "kuniED18": IconPickerIcon(
    data: FFIcons.kuniED18,
    name: "kuniED18",
    pack: IconPack.custom,
  ),
  "kuniED19": IconPickerIcon(
    data: FFIcons.kuniED19,
    name: "kuniED19",
    pack: IconPack.custom,
  ),
  "kuniED1A": IconPickerIcon(
    data: FFIcons.kuniED1A,
    name: "kuniED1A",
    pack: IconPack.custom,
  ),
  "kuniED1B": IconPickerIcon(
    data: FFIcons.kuniED1B,
    name: "kuniED1B",
    pack: IconPack.custom,
  ),
  "kuniED1C": IconPickerIcon(
    data: FFIcons.kuniED1C,
    name: "kuniED1C",
    pack: IconPack.custom,
  ),
  "kuniED1D": IconPickerIcon(
    data: FFIcons.kuniED1D,
    name: "kuniED1D",
    pack: IconPack.custom,
  ),
  "kuniED1E": IconPickerIcon(
    data: FFIcons.kuniED1E,
    name: "kuniED1E",
    pack: IconPack.custom,
  ),
  "kuniED1F": IconPickerIcon(
    data: FFIcons.kuniED1F,
    name: "kuniED1F",
    pack: IconPack.custom,
  ),
  "kuniED20": IconPickerIcon(
    data: FFIcons.kuniED20,
    name: "kuniED20",
    pack: IconPack.custom,
  ),
  "kuniED21": IconPickerIcon(
    data: FFIcons.kuniED21,
    name: "kuniED21",
    pack: IconPack.custom,
  ),
  "kuniED22": IconPickerIcon(
    data: FFIcons.kuniED22,
    name: "kuniED22",
    pack: IconPack.custom,
  ),
  "kuniED23": IconPickerIcon(
    data: FFIcons.kuniED23,
    name: "kuniED23",
    pack: IconPack.custom,
  ),
  "kuniED24": IconPickerIcon(
    data: FFIcons.kuniED24,
    name: "kuniED24",
    pack: IconPack.custom,
  ),
  "kuniED25": IconPickerIcon(
    data: FFIcons.kuniED25,
    name: "kuniED25",
    pack: IconPack.custom,
  ),
  "kuniED26": IconPickerIcon(
    data: FFIcons.kuniED26,
    name: "kuniED26",
    pack: IconPack.custom,
  ),
  "kuniED27": IconPickerIcon(
    data: FFIcons.kuniED27,
    name: "kuniED27",
    pack: IconPack.custom,
  ),
  "kuniED28": IconPickerIcon(
    data: FFIcons.kuniED28,
    name: "kuniED28",
    pack: IconPack.custom,
  ),
  "kuniED29": IconPickerIcon(
    data: FFIcons.kuniED29,
    name: "kuniED29",
    pack: IconPack.custom,
  ),
  "kuniED2A": IconPickerIcon(
    data: FFIcons.kuniED2A,
    name: "kuniED2A",
    pack: IconPack.custom,
  ),
  "kuniED2B": IconPickerIcon(
    data: FFIcons.kuniED2B,
    name: "kuniED2B",
    pack: IconPack.custom,
  ),
  "kuniED2C": IconPickerIcon(
    data: FFIcons.kuniED2C,
    name: "kuniED2C",
    pack: IconPack.custom,
  ),
  "kuniED2D": IconPickerIcon(
    data: FFIcons.kuniED2D,
    name: "kuniED2D",
    pack: IconPack.custom,
  ),
  "kuniED2E": IconPickerIcon(
    data: FFIcons.kuniED2E,
    name: "kuniED2E",
    pack: IconPack.custom,
  ),
  "kuniED2F": IconPickerIcon(
    data: FFIcons.kuniED2F,
    name: "kuniED2F",
    pack: IconPack.custom,
  ),
  "kuniED30": IconPickerIcon(
    data: FFIcons.kuniED30,
    name: "kuniED30",
    pack: IconPack.custom,
  ),
  "kuniED31": IconPickerIcon(
    data: FFIcons.kuniED31,
    name: "kuniED31",
    pack: IconPack.custom,
  ),
  "kuniED32": IconPickerIcon(
    data: FFIcons.kuniED32,
    name: "kuniED32",
    pack: IconPack.custom,
  ),
  "kuniED33": IconPickerIcon(
    data: FFIcons.kuniED33,
    name: "kuniED33",
    pack: IconPack.custom,
  ),
  "kuniED34": IconPickerIcon(
    data: FFIcons.kuniED34,
    name: "kuniED34",
    pack: IconPack.custom,
  ),
  "kuniED35": IconPickerIcon(
    data: FFIcons.kuniED35,
    name: "kuniED35",
    pack: IconPack.custom,
  ),
  "kuniED36": IconPickerIcon(
    data: FFIcons.kuniED36,
    name: "kuniED36",
    pack: IconPack.custom,
  ),
  "kuniED37": IconPickerIcon(
    data: FFIcons.kuniED37,
    name: "kuniED37",
    pack: IconPack.custom,
  ),
  "kuniED38": IconPickerIcon(
    data: FFIcons.kuniED38,
    name: "kuniED38",
    pack: IconPack.custom,
  ),
  "kuniED39": IconPickerIcon(
    data: FFIcons.kuniED39,
    name: "kuniED39",
    pack: IconPack.custom,
  ),
  "kuniED3A": IconPickerIcon(
    data: FFIcons.kuniED3A,
    name: "kuniED3A",
    pack: IconPack.custom,
  ),
  "kuniED3B": IconPickerIcon(
    data: FFIcons.kuniED3B,
    name: "kuniED3B",
    pack: IconPack.custom,
  ),
  "kuniED3C": IconPickerIcon(
    data: FFIcons.kuniED3C,
    name: "kuniED3C",
    pack: IconPack.custom,
  ),
  "kuniED3D": IconPickerIcon(
    data: FFIcons.kuniED3D,
    name: "kuniED3D",
    pack: IconPack.custom,
  ),
  "kuniED3E": IconPickerIcon(
    data: FFIcons.kuniED3E,
    name: "kuniED3E",
    pack: IconPack.custom,
  ),
  "kuniED3F": IconPickerIcon(
    data: FFIcons.kuniED3F,
    name: "kuniED3F",
    pack: IconPack.custom,
  ),
  "kuniED40": IconPickerIcon(
    data: FFIcons.kuniED40,
    name: "kuniED40",
    pack: IconPack.custom,
  ),
  "kuniED41": IconPickerIcon(
    data: FFIcons.kuniED41,
    name: "kuniED41",
    pack: IconPack.custom,
  ),
  "kuniED42": IconPickerIcon(
    data: FFIcons.kuniED42,
    name: "kuniED42",
    pack: IconPack.custom,
  ),
  "kuniED43": IconPickerIcon(
    data: FFIcons.kuniED43,
    name: "kuniED43",
    pack: IconPack.custom,
  ),
  "kuniED44": IconPickerIcon(
    data: FFIcons.kuniED44,
    name: "kuniED44",
    pack: IconPack.custom,
  ),
  "kuniED45": IconPickerIcon(
    data: FFIcons.kuniED45,
    name: "kuniED45",
    pack: IconPack.custom,
  ),
  "kuniED46": IconPickerIcon(
    data: FFIcons.kuniED46,
    name: "kuniED46",
    pack: IconPack.custom,
  ),
  "kuniED47": IconPickerIcon(
    data: FFIcons.kuniED47,
    name: "kuniED47",
    pack: IconPack.custom,
  ),
  "kuniED48": IconPickerIcon(
    data: FFIcons.kuniED48,
    name: "kuniED48",
    pack: IconPack.custom,
  ),
  "kuniED49": IconPickerIcon(
    data: FFIcons.kuniED49,
    name: "kuniED49",
    pack: IconPack.custom,
  ),
  "kuniED4A": IconPickerIcon(
    data: FFIcons.kuniED4A,
    name: "kuniED4A",
    pack: IconPack.custom,
  ),
  "kuniED4B": IconPickerIcon(
    data: FFIcons.kuniED4B,
    name: "kuniED4B",
    pack: IconPack.custom,
  ),
  "kuniED4C": IconPickerIcon(
    data: FFIcons.kuniED4C,
    name: "kuniED4C",
    pack: IconPack.custom,
  ),
  "kuniED4D": IconPickerIcon(
    data: FFIcons.kuniED4D,
    name: "kuniED4D",
    pack: IconPack.custom,
  ),
  "kuniED4E": IconPickerIcon(
    data: FFIcons.kuniED4E,
    name: "kuniED4E",
    pack: IconPack.custom,
  ),
  "kuniED4F": IconPickerIcon(
    data: FFIcons.kuniED4F,
    name: "kuniED4F",
    pack: IconPack.custom,
  ),
  "kuniED50": IconPickerIcon(
    data: FFIcons.kuniED50,
    name: "kuniED50",
    pack: IconPack.custom,
  ),
  "kuniED51": IconPickerIcon(
    data: FFIcons.kuniED51,
    name: "kuniED51",
    pack: IconPack.custom,
  ),
  "kuniED52": IconPickerIcon(
    data: FFIcons.kuniED52,
    name: "kuniED52",
    pack: IconPack.custom,
  ),
  "kuniED53": IconPickerIcon(
    data: FFIcons.kuniED53,
    name: "kuniED53",
    pack: IconPack.custom,
  ),
  "kuniED54": IconPickerIcon(
    data: FFIcons.kuniED54,
    name: "kuniED54",
    pack: IconPack.custom,
  ),
  "kuniED55": IconPickerIcon(
    data: FFIcons.kuniED55,
    name: "kuniED55",
    pack: IconPack.custom,
  ),
  "kuniED56": IconPickerIcon(
    data: FFIcons.kuniED56,
    name: "kuniED56",
    pack: IconPack.custom,
  ),
  "kuniED57": IconPickerIcon(
    data: FFIcons.kuniED57,
    name: "kuniED57",
    pack: IconPack.custom,
  ),
  "kuniED58": IconPickerIcon(
    data: FFIcons.kuniED58,
    name: "kuniED58",
    pack: IconPack.custom,
  ),
  "kuniED59": IconPickerIcon(
    data: FFIcons.kuniED59,
    name: "kuniED59",
    pack: IconPack.custom,
  ),
  "kuniED5A": IconPickerIcon(
    data: FFIcons.kuniED5A,
    name: "kuniED5A",
    pack: IconPack.custom,
  ),
  "kuniED5B": IconPickerIcon(
    data: FFIcons.kuniED5B,
    name: "kuniED5B",
    pack: IconPack.custom,
  ),
  "kuniED5C": IconPickerIcon(
    data: FFIcons.kuniED5C,
    name: "kuniED5C",
    pack: IconPack.custom,
  ),
  "kuniED5D": IconPickerIcon(
    data: FFIcons.kuniED5D,
    name: "kuniED5D",
    pack: IconPack.custom,
  ),
  "kuniED5E": IconPickerIcon(
    data: FFIcons.kuniED5E,
    name: "kuniED5E",
    pack: IconPack.custom,
  ),
  "kuniED5F": IconPickerIcon(
    data: FFIcons.kuniED5F,
    name: "kuniED5F",
    pack: IconPack.custom,
  ),
  "kuniED60": IconPickerIcon(
    data: FFIcons.kuniED60,
    name: "kuniED60",
    pack: IconPack.custom,
  ),
  "kuniED61": IconPickerIcon(
    data: FFIcons.kuniED61,
    name: "kuniED61",
    pack: IconPack.custom,
  ),
  "kuniED62": IconPickerIcon(
    data: FFIcons.kuniED62,
    name: "kuniED62",
    pack: IconPack.custom,
  ),
  "kuniED63": IconPickerIcon(
    data: FFIcons.kuniED63,
    name: "kuniED63",
    pack: IconPack.custom,
  ),
  "kuniED64": IconPickerIcon(
    data: FFIcons.kuniED64,
    name: "kuniED64",
    pack: IconPack.custom,
  ),
  "kuniED65": IconPickerIcon(
    data: FFIcons.kuniED65,
    name: "kuniED65",
    pack: IconPack.custom,
  ),
  "kuniED66": IconPickerIcon(
    data: FFIcons.kuniED66,
    name: "kuniED66",
    pack: IconPack.custom,
  ),
  "kuniED67": IconPickerIcon(
    data: FFIcons.kuniED67,
    name: "kuniED67",
    pack: IconPack.custom,
  ),
  "kuniED68": IconPickerIcon(
    data: FFIcons.kuniED68,
    name: "kuniED68",
    pack: IconPack.custom,
  ),
  "kuniED69": IconPickerIcon(
    data: FFIcons.kuniED69,
    name: "kuniED69",
    pack: IconPack.custom,
  ),
  "kuniED6A": IconPickerIcon(
    data: FFIcons.kuniED6A,
    name: "kuniED6A",
    pack: IconPack.custom,
  ),
  "kuniED6B": IconPickerIcon(
    data: FFIcons.kuniED6B,
    name: "kuniED6B",
    pack: IconPack.custom,
  ),
  "kuniED6C": IconPickerIcon(
    data: FFIcons.kuniED6C,
    name: "kuniED6C",
    pack: IconPack.custom,
  ),
  "kuniED6D": IconPickerIcon(
    data: FFIcons.kuniED6D,
    name: "kuniED6D",
    pack: IconPack.custom,
  ),
  "kuniED6E": IconPickerIcon(
    data: FFIcons.kuniED6E,
    name: "kuniED6E",
    pack: IconPack.custom,
  ),
  "kuniED6F": IconPickerIcon(
    data: FFIcons.kuniED6F,
    name: "kuniED6F",
    pack: IconPack.custom,
  ),
  "kuniED70": IconPickerIcon(
    data: FFIcons.kuniED70,
    name: "kuniED70",
    pack: IconPack.custom,
  ),
  "kuniED71": IconPickerIcon(
    data: FFIcons.kuniED71,
    name: "kuniED71",
    pack: IconPack.custom,
  ),
  "kuniED72": IconPickerIcon(
    data: FFIcons.kuniED72,
    name: "kuniED72",
    pack: IconPack.custom,
  ),
  "kuniED73": IconPickerIcon(
    data: FFIcons.kuniED73,
    name: "kuniED73",
    pack: IconPack.custom,
  ),
  "kuniED74": IconPickerIcon(
    data: FFIcons.kuniED74,
    name: "kuniED74",
    pack: IconPack.custom,
  ),
  "kuniED75": IconPickerIcon(
    data: FFIcons.kuniED75,
    name: "kuniED75",
    pack: IconPack.custom,
  ),
  "kuniED76": IconPickerIcon(
    data: FFIcons.kuniED76,
    name: "kuniED76",
    pack: IconPack.custom,
  ),
  "kuniED77": IconPickerIcon(
    data: FFIcons.kuniED77,
    name: "kuniED77",
    pack: IconPack.custom,
  ),
  "kuniED78": IconPickerIcon(
    data: FFIcons.kuniED78,
    name: "kuniED78",
    pack: IconPack.custom,
  ),
  "kuniED79": IconPickerIcon(
    data: FFIcons.kuniED79,
    name: "kuniED79",
    pack: IconPack.custom,
  ),
  "kuniED7A": IconPickerIcon(
    data: FFIcons.kuniED7A,
    name: "kuniED7A",
    pack: IconPack.custom,
  ),
  "kuniED7B": IconPickerIcon(
    data: FFIcons.kuniED7B,
    name: "kuniED7B",
    pack: IconPack.custom,
  ),
  "kuniED7C": IconPickerIcon(
    data: FFIcons.kuniED7C,
    name: "kuniED7C",
    pack: IconPack.custom,
  ),
  "kuniED7D": IconPickerIcon(
    data: FFIcons.kuniED7D,
    name: "kuniED7D",
    pack: IconPack.custom,
  ),
  "kuniED7E": IconPickerIcon(
    data: FFIcons.kuniED7E,
    name: "kuniED7E",
    pack: IconPack.custom,
  ),
  "kuniED7F": IconPickerIcon(
    data: FFIcons.kuniED7F,
    name: "kuniED7F",
    pack: IconPack.custom,
  ),
  "kuniED80": IconPickerIcon(
    data: FFIcons.kuniED80,
    name: "kuniED80",
    pack: IconPack.custom,
  ),
  "kuniED81": IconPickerIcon(
    data: FFIcons.kuniED81,
    name: "kuniED81",
    pack: IconPack.custom,
  ),
  "kuniED82": IconPickerIcon(
    data: FFIcons.kuniED82,
    name: "kuniED82",
    pack: IconPack.custom,
  ),
  "kuniED83": IconPickerIcon(
    data: FFIcons.kuniED83,
    name: "kuniED83",
    pack: IconPack.custom,
  ),
  "kuniED84": IconPickerIcon(
    data: FFIcons.kuniED84,
    name: "kuniED84",
    pack: IconPack.custom,
  ),
  "kuniED85": IconPickerIcon(
    data: FFIcons.kuniED85,
    name: "kuniED85",
    pack: IconPack.custom,
  ),
  "kuniED86": IconPickerIcon(
    data: FFIcons.kuniED86,
    name: "kuniED86",
    pack: IconPack.custom,
  ),
  "kuniED87": IconPickerIcon(
    data: FFIcons.kuniED87,
    name: "kuniED87",
    pack: IconPack.custom,
  ),
  "kuniED88": IconPickerIcon(
    data: FFIcons.kuniED88,
    name: "kuniED88",
    pack: IconPack.custom,
  ),
  "kuniED89": IconPickerIcon(
    data: FFIcons.kuniED89,
    name: "kuniED89",
    pack: IconPack.custom,
  ),
  "kuniED8A": IconPickerIcon(
    data: FFIcons.kuniED8A,
    name: "kuniED8A",
    pack: IconPack.custom,
  ),
  "kuniED8B": IconPickerIcon(
    data: FFIcons.kuniED8B,
    name: "kuniED8B",
    pack: IconPack.custom,
  ),
  "kuniED8C": IconPickerIcon(
    data: FFIcons.kuniED8C,
    name: "kuniED8C",
    pack: IconPack.custom,
  ),
  "kuniED8D": IconPickerIcon(
    data: FFIcons.kuniED8D,
    name: "kuniED8D",
    pack: IconPack.custom,
  ),
  "kuniED8E": IconPickerIcon(
    data: FFIcons.kuniED8E,
    name: "kuniED8E",
    pack: IconPack.custom,
  ),
  "kuniED8F": IconPickerIcon(
    data: FFIcons.kuniED8F,
    name: "kuniED8F",
    pack: IconPack.custom,
  ),
  "kuniED90": IconPickerIcon(
    data: FFIcons.kuniED90,
    name: "kuniED90",
    pack: IconPack.custom,
  ),
  "kuniED91": IconPickerIcon(
    data: FFIcons.kuniED91,
    name: "kuniED91",
    pack: IconPack.custom,
  ),
  "kuniED92": IconPickerIcon(
    data: FFIcons.kuniED92,
    name: "kuniED92",
    pack: IconPack.custom,
  ),
  "kuniED93": IconPickerIcon(
    data: FFIcons.kuniED93,
    name: "kuniED93",
    pack: IconPack.custom,
  ),
  "kuniED94": IconPickerIcon(
    data: FFIcons.kuniED94,
    name: "kuniED94",
    pack: IconPack.custom,
  ),
  "kuniED95": IconPickerIcon(
    data: FFIcons.kuniED95,
    name: "kuniED95",
    pack: IconPack.custom,
  ),
  "kuniED96": IconPickerIcon(
    data: FFIcons.kuniED96,
    name: "kuniED96",
    pack: IconPack.custom,
  ),
  "kuniED97": IconPickerIcon(
    data: FFIcons.kuniED97,
    name: "kuniED97",
    pack: IconPack.custom,
  ),
  "kuniED98": IconPickerIcon(
    data: FFIcons.kuniED98,
    name: "kuniED98",
    pack: IconPack.custom,
  ),
  "kuniED99": IconPickerIcon(
    data: FFIcons.kuniED99,
    name: "kuniED99",
    pack: IconPack.custom,
  ),
  "kuniED9A": IconPickerIcon(
    data: FFIcons.kuniED9A,
    name: "kuniED9A",
    pack: IconPack.custom,
  ),
  "kuniED9B": IconPickerIcon(
    data: FFIcons.kuniED9B,
    name: "kuniED9B",
    pack: IconPack.custom,
  ),
  "kuniED9C": IconPickerIcon(
    data: FFIcons.kuniED9C,
    name: "kuniED9C",
    pack: IconPack.custom,
  ),
  "kuniED9D": IconPickerIcon(
    data: FFIcons.kuniED9D,
    name: "kuniED9D",
    pack: IconPack.custom,
  ),
  "kuniED9E": IconPickerIcon(
    data: FFIcons.kuniED9E,
    name: "kuniED9E",
    pack: IconPack.custom,
  ),
  "kuniED9F": IconPickerIcon(
    data: FFIcons.kuniED9F,
    name: "kuniED9F",
    pack: IconPack.custom,
  ),
  "kuniEDA0": IconPickerIcon(
    data: FFIcons.kuniEDA0,
    name: "kuniEDA0",
    pack: IconPack.custom,
  ),
  "kuniEDA1": IconPickerIcon(
    data: FFIcons.kuniEDA1,
    name: "kuniEDA1",
    pack: IconPack.custom,
  ),
  "kuniEDA2": IconPickerIcon(
    data: FFIcons.kuniEDA2,
    name: "kuniEDA2",
    pack: IconPack.custom,
  ),
  "kuniEDA3": IconPickerIcon(
    data: FFIcons.kuniEDA3,
    name: "kuniEDA3",
    pack: IconPack.custom,
  ),
  "kuniEDA4": IconPickerIcon(
    data: FFIcons.kuniEDA4,
    name: "kuniEDA4",
    pack: IconPack.custom,
  ),
  "kuniEDA5": IconPickerIcon(
    data: FFIcons.kuniEDA5,
    name: "kuniEDA5",
    pack: IconPack.custom,
  ),
  "kuniEDA6": IconPickerIcon(
    data: FFIcons.kuniEDA6,
    name: "kuniEDA6",
    pack: IconPack.custom,
  ),
  "kuniEDA7": IconPickerIcon(
    data: FFIcons.kuniEDA7,
    name: "kuniEDA7",
    pack: IconPack.custom,
  ),
  "kuniEDA8": IconPickerIcon(
    data: FFIcons.kuniEDA8,
    name: "kuniEDA8",
    pack: IconPack.custom,
  ),
  "kuniEDA9": IconPickerIcon(
    data: FFIcons.kuniEDA9,
    name: "kuniEDA9",
    pack: IconPack.custom,
  ),
  "kuniEDAA": IconPickerIcon(
    data: FFIcons.kuniEDAA,
    name: "kuniEDAA",
    pack: IconPack.custom,
  ),
  "kuniEDAB": IconPickerIcon(
    data: FFIcons.kuniEDAB,
    name: "kuniEDAB",
    pack: IconPack.custom,
  ),
  "kuniEDAC": IconPickerIcon(
    data: FFIcons.kuniEDAC,
    name: "kuniEDAC",
    pack: IconPack.custom,
  ),
  "kuniEDAD": IconPickerIcon(
    data: FFIcons.kuniEDAD,
    name: "kuniEDAD",
    pack: IconPack.custom,
  ),
  "kuniEDAE": IconPickerIcon(
    data: FFIcons.kuniEDAE,
    name: "kuniEDAE",
    pack: IconPack.custom,
  ),
  "kuniEDAF": IconPickerIcon(
    data: FFIcons.kuniEDAF,
    name: "kuniEDAF",
    pack: IconPack.custom,
  ),
  "kuniEDB0": IconPickerIcon(
    data: FFIcons.kuniEDB0,
    name: "kuniEDB0",
    pack: IconPack.custom,
  ),
  "kuniEDB1": IconPickerIcon(
    data: FFIcons.kuniEDB1,
    name: "kuniEDB1",
    pack: IconPack.custom,
  ),
  "kuniEDB2": IconPickerIcon(
    data: FFIcons.kuniEDB2,
    name: "kuniEDB2",
    pack: IconPack.custom,
  ),
  "kuniEDB3": IconPickerIcon(
    data: FFIcons.kuniEDB3,
    name: "kuniEDB3",
    pack: IconPack.custom,
  ),
  "kuniEDB4": IconPickerIcon(
    data: FFIcons.kuniEDB4,
    name: "kuniEDB4",
    pack: IconPack.custom,
  ),
  "kuniEDB5": IconPickerIcon(
    data: FFIcons.kuniEDB5,
    name: "kuniEDB5",
    pack: IconPack.custom,
  ),
  "kuniEDB6": IconPickerIcon(
    data: FFIcons.kuniEDB6,
    name: "kuniEDB6",
    pack: IconPack.custom,
  ),
  "kuniEDB7": IconPickerIcon(
    data: FFIcons.kuniEDB7,
    name: "kuniEDB7",
    pack: IconPack.custom,
  ),
  "kuniEDB8": IconPickerIcon(
    data: FFIcons.kuniEDB8,
    name: "kuniEDB8",
    pack: IconPack.custom,
  ),
  "kuniEDB9": IconPickerIcon(
    data: FFIcons.kuniEDB9,
    name: "kuniEDB9",
    pack: IconPack.custom,
  ),
  "kuniEDBA": IconPickerIcon(
    data: FFIcons.kuniEDBA,
    name: "kuniEDBA",
    pack: IconPack.custom,
  ),
  "kuniEDBB": IconPickerIcon(
    data: FFIcons.kuniEDBB,
    name: "kuniEDBB",
    pack: IconPack.custom,
  ),
  "kuniEDBC": IconPickerIcon(
    data: FFIcons.kuniEDBC,
    name: "kuniEDBC",
    pack: IconPack.custom,
  ),
  "kuniEDBD": IconPickerIcon(
    data: FFIcons.kuniEDBD,
    name: "kuniEDBD",
    pack: IconPack.custom,
  ),
  "kuniEDBE": IconPickerIcon(
    data: FFIcons.kuniEDBE,
    name: "kuniEDBE",
    pack: IconPack.custom,
  ),
  "kuniEDBF": IconPickerIcon(
    data: FFIcons.kuniEDBF,
    name: "kuniEDBF",
    pack: IconPack.custom,
  ),
  "kuniEDC0": IconPickerIcon(
    data: FFIcons.kuniEDC0,
    name: "kuniEDC0",
    pack: IconPack.custom,
  ),
  "kuniEDC1": IconPickerIcon(
    data: FFIcons.kuniEDC1,
    name: "kuniEDC1",
    pack: IconPack.custom,
  ),
  "kuniEDC2": IconPickerIcon(
    data: FFIcons.kuniEDC2,
    name: "kuniEDC2",
    pack: IconPack.custom,
  ),
  "kuniEDC3": IconPickerIcon(
    data: FFIcons.kuniEDC3,
    name: "kuniEDC3",
    pack: IconPack.custom,
  ),
  "kuniEDC4": IconPickerIcon(
    data: FFIcons.kuniEDC4,
    name: "kuniEDC4",
    pack: IconPack.custom,
  ),
  "kuniEDC5": IconPickerIcon(
    data: FFIcons.kuniEDC5,
    name: "kuniEDC5",
    pack: IconPack.custom,
  ),
  "kuniEDC6": IconPickerIcon(
    data: FFIcons.kuniEDC6,
    name: "kuniEDC6",
    pack: IconPack.custom,
  ),
  "kuniEDC7": IconPickerIcon(
    data: FFIcons.kuniEDC7,
    name: "kuniEDC7",
    pack: IconPack.custom,
  ),
  "kuniEDC9": IconPickerIcon(
    data: FFIcons.kuniEDC9,
    name: "kuniEDC9",
    pack: IconPack.custom,
  ),
  "kuniEDCA": IconPickerIcon(
    data: FFIcons.kuniEDCA,
    name: "kuniEDCA",
    pack: IconPack.custom,
  ),
  "kuniEDCB": IconPickerIcon(
    data: FFIcons.kuniEDCB,
    name: "kuniEDCB",
    pack: IconPack.custom,
  ),
  "kuniEDCC": IconPickerIcon(
    data: FFIcons.kuniEDCC,
    name: "kuniEDCC",
    pack: IconPack.custom,
  ),
  "kuniEDCD": IconPickerIcon(
    data: FFIcons.kuniEDCD,
    name: "kuniEDCD",
    pack: IconPack.custom,
  ),
  "kuniEDCE": IconPickerIcon(
    data: FFIcons.kuniEDCE,
    name: "kuniEDCE",
    pack: IconPack.custom,
  ),
  "kuniEDCF": IconPickerIcon(
    data: FFIcons.kuniEDCF,
    name: "kuniEDCF",
    pack: IconPack.custom,
  ),
  "kuniEDD0": IconPickerIcon(
    data: FFIcons.kuniEDD0,
    name: "kuniEDD0",
    pack: IconPack.custom,
  ),
  "kuniEDD1": IconPickerIcon(
    data: FFIcons.kuniEDD1,
    name: "kuniEDD1",
    pack: IconPack.custom,
  ),
  "kuniEDD2": IconPickerIcon(
    data: FFIcons.kuniEDD2,
    name: "kuniEDD2",
    pack: IconPack.custom,
  ),
  "kuniEDD3": IconPickerIcon(
    data: FFIcons.kuniEDD3,
    name: "kuniEDD3",
    pack: IconPack.custom,
  ),
  "kuniEDD4": IconPickerIcon(
    data: FFIcons.kuniEDD4,
    name: "kuniEDD4",
    pack: IconPack.custom,
  ),
  "kuniEDD5": IconPickerIcon(
    data: FFIcons.kuniEDD5,
    name: "kuniEDD5",
    pack: IconPack.custom,
  ),
  "kuniEDD6": IconPickerIcon(
    data: FFIcons.kuniEDD6,
    name: "kuniEDD6",
    pack: IconPack.custom,
  ),
  "kuniEDD7": IconPickerIcon(
    data: FFIcons.kuniEDD7,
    name: "kuniEDD7",
    pack: IconPack.custom,
  ),
  "kuniEDD8": IconPickerIcon(
    data: FFIcons.kuniEDD8,
    name: "kuniEDD8",
    pack: IconPack.custom,
  ),
  "kuniEDD9": IconPickerIcon(
    data: FFIcons.kuniEDD9,
    name: "kuniEDD9",
    pack: IconPack.custom,
  ),
  "kuniEDDA": IconPickerIcon(
    data: FFIcons.kuniEDDA,
    name: "kuniEDDA",
    pack: IconPack.custom,
  ),
  "kuniEDDB": IconPickerIcon(
    data: FFIcons.kuniEDDB,
    name: "kuniEDDB",
    pack: IconPack.custom,
  ),
  "kuniEDDC": IconPickerIcon(
    data: FFIcons.kuniEDDC,
    name: "kuniEDDC",
    pack: IconPack.custom,
  ),
  "kuniEDDD": IconPickerIcon(
    data: FFIcons.kuniEDDD,
    name: "kuniEDDD",
    pack: IconPack.custom,
  ),
  "kuniEDDE": IconPickerIcon(
    data: FFIcons.kuniEDDE,
    name: "kuniEDDE",
    pack: IconPack.custom,
  ),
  "kuniEDDF": IconPickerIcon(
    data: FFIcons.kuniEDDF,
    name: "kuniEDDF",
    pack: IconPack.custom,
  ),
  "kuniEDE1": IconPickerIcon(
    data: FFIcons.kuniEDE1,
    name: "kuniEDE1",
    pack: IconPack.custom,
  ),
  "kuniEDE2": IconPickerIcon(
    data: FFIcons.kuniEDE2,
    name: "kuniEDE2",
    pack: IconPack.custom,
  ),
  "kuniEDE3": IconPickerIcon(
    data: FFIcons.kuniEDE3,
    name: "kuniEDE3",
    pack: IconPack.custom,
  ),
  "kuniEDE4": IconPickerIcon(
    data: FFIcons.kuniEDE4,
    name: "kuniEDE4",
    pack: IconPack.custom,
  ),
  "kuniEDE5": IconPickerIcon(
    data: FFIcons.kuniEDE5,
    name: "kuniEDE5",
    pack: IconPack.custom,
  ),
  "kuniEDE6": IconPickerIcon(
    data: FFIcons.kuniEDE6,
    name: "kuniEDE6",
    pack: IconPack.custom,
  ),
  "kuniEDE7": IconPickerIcon(
    data: FFIcons.kuniEDE7,
    name: "kuniEDE7",
    pack: IconPack.custom,
  ),
  "kuniEDE8": IconPickerIcon(
    data: FFIcons.kuniEDE8,
    name: "kuniEDE8",
    pack: IconPack.custom,
  ),
  "kuniEDE9": IconPickerIcon(
    data: FFIcons.kuniEDE9,
    name: "kuniEDE9",
    pack: IconPack.custom,
  ),
  "kuniEDEB": IconPickerIcon(
    data: FFIcons.kuniEDEB,
    name: "kuniEDEB",
    pack: IconPack.custom,
  ),
  "kuniEDEC": IconPickerIcon(
    data: FFIcons.kuniEDEC,
    name: "kuniEDEC",
    pack: IconPack.custom,
  ),
  "kuniEDED": IconPickerIcon(
    data: FFIcons.kuniEDED,
    name: "kuniEDED",
    pack: IconPack.custom,
  ),
  "kuniEDEE": IconPickerIcon(
    data: FFIcons.kuniEDEE,
    name: "kuniEDEE",
    pack: IconPack.custom,
  ),
  "kuniEDEF": IconPickerIcon(
    data: FFIcons.kuniEDEF,
    name: "kuniEDEF",
    pack: IconPack.custom,
  ),
};

Future<String?> pickerIcon(BuildContext context) async {
  // Chama a função principal do IconPicker
  final selectedIcon = await showIconPicker(
    context,
    // Configuração de single picker
    configuration: SinglePickerConfiguration(
      preSelected: null, // Nenhum ícone pré-selecionado
      adaptiveDialog: true, // Dialog adaptativo (tela cheia no celular)
      showTooltips: true, // Mostrar tooltip quando passar o mouse (desktop)
      showSearchBar: true, // Exibir barra de busca
      customIconPack: allIcons,
      iconPickerShape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30),
      ),
      // Informe os packs de ícones que você quer:
      iconPackModes: [
        IconPack.material,
        IconPack.cupertino,
        IconPack.fontAwesomeIcons,
        IconPack.custom,
        IconPack.allMaterial,
        IconPack.lineAwesomeIcons,
      ],
      // Lógica de busca customizada
      searchComparator: (String search, IconPickerIcon icon) {
        final normalizedSearch = search.toLowerCase().replaceAll('_', ' ');
        final normalizedIconName = icon.name.toLowerCase().replaceAll('_', ' ');
        return normalizedIconName.contains(normalizedSearch);
      },
    ),
  );

  if (selectedIcon == null) {
    // Usuário cancelou ou não selecionou ícone
    return null;
  }

  // A partir do `selectedIcon.iconData`, coletamos:
  final codePoint = selectedIcon.data.codePoint;
  final fontFamily = selectedIcon.data.fontFamily ?? '';
  final matchTextDirection = selectedIcon.data.matchTextDirection;

  // Monta uma string no formato "codePoint,fontFamily,matchTextDirection"
  return '$codePoint,$fontFamily,$matchTextDirection';
}*/
