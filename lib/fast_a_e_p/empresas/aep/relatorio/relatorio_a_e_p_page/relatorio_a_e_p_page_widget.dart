import '/backend/supabase/supabase.dart';
import '/fast_a_e_p/empresas/aep/relatorio/componentes/relatorio_a_e_p_empresa_item/relatorio_a_e_p_empresa_item_widget.dart';
import '/fast_a_e_p/empresas/aep/relatorio/componentes/relatorio_a_e_p_g_h_e_indice/relatorio_a_e_p_g_h_e_indice_widget.dart';
import '/fast_a_e_p/empresas/aep/relatorio/componentes/relatorio_a_e_p_g_h_e_item/relatorio_a_e_p_g_h_e_item_widget.dart';
import '/fast_a_e_p/empresas/aep/relatorio/componentes/relatorio_a_e_p_item/relatorio_a_e_p_item_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'relatorio_a_e_p_page_model.dart';
export 'relatorio_a_e_p_page_model.dart';

/// Crie uma página de relatório final baseada em hierarquia de dados AEP →
/// GHE → Riscos → Melhorias.
///
/// Estrutura esperada:
///
/// Cabeçalho com título "Relatório de Riscos", empresa, grupo e data.
///
/// Para cada Grupo (GHE):
///
/// Exibir nome, localização, número de homens e mulheres, funções/cargos.
///
/// Seção "Riscos Avaliados":
///
/// Lista de cartões com:
///
/// Nome do risco
///
/// Severidade e Probabilidade (com cor por nível)
///
/// Grau de risco calculado
///
/// Botão para visualizar melhorias associadas.
///
/// Seção "Melhorias":
///
/// Lista com cada melhoria sugerida:
///
/// Nome, prioridade (com indicador visual), responsável, prazo.
///
/// Campos descritivos: local de aplicação, conhecimento necessário,
/// ferramentas.
class RelatorioAEPPageWidget extends StatefulWidget {
  const RelatorioAEPPageWidget({
    super.key,
    required this.docEmpresa,
    required this.docAEP,
    required this.docsGHE,
    required this.docsRiscos,
    required this.docsMelhorias,
  });

  final EmpresasRow? docEmpresa;
  final EmpresasAepRow? docAEP;
  final List<EmpresasGheRow>? docsGHE;
  final List<EmpresasGheRiscosRow>? docsRiscos;
  final List<EmpresasGheRiscosMelhoriasRow>? docsMelhorias;

  static String routeName = 'RelatorioAEPPage';
  static String routePath = '/RelatorioAEPPage';

  @override
  State<RelatorioAEPPageWidget> createState() => _RelatorioAEPPageWidgetState();
}

class _RelatorioAEPPageWidgetState extends State<RelatorioAEPPageWidget> {
  late RelatorioAEPPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => RelatorioAEPPageModel());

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
        title: 'RelatorioAEPPage',
        color: FlutterFlowTheme.of(context).primary.withAlpha(0XFF),
        child: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            appBar: AppBar(
              backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
              automaticallyImplyLeading: false,
              leading: FlutterFlowIconButton(
                borderColor: Colors.transparent,
                borderRadius: 30.0,
                borderWidth: 1.0,
                buttonSize: 60.0,
                icon: Icon(
                  Icons.arrow_back_rounded,
                  color: FlutterFlowTheme.of(context).primaryText,
                  size: 30.0,
                ),
                onPressed: () async {
                  context.pop();
                },
              ),
              title: Text(
                'Relatório de Riscos',
                style: FlutterFlowTheme.of(context).headlineMedium.override(
                      font: GoogleFonts.outfit(
                        fontWeight: FlutterFlowTheme.of(context)
                            .headlineMedium
                            .fontWeight,
                        fontStyle: FlutterFlowTheme.of(context)
                            .headlineMedium
                            .fontStyle,
                      ),
                      letterSpacing: 0.0,
                      fontWeight: FlutterFlowTheme.of(context)
                          .headlineMedium
                          .fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                    ),
              ),
              actions: [],
              centerTitle: true,
            ),
            body: SafeArea(
              top: true,
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      wrapWithModel(
                        model: _model.relatorioAEPEmpresaItemModel,
                        updateCallback: () => safeSetState(() {}),
                        child: RelatorioAEPEmpresaItemWidget(
                          docEmpresa: widget.docEmpresa!,
                        ),
                      ),
                      wrapWithModel(
                        model: _model.relatorioAEPItemModel,
                        updateCallback: () => safeSetState(() {}),
                        child: RelatorioAEPItemWidget(
                          docAEP: widget.docAEP!,
                        ),
                      ),
                      wrapWithModel(
                        model: _model.relatorioAEPGHEIndiceModel,
                        updateCallback: () => safeSetState(() {}),
                        child: RelatorioAEPGHEIndiceWidget(
                          docsGHE: widget.docsGHE!,
                        ),
                      ),
                      wrapWithModel(
                        model: _model.relatorioAEPGHEItemModel,
                        updateCallback: () => safeSetState(() {}),
                        child: RelatorioAEPGHEItemWidget(
                          docsGHE: widget.docsGHE!,
                          docsRiscos: widget.docsRiscos!,
                          docsMelhorias: widget.docsMelhorias!,
                        ),
                      ),
                    ]
                        .divide(SizedBox(height: 16.0))
                        .addToStart(SizedBox(height: 16.0))
                        .addToEnd(SizedBox(height: 32.0)),
                  ),
                ),
              ),
            ),
          ),
        ));
  }
}
