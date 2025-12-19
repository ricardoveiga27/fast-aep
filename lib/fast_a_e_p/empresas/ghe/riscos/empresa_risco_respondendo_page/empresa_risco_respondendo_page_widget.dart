import '/backend/supabase/supabase.dart';
import '/fast_a_e_p/componentes/app_bar_topo/app_bar_topo_widget.dart';
import '/fast_a_e_p/empresas/ghe/riscos/emrpesa_risco_resposta_item/emrpesa_risco_resposta_item_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'empresa_risco_respondendo_page_model.dart';
export 'empresa_risco_respondendo_page_model.dart';

/// Já temos a pagina que seleciona os riscos, agora vamos direcionar para
/// pagina que vai responder cada risco, sendo que teremos 4 perguntas
/// PROBABLIDADE, SEVERIDADE< GRAVIDADE, CONTROLE, cada um com com 5 opções
/// pra marcar, sendo que preciso exibir o grau baseado na marcação, use cores
/// e icones
class EmpresaRiscoRespondendoPageWidget extends StatefulWidget {
  const EmpresaRiscoRespondendoPageWidget({
    super.key,
    required this.docGHE,
    required this.docAEP,
    required this.docEmpresa,
  });

  final EmpresasGheRow? docGHE;
  final EmpresasAepRow? docAEP;
  final EmpresasRow? docEmpresa;

  static String routeName = 'EmpresaRiscoRespondendoPage';
  static String routePath = '/empresaRiscoRespondendoPage';

  @override
  State<EmpresaRiscoRespondendoPageWidget> createState() =>
      _EmpresaRiscoRespondendoPageWidgetState();
}

class _EmpresaRiscoRespondendoPageWidgetState
    extends State<EmpresaRiscoRespondendoPageWidget> {
  late EmpresaRiscoRespondendoPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EmpresaRiscoRespondendoPageModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Title(
        title: 'EmpresaRiscoRespondendoPage',
        color: FlutterFlowTheme.of(context).primary.withAlpha(0XFF),
        child: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
            body: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                Container(
                  width: double.infinity,
                  height: 100.0,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).primary,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      if (responsiveVisibility(
                        context: context,
                        desktop: false,
                      ))
                        Container(
                          width: 50.0,
                          height: 50.0,
                          decoration: BoxDecoration(),
                        ),
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          FlutterFlowIconButton(
                            borderRadius: 8.0,
                            buttonSize: 40.0,
                            icon: Icon(
                              Icons.arrow_back,
                              color: FlutterFlowTheme.of(context)
                                  .secondaryBackground,
                              size: 24.0,
                            ),
                            onPressed: () async {
                              context.safePop();
                            },
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 16.0, 0.0),
                            child: Text(
                              'Avaliação de Risco',
                              style: FlutterFlowTheme.of(context)
                                  .headlineMedium
                                  .override(
                                    font: GoogleFonts.outfit(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .headlineMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .headlineMedium
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .headlineMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .headlineMedium
                                        .fontStyle,
                                  ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).primary,
                  ),
                  child: wrapWithModel(
                    model: _model.appBarTopoModel,
                    updateCallback: () => safeSetState(() {}),
                    child: AppBarTopoWidget(
                      docEmpresa: widget.docEmpresa!,
                      docGHE: widget.docGHE,
                      labelRight: '${(valueOrDefault<int>(
                            _model.pageIndexAtual,
                            0,
                          ) + 1).toString()} de ${widget.docGHE != null ? widget.docGHE?.riscosMarcados.length.toString() : '0'}',
                    ),
                  ),
                ),
                Expanded(
                  child: Builder(
                    builder: (context) {
                      final risco =
                          widget.docGHE?.riscosMarcados.toList() ?? [];

                      return Container(
                        width: double.infinity,
                        height: 500.0,
                        child: PageView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          controller: _model.pageViewController ??=
                              PageController(
                                  initialPage:
                                      max(0, min(0, risco.length - 1))),
                          onPageChanged: (_) async {
                            _model.pageIndexAtual = _model.pageViewCurrentIndex;
                            safeSetState(() {});
                          },
                          scrollDirection: Axis.horizontal,
                          itemCount: risco.length,
                          itemBuilder: (context, riscoIndex) {
                            final riscoItem = risco[riscoIndex];
                            return Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Expanded(
                                  child: EmrpesaRiscoRespostaItemWidget(
                                    key: Key(
                                        'Keym5e_${riscoIndex}_of_${risco.length}'),
                                    riscoId: riscoItem,
                                    docGHE: widget.docGHE!,
                                    docEmpresa: widget.docEmpresa!,
                                  ),
                                ),
                                FFButtonWidget(
                                  onPressed: () async {
                                    if (_model.pageIndexAtual ==
                                        valueOrDefault<int>(
                                          widget.docGHE!.riscosMarcados
                                                  .length -
                                              1,
                                          0,
                                        )) {
                                      if (Navigator.of(context).canPop()) {
                                        context.pop();
                                      }
                                      context.pushNamed(
                                        EmpresaRiscoResultadoFinalPageWidget
                                            .routeName,
                                        queryParameters: {
                                          'docEmpresa': serializeParam(
                                            widget.docEmpresa,
                                            ParamType.SupabaseRow,
                                          ),
                                          'docGHE': serializeParam(
                                            widget.docGHE,
                                            ParamType.SupabaseRow,
                                          ),
                                          'docAEP': serializeParam(
                                            widget.docAEP,
                                            ParamType.SupabaseRow,
                                          ),
                                        }.withoutNulls,
                                      );
                                    } else {
                                      await _model.pageViewController?.nextPage(
                                        duration: Duration(milliseconds: 300),
                                        curve: Curves.ease,
                                      );
                                    }
                                  },
                                  text: 'Próximo',
                                  options: FFButtonOptions(
                                    width: double.infinity,
                                    height: 60.0,
                                    padding: EdgeInsets.all(8.0),
                                    iconPadding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 0.0),
                                    color: FlutterFlowTheme.of(context).primary,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .override(
                                          font: GoogleFonts.manrope(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .fontStyle,
                                          ),
                                          color:
                                              FlutterFlowTheme.of(context).info,
                                          fontSize: 20.0,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontStyle,
                                        ),
                                    elevation: 2.0,
                                    borderSide: BorderSide(
                                      color: Colors.transparent,
                                      width: 1.0,
                                    ),
                                    borderRadius: BorderRadius.circular(0.0),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ));
  }
}
