import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'respsota_choice_model.dart';
export 'respsota_choice_model.dart';

/// CHOICE CIPIS QUE MUDA DE COR DE ACORDO COM A RESPOSTAS, TENDO 3 OPÇÕES
/// BAIXA-COR VERDE, MÉDIA-AMARELO, ALTA-VERMELHOR
class RespsotaChoiceWidget extends StatefulWidget {
  const RespsotaChoiceWidget({
    super.key,
    this.valorInicial,
    this.onUpdate,
  });

  final String? valorInicial;
  final Future Function(String optionSet)? onUpdate;

  @override
  State<RespsotaChoiceWidget> createState() => _RespsotaChoiceWidgetState();
}

class _RespsotaChoiceWidgetState extends State<RespsotaChoiceWidget> {
  late RespsotaChoiceModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => RespsotaChoiceModel());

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
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FlutterFlowChoiceChips(
              options: [
                ChipData('SIM', Icons.emoji_emotions),
                ChipData('NÃO', Icons.mood_bad_sharp),
                ChipData('N/A', Icons.cancel_rounded)
              ],
              onChanged: (val) async {
                safeSetState(() => _model.choiceChipsValue = val?.firstOrNull);
                _model.valor = _model.choiceChipsValue;
                safeSetState(() {});
                await widget.onUpdate?.call(
                  _model.valor!,
                );
              },
              selectedChipStyle: ChipStyle(
                backgroundColor: () {
                  if (_model.valor == 'SIM') {
                    return FlutterFlowTheme.of(context).optionSIM;
                  } else if (_model.valor == 'NÃO') {
                    return FlutterFlowTheme.of(context).optionNAO;
                  } else {
                    return FlutterFlowTheme.of(context).optionNAOAPLICAVEL;
                  }
                }(),
                textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                      font: GoogleFonts.manrope(
                        fontWeight:
                            FlutterFlowTheme.of(context).bodyMedium.fontWeight,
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
    );
  }
}
