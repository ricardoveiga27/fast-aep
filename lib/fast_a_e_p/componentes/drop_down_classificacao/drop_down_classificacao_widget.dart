import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'drop_down_classificacao_model.dart';
export 'drop_down_classificacao_model.dart';

class DropDownClassificacaoWidget extends StatefulWidget {
  const DropDownClassificacaoWidget({
    super.key,
    required this.onSelect,
    int? valorSetado,
  }) : this.valorSetado = valorSetado ?? 0;

  final Future Function(int valor)? onSelect;
  final int valorSetado;

  @override
  State<DropDownClassificacaoWidget> createState() =>
      _DropDownClassificacaoWidgetState();
}

class _DropDownClassificacaoWidgetState
    extends State<DropDownClassificacaoWidget> {
  late DropDownClassificacaoModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DropDownClassificacaoModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.valorSet = widget.valorSetado;
      safeSetState(() {});
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        Container(
          decoration: BoxDecoration(
            color: valueOrDefault<Color>(
              () {
                if (_model.valorSet == 0) {
                  return FlutterFlowTheme.of(context).secondaryBackground;
                } else if (_model.valorSet == 1) {
                  return FlutterFlowTheme.of(context).trivial;
                } else if (_model.valorSet == 2) {
                  return FlutterFlowTheme.of(context).baixo;
                } else if (_model.valorSet == 3) {
                  return FlutterFlowTheme.of(context).moderado;
                } else if (_model.valorSet == 4) {
                  return FlutterFlowTheme.of(context).alto;
                } else if (_model.valorSet == 5) {
                  return FlutterFlowTheme.of(context).muitoAlto;
                } else {
                  return FlutterFlowTheme.of(context).secondaryBackground;
                }
              }(),
              FlutterFlowTheme.of(context).secondaryBackground,
            ),
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: FlutterFlowDropDown<int>(
            controller: _model.dropDownValorValueController ??=
                FormFieldController<int>(
              _model.dropDownValorValue ??= widget.valorSetado,
            ),
            options: List<int>.from([0, 1, 2, 3, 4, 5]),
            optionLabels: [
              'Vazio',
              'Muito Baixa',
              'Baixa',
              'Média',
              'Alta',
              'Muito Alta'
            ],
            onChanged: (val) async {
              safeSetState(() => _model.dropDownValorValue = val);
              _model.valorSet = _model.dropDownValorValue!;
              safeSetState(() {});
              await widget.onSelect?.call(
                _model.dropDownValorValue!,
              );
            },
            width: 130.0,
            height: 40.0,
            textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                  font: GoogleFonts.manrope(
                    fontWeight: FontWeight.bold,
                    fontStyle:
                        FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  ),
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.bold,
                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                ),
            hintText: 'Classificação',
            icon: Icon(
              Icons.keyboard_arrow_down_rounded,
              color: FlutterFlowTheme.of(context).primaryText,
              size: 24.0,
            ),
            elevation: 2.0,
            borderColor: FlutterFlowTheme.of(context).secondaryText,
            borderWidth: 0.0,
            borderRadius: 8.0,
            margin: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
            hidesUnderline: true,
            isOverButton: false,
            isSearchable: false,
            isMultiSelect: false,
          ),
        ),
      ],
    );
  }
}
