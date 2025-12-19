// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

// Set your widget name, define your parameter, and then add the
// boilerplate code using the green button on the right!

class IconCustom extends StatefulWidget {
  const IconCustom({
    super.key,
    this.width,
    this.height,
    this.iconString,
    this.iconSize,
    this.iconColor,
  });

  final double? width;
  final double? height;
  final String? iconString;
  final double? iconSize;
  final Color? iconColor;

  @override
  State<IconCustom> createState() => _IconCustomState();
}

class _IconCustomState extends State<IconCustom> {
  @override
  Widget build(BuildContext context) {
    return Container(); // Temporariamente retorna um container vazio para evitar erros
  }
}

/*
class IconCustom extends StatefulWidget {
  const IconCustom({
    super.key,
    this.width,
    this.height,
    this.iconString,
    this.iconSize,
    this.iconColor,
  });

  final double? width;
  final double? height;
  final String? iconString;
  final double? iconSize;
  final Color? iconColor;

  @override
  State<IconCustom> createState() => _IconCustomState();
}

class _IconCustomState extends State<IconCustom> {
  static const Map<String, IconData> iconMap = {
    'home': Icons.home,
    'person': Icons.person,
    'settings': Icons.settings,
    'alarm': Icons.alarm,
    'add': Icons.add,
    'delete': Icons.delete,
    'edit': Icons.edit,
    // Adicione aqui todos os ícones usados no seu projeto
  };

  @override
  Widget build(BuildContext context) {
    if (widget.iconString == null ||
        widget.iconSize == null ||
        widget.iconColor == null) {
      return Container();
    }

    IconData? iconData = iconMap[widget.iconString!];

    if (iconData == null) {
      return Text('Ícone inválido: ${widget.iconString}');
    }

    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: Icon(
        iconData,
        size: widget.iconSize!,
        color: widget.iconColor!,
      ),
    );
  }
}
*/
/*
class IconCustom extends StatefulWidget {
  const IconCustom({
    super.key,
    this.width,
    this.height,
    this.iconString,
    this.iconSize,
    this.iconColor,
  });

  final double? width;
  final double? height;
  final String? iconString;
  final double? iconSize;
  final Color? iconColor;

  @override
  State<IconCustom> createState() => _IconCustomState();
}

class _IconCustomState extends State<IconCustom> {
  @override
  Widget build(BuildContext context) {
    // Verifica se os dados necessários estão disponíveis
    if (widget.iconString == null ||
        widget.iconSize == null ||
        widget.iconColor == null) {
      return Container(); // Retorna um container vazio se algum dado for nulo
    }

    // Obtém o ícone a partir da string serializada usando a função deserializeIconData
    IconData iconData;
    try {
      iconData = deserializeIconData(widget.iconString!);
    } catch (e) {
      return Text(
          'Ícone inválido: ${e.toString()}'); // Retorna texto de erro se o ícone não for válido
    }

    // Define o ícone com as propriedades especificadas
    return Container(
      width: widget.width, // Usa a largura passada, ou padrão se nulo
      height: widget.height, // Usa a altura passada, ou padrão se nulo
      child: Icon(
        iconData,
        size: widget.iconSize ?? 36, // Define o tamanho do ícone
        color: widget.iconColor ?? Colors.black, // Define a cor do ícone
      ),
    );
  }
}

// Função para converter uma string serializada em IconData
IconData deserializeIconData(String serializedIconData) {
  List<String> parts = serializedIconData.split(',');
  if (parts.length < 3) {
    throw FormatException('Dados do ícone estão incompletos');
  }

  int codePoint = int.tryParse(parts[0]) ?? 0;
  String fontFamily = parts[1];
  bool matchTextDirection = parts[2].toLowerCase() == 'true';

  return IconData(
    codePoint,
    fontFamily: fontFamily,
    matchTextDirection: matchTextDirection,
  );
}
*/
