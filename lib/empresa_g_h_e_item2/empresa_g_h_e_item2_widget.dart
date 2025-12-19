import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'empresa_g_h_e_item2_model.dart';
export 'empresa_g_h_e_item2_model.dart';

/// /// Detalhamento por GHE
///         if (docsGHE != null)
///           ...docsGHE.map((ghe) {
///             final riscos = docsRiscos
///                     ?.where((r) => r.grupoHomogeneoId == ghe.id)
///                     .toList() ??
///
/// [];
///             return pw.Column(
///               crossAxisAlignment: pw.CrossAxisAlignment.start,
///               children: [
///                 pw.Text('🏷 Grupo: ${ghe.nome}',
///                     style: pw.TextStyle(
///                         fontSize: 13, fontWeight: pw.FontWeight.bold)),
///                 if (ghe.descricao != null)
///                   pw.Text('Descrição: ${ghe.descricao}'),
///                 if (ghe.localizacao != null)
///                   pw.Text('Localização: ${ghe.localizacao}'),
///                 if (ghe.funcoesCargos != null)
///                   pw.Text('Funções/Cargos: ${ghe.funcoesCargos}'),
///                 if (ghe.numeroHomens != null || ghe.numeroMulheres !=
/// null)
///                   pw.Text(
///                       'Composição: ${ghe.numeroHomens ?? 0} homens /
/// ${ghe.numeroMulheres ?? 0} mulheres'),
///                 if (ghe.descricaoAtividades != null)
///                   pw.Text('Atividades: ${ghe.descricaoAtividades}'),
///                 if (ghe.mobiliario != null)
///                   pw.Text('Mobiliário: ${ghe.mobiliario}'),
///                 if (ghe.equipamentos != null)
///                   pw.Text('Equipamentos: ${ghe.equipamentos}'),
///                 if (ghe.maquinas != null) pw.Text('Máquinas:
/// ${ghe.maquinas}'),
///                 if (ghe.tipoPiso != null)
///                   pw.Text('Tipo de Piso: ${ghe.tipoPiso}'),
///                 if (ghe.tipoDivisoesParedes != null)
///                   pw.Text('Divisões/Paredes: ${ghe.tipoDivisoesParedes}'),
///                 if (ghe.tipoCoberturaTelhado != null)
///                   pw.Text('Cobertura/Telhado:
/// ${ghe.tipoCoberturaTelhado}'),
///                 if (ghe.alturaPeDireito != null)
///                   pw.Text('Altura Pé Direito: ${ghe.alturaPeDireito} m'),
///                 if (ghe.tipoIluminacao != null)
///                   pw.Text('Tipo de Iluminação: ${ghe.tipoIluminacao}'),
///                 if (ghe.iluminamentoLux != null)
///                   pw.Text('Iluminamento: ${ghe.iluminamentoLux} lux'),
///                 if (ghe.tipoVentilacao != null)
///                   pw.Text('Ventilação: ${ghe.tipoVentilacao}'),
///                 if (ghe.temperatura != null)
///                   pw.Text('Temperatura: ${ghe.temperatura} °C'),
///                 if (ghe.umidadeRelativaAr != null)
///                   pw.Text('Umidade Relativa: ${ghe.umidadeRelativaAr}%'),
///                 if (ghe.jornadaTrabalho != null)
///                   pw.Text('Jornada: ${ghe.jornadaTrabalho} h'),
///                 if (ghe.obsJornadaAlmocoPausa != null)
///                   pw.Text('Obs. Jornada: ${ghe.obsJornadaAlmocoPausa}'),
///                 if (ghe.obsGeral != null)
///                   pw.Text('Observações Gerais: ${ghe.obsGeral}'),
///                 pw.SizedBox(height: 8),
///
///                 /// Riscos + Melhorias
///                 if (riscos.isNotEmpty)
///                   ...riscos.map((r) {
///                     final melhorias = docsMelhorias
///                             ?.where((m) => m.riscoGrupoId == r.id)
///                             .toList() ??
///                         [];
///                     return pw.Container(
///                       margin: const pw.EdgeInsets.only(left: 12, bottom:
/// 8),
///                       child: pw.Column(
///                         crossAxisAlignment: pw.CrossAxisAlignment.start,
///                         children: [
///                           pw.Text('🔸 Risco ID: ${r.riscoId ?? '-'}',
///                               style:
///                                   pw.TextStyle(fontWeight:
/// pw.FontWeight.bold)),
///                           pw.Text(
///                               'Data da Avaliação:
/// ${dateFormat.format(r.dataAvaliacao)}'),
///                           pw.Text(
///                               'Probabilidade: ${r.probabilidade},
/// Severidade: ${r.severidade}, Controle: ${r.controle}'),
///                           if (r.melhoriaInformada && melhorias.isNotEmpty)
/// ...[
///                             pw.Text('Melhorias:',
///                                 style: pw.TextStyle(
///                                     fontStyle: pw.FontStyle.italic)),
///                             ...melhorias.map((mel) => pw.Container(
///                                   margin: const pw.EdgeInsets.only(
///                                       left: 8, bottom: 4),
///                                   child: pw.Bullet(
///                                     text:
///                                         '${mel.melhoriaId ?? "Melhoria"}
/// (Prioridade: ${mel.prioridade}, '
///                                         'Prazo: ${mel.prazo != null ?
/// dateFormat.format(mel.prazo) : '-'})\n'
///                                         'Responsável:
/// ${mel.responsavel}\n'
///                                         'Local: ${mel.localAplicacao ??
/// "-"}\n'
///                                         'Conhecimento:
/// ${mel.conhecimentoNecessario ?? "-"}\n'
///                                         'Ferramentas:
/// ${mel.ferramentasNecessarias ?? "-"}',
///                                   ),
///                                 )),
///                           ],
///                         ],
///                       ),
///                     );
///                   }),
///                 pw.Divider(),
///               ],
///             );
///           }),
class EmpresaGHEItem2Widget extends StatefulWidget {
  const EmpresaGHEItem2Widget({super.key});

  static String routeName = 'EmpresaGHEItem2';
  static String routePath = '/empresaGHEItem2';

  @override
  State<EmpresaGHEItem2Widget> createState() => _EmpresaGHEItem2WidgetState();
}

class _EmpresaGHEItem2WidgetState extends State<EmpresaGHEItem2Widget> {
  late EmpresaGHEItem2Model _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EmpresaGHEItem2Model());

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
        title: 'EmpresaGHEItem2',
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
              title: Text(
                'Relatório de GHE',
                style: FlutterFlowTheme.of(context).headlineLarge.override(
                      font: GoogleFonts.outfit(
                        fontWeight: FlutterFlowTheme.of(context)
                            .headlineLarge
                            .fontWeight,
                        fontStyle: FlutterFlowTheme.of(context)
                            .headlineLarge
                            .fontStyle,
                      ),
                      letterSpacing: 0.0,
                      fontWeight:
                          FlutterFlowTheme.of(context).headlineLarge.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).headlineLarge.fontStyle,
                    ),
              ),
              actions: [
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                  child: FlutterFlowIconButton(
                    borderRadius: 40.0,
                    buttonSize: 40.0,
                    icon: Icon(
                      Icons.download_rounded,
                      color: FlutterFlowTheme.of(context).primaryText,
                      size: 24.0,
                    ),
                    onPressed: () {
                      print('IconButton pressed ...');
                    },
                  ),
                ),
              ],
              centerTitle: false,
              elevation: 0.0,
            ),
            body: SafeArea(
              top: true,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                          16.0, 16.0, 16.0, 16.0),
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ));
  }
}
