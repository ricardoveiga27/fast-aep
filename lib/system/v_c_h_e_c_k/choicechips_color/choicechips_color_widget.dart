import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'choicechips_color_model.dart';
export 'choicechips_color_model.dart';

/// CHOICE CIPIS QUE MUDA DE COR DE ACORDO COM A RESPOSTAS, TENDO 3 OPÇÕES
/// BAIXA-COR VERDE, MÉDIA-AMARELO, ALTA-VERMELHOR
class ChoicechipsColorWidget extends StatefulWidget {
  const ChoicechipsColorWidget({
    super.key,
    this.valorInicial,
    this.onUpdate,
  });

  final String? valorInicial;
  final Future Function(String optionSet)? onUpdate;

  @override
  State<ChoicechipsColorWidget> createState() => _ChoicechipsColorWidgetState();
}

class _ChoicechipsColorWidgetState extends State<ChoicechipsColorWidget> {
  late ChoicechipsColorModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ChoicechipsColorModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.valor = widget.valorInicial;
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
    return Container(
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Padding(
        padding: EdgeInsets.all(8.0),
        child: InkWell(
          splashColor: Colors.transparent,
          focusColor: Colors.transparent,
          hoverColor: Colors.transparent,
          highlightColor: Colors.transparent,
          onTap: () async {
            _model.valor = _model.choiceChipsValue;
            safeSetState(() {});
            await widget.onUpdate?.call(
              _model.valor!,
            );
          },
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FlutterFlowChoiceChips(
                options: [
                  ChipData('BAIXA', Icons.arrow_downward),
                  ChipData('MÉDIA', Icons.remove),
                  ChipData('ALTA', Icons.arrow_upward)
                ],
                onChanged: (val) => safeSetState(
                    () => _model.choiceChipsValue = val?.firstOrNull),
                selectedChipStyle: ChipStyle(
                  backgroundColor: () {
                    if (_model.valor == 'BAIXA') {
                      return FlutterFlowTheme.of(context).optionSIM;
                    } else if (_model.valor == 'MÉDIA') {
                      return FlutterFlowTheme.of(context).optionNAOAPLICAVEL;
                    } else {
                      return FlutterFlowTheme.of(context).optionNAO;
                    }
                  }(),
                  textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                        font: GoogleFonts.manrope(
                          fontWeight: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                        color: Colors.white,
                        fontSize: 16.0,
                        letterSpacing: 0.0,
                        fontWeight:
                            FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                  iconColor: Colors.white,
                  iconSize: 18.0,
                  elevation: 2.0,
                  borderRadius: BorderRadius.circular(20.0),
                ),
                unselectedChipStyle: ChipStyle(
                  backgroundColor:
                      FlutterFlowTheme.of(context).secondaryBackground,
                  textStyle: FlutterFlowTheme.of(context).bodySmall.override(
                        font: GoogleFonts.manrope(
                          fontWeight:
                              FlutterFlowTheme.of(context).bodySmall.fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodySmall.fontStyle,
                        ),
                        color: FlutterFlowTheme.of(context).secondaryText,
                        fontSize: 16.0,
                        letterSpacing: 0.0,
                        fontWeight:
                            FlutterFlowTheme.of(context).bodySmall.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodySmall.fontStyle,
                      ),
                  iconColor: FlutterFlowTheme.of(context).secondaryText,
                  iconSize: 18.0,
                  elevation: 0.0,
                  borderRadius: BorderRadius.circular(20.0),
                ),
                chipSpacing: 12.0,
                rowSpacing: 12.0,
                multiselect: false,
                initialized: _model.choiceChipsValue != null,
                alignment: WrapAlignment.start,
                controller: _model.choiceChipsValueController ??=
                    FormFieldController<List<String>>(
                  [widget.valorInicial!],
                ),
                wrapped: true,
              ),
            ].divide(SizedBox(height: 16.0)),
          ),
        ),
      ),
    );
  }
}
