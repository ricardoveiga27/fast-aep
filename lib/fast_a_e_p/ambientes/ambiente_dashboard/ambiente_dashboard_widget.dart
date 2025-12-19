import '/auth/firebase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/components/assinatura_renovar_widget.dart';
import '/fast_a_e_p/ambientes/ambiente_header/ambiente_header_widget.dart';
import '/fast_a_e_p/componentes/toolbar_button/toolbar_button_widget.dart';
import '/fast_a_e_p/componentes/toolbar_button_height/toolbar_button_height_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'ambiente_dashboard_model.dart';
export 'ambiente_dashboard_model.dart';

/// Crie uma página de Dashboard do Ambiente com um layout moderno, organizado
/// e responsivo.
///
/// A tela deve conter três cards no topo, uma barra de progresso da validade
/// do plano, uma listagem de empresas cadastradas, um container para enviar
/// convites, e uma seção de gerenciamento de convites. Além disso, deve ter
/// botões de ação distribuídos de forma estratégica.
class AmbienteDashboardWidget extends StatefulWidget {
  const AmbienteDashboardWidget({
    super.key,
    bool? forcShowPage,
    this.timeStamp,
  }) : this.forcShowPage = forcShowPage ?? false;

  final bool forcShowPage;
  final DateTime? timeStamp;

  static String routeName = 'Ambiente_Dashboard';
  static String routePath = '/ambienteDashboard';

  @override
  State<AmbienteDashboardWidget> createState() =>
      _AmbienteDashboardWidgetState();
}

class _AmbienteDashboardWidgetState extends State<AmbienteDashboardWidget> {
  late AmbienteDashboardModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AmbienteDashboardModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      if (!(widget.forcShowPage || FFAppState().appFirstInitialize)) {
        context.pushNamed(InitializeWidget.routeName);

        return;
      }
      if (!(valueOrDefault(currentUserDocument?.ambienteId, '') != '')) {
        context.pushNamed(InitializeWidget.routeName);

        return;
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Title(
        title: 'Ambiente_Dashboard',
        color: FlutterFlowTheme.of(context).primary.withAlpha(0XFF),
        child: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: PopScope(
            canPop: false,
            child: Scaffold(
              key: scaffoldKey,
              backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
              body: Visibility(
                visible: FFAppState().showPageDashboard,
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    wrapWithModel(
                      model: _model.ambienteHeaderModel,
                      updateCallback: () => safeSetState(() {}),
                      child: AmbienteHeaderWidget(
                        pagina: 'home',
                        showUser: true,
                        addClick: () async {},
                      ),
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Container(
                              width: double.infinity,
                              decoration: BoxDecoration(),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    16.0, 20.0, 16.0, 0.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: AuthUserStreamWidget(
                                        builder: (context) =>
                                            FutureBuilder<List<EmpresasRow>>(
                                          future: EmpresasTable().queryRows(
                                            queryFn: (q) => q
                                                .eqOrNull(
                                                  'ambiente_id',
                                                  valueOrDefault(
                                                      currentUserDocument
                                                          ?.ambienteId,
                                                      ''),
                                                )
                                                .order('razao_social',
                                                    ascending: true),
                                          ),
                                          builder: (context, snapshot) {
                                            // Customize what your widget looks like when it's loading.
                                            if (!snapshot.hasData) {
                                              return Center(
                                                child: SizedBox(
                                                  width: 50.0,
                                                  height: 50.0,
                                                  child:
                                                      CircularProgressIndicator(
                                                    valueColor:
                                                        AlwaysStoppedAnimation<
                                                            Color>(
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }
                                            List<EmpresasRow>
                                                toolbarButtonHeightEmpresasRowList =
                                                snapshot.data!;

                                            return InkWell(
                                              splashColor: Colors.transparent,
                                              focusColor: Colors.transparent,
                                              hoverColor: Colors.transparent,
                                              highlightColor:
                                                  Colors.transparent,
                                              onTap: () async {
                                                context.pushNamed(
                                                    EmpresasListPageWidget
                                                        .routeName);
                                              },
                                              child: wrapWithModel(
                                                model: _model
                                                    .toolbarButtonHeightModel1,
                                                updateCallback: () =>
                                                    safeSetState(() {}),
                                                child:
                                                    ToolbarButtonHeightWidget(
                                                  icone: Icon(
                                                    Icons.business,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primary,
                                                    size: 36.0,
                                                  ),
                                                  number:
                                                      toolbarButtonHeightEmpresasRowList
                                                          .length
                                                          .toString(),
                                                  text: 'Empresas',
                                                  numberMax: FFAppState()
                                                      .appAmbienteData
                                                      .quantidadeEmpresas
                                                      .toString(),
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: AuthUserStreamWidget(
                                        builder: (context) => FutureBuilder<
                                            List<AmbientesAutorizadosRow>>(
                                          future: AmbientesAutorizadosTable()
                                              .queryRows(
                                            queryFn: (q) => q
                                                .eqOrNull(
                                                  'ambiente_id',
                                                  valueOrDefault(
                                                      currentUserDocument
                                                          ?.ambienteId,
                                                      ''),
                                                )
                                                .eqOrNull(
                                                  'estado',
                                                  'ativo',
                                                ),
                                          ),
                                          builder: (context, snapshot) {
                                            // Customize what your widget looks like when it's loading.
                                            if (!snapshot.hasData) {
                                              return Center(
                                                child: SizedBox(
                                                  width: 50.0,
                                                  height: 50.0,
                                                  child:
                                                      CircularProgressIndicator(
                                                    valueColor:
                                                        AlwaysStoppedAnimation<
                                                            Color>(
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }
                                            List<AmbientesAutorizadosRow>
                                                toolbarButtonHeightAmbientesAutorizadosRowList =
                                                snapshot.data!;

                                            return InkWell(
                                              splashColor: Colors.transparent,
                                              focusColor: Colors.transparent,
                                              hoverColor: Colors.transparent,
                                              highlightColor:
                                                  Colors.transparent,
                                              onTap: () async {
                                                context.pushNamed(
                                                    EquipesListPageWidget
                                                        .routeName);
                                              },
                                              child: wrapWithModel(
                                                model: _model
                                                    .toolbarButtonHeightModel2,
                                                updateCallback: () =>
                                                    safeSetState(() {}),
                                                child:
                                                    ToolbarButtonHeightWidget(
                                                  icone: Icon(
                                                    Icons.people_outlined,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .tertiary,
                                                    size: 36.0,
                                                  ),
                                                  number:
                                                      toolbarButtonHeightAmbientesAutorizadosRowList
                                                          .length
                                                          .toString(),
                                                  text: 'Avaliadores',
                                                  numberMax: FFAppState()
                                                      .appAmbienteData
                                                      .quantidadeUsuarios
                                                      .toString(),
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: AuthUserStreamWidget(
                                        builder: (context) => FutureBuilder<
                                            List<
                                                ViewEmpresasAepPorAmbienteRow>>(
                                          future:
                                              ViewEmpresasAepPorAmbienteTable()
                                                  .queryRows(
                                            queryFn: (q) => q.eqOrNull(
                                              'ambiente_id',
                                              valueOrDefault(
                                                  currentUserDocument
                                                      ?.ambienteId,
                                                  ''),
                                            ),
                                          ),
                                          builder: (context, snapshot) {
                                            // Customize what your widget looks like when it's loading.
                                            if (!snapshot.hasData) {
                                              return Center(
                                                child: SizedBox(
                                                  width: 50.0,
                                                  height: 50.0,
                                                  child:
                                                      CircularProgressIndicator(
                                                    valueColor:
                                                        AlwaysStoppedAnimation<
                                                            Color>(
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }
                                            List<ViewEmpresasAepPorAmbienteRow>
                                                toolbarButtonHeightViewEmpresasAepPorAmbienteRowList =
                                                snapshot.data!;

                                            return InkWell(
                                              splashColor: Colors.transparent,
                                              focusColor: Colors.transparent,
                                              hoverColor: Colors.transparent,
                                              highlightColor:
                                                  Colors.transparent,
                                              onTap: () async {
                                                context.pushNamed(
                                                    AnalisesListPageWidget
                                                        .routeName);
                                              },
                                              child: wrapWithModel(
                                                model: _model
                                                    .toolbarButtonHeightModel3,
                                                updateCallback: () =>
                                                    safeSetState(() {}),
                                                child:
                                                    ToolbarButtonHeightWidget(
                                                  icone: Icon(
                                                    Icons.check_circle_outlined,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .success,
                                                    size: 36.0,
                                                  ),
                                                  number:
                                                      toolbarButtonHeightViewEmpresasAepPorAmbienteRowList
                                                          .length
                                                          .toString(),
                                                  text: 'Analises',
                                                  numberMax: FFAppState()
                                                      .appAmbienteData
                                                      .quantidadeAnalises
                                                      .toString(),
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    ),
                                  ].divide(SizedBox(width: 16.0)),
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  8.0, 8.0, 8.0, 0.0),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: InkWell(
                                        splashColor: Colors.transparent,
                                        focusColor: Colors.transparent,
                                        hoverColor: Colors.transparent,
                                        highlightColor: Colors.transparent,
                                        onTap: () async {
                                          context.pushNamed(
                                              RiscosErgonomicosListPageWidget
                                                  .routeName);
                                        },
                                        child: wrapWithModel(
                                          model: _model.toolbarButtonModel1,
                                          updateCallback: () =>
                                              safeSetState(() {}),
                                          child: ToolbarButtonWidget(
                                            icone: Icon(
                                              Icons.assignment,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                              size: 28.0,
                                            ),
                                            textButton: 'Riscos',
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  if (false)
                                    Expanded(
                                      child: Padding(
                                        padding: EdgeInsets.all(8.0),
                                        child: InkWell(
                                          splashColor: Colors.transparent,
                                          focusColor: Colors.transparent,
                                          hoverColor: Colors.transparent,
                                          highlightColor: Colors.transparent,
                                          onTap: () async {
                                            context.pushNamed(
                                                RiscosErgonomicosListPageWidget
                                                    .routeName);
                                          },
                                          child: wrapWithModel(
                                            model: _model.toolbarButtonModel2,
                                            updateCallback: () =>
                                                safeSetState(() {}),
                                            child: ToolbarButtonWidget(
                                              icone: Icon(
                                                Icons.help_outline,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                size: 28.0,
                                              ),
                                              textButton: 'Perguntas',
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  Expanded(
                                    child: Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: InkWell(
                                        splashColor: Colors.transparent,
                                        focusColor: Colors.transparent,
                                        hoverColor: Colors.transparent,
                                        highlightColor: Colors.transparent,
                                        onTap: () async {
                                          context.pushNamed(
                                              MelhoriasListPageWidget
                                                  .routeName);
                                        },
                                        child: wrapWithModel(
                                          model: _model.toolbarButtonModel3,
                                          updateCallback: () =>
                                              safeSetState(() {}),
                                          child: ToolbarButtonWidget(
                                            icone: Icon(
                                              Icons.trending_up,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                              size: 28.0,
                                            ),
                                            textButton: 'Melhorias',
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: InkWell(
                                        splashColor: Colors.transparent,
                                        focusColor: Colors.transparent,
                                        hoverColor: Colors.transparent,
                                        highlightColor: Colors.transparent,
                                        onTap: () async {
                                          context.pushNamed(
                                              TemplatesListPageWidget
                                                  .routeName);
                                        },
                                        child: wrapWithModel(
                                          model: _model.toolbarButtonModel4,
                                          updateCallback: () =>
                                              safeSetState(() {}),
                                          child: ToolbarButtonWidget(
                                            icone: Icon(
                                              Icons.lan_outlined,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                              size: 28.0,
                                            ),
                                            textButton: 'Templates',
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Expanded(
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        16.0, 8.0, 16.0, 8.0),
                                    child: Material(
                                      color: Colors.transparent,
                                      elevation: 1.0,
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(12.0),
                                      ),
                                      child: Container(
                                        width: 80.0,
                                        height: 70.0,
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                          boxShadow: [
                                            BoxShadow(
                                              blurRadius: 3.0,
                                              color: Color(0x10000000),
                                              offset: Offset(
                                                0.0,
                                                2.0,
                                              ),
                                              spreadRadius: 0.0,
                                            )
                                          ],
                                          borderRadius:
                                              BorderRadius.circular(12.0),
                                        ),
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  8.0, 8.0, 8.0, 8.0),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        8.0, 0.0, 0.0, 0.0),
                                                child: FaIcon(
                                                  FontAwesomeIcons.kaaba,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primary,
                                                  size: 40.0,
                                                ),
                                              ),
                                              Expanded(
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.end,
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  0.0,
                                                                  16.0,
                                                                  0.0),
                                                      child: Text(
                                                        'Seu armazenamento:',
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .manrope(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  fontSize:
                                                                      14.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  0.0,
                                                                  16.0,
                                                                  0.0),
                                                      child: Text(
                                                        '${formatNumber(
                                                          FFAppState()
                                                              .appAmbienteData
                                                              .storageSizeUsed,
                                                          formatType:
                                                              FormatType.custom,
                                                          format: '##0.000',
                                                          locale: '',
                                                        )}/MB',
                                                        style: FlutterFlowTheme
                                                                .of(context)
                                                            .bodyMedium
                                                            .override(
                                                              font: GoogleFonts
                                                                  .manrope(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w800,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                              fontSize: 18.0,
                                                              letterSpacing:
                                                                  0.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w800,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            wrapWithModel(
                              model: _model.assinaturaRenovarModel,
                              updateCallback: () => safeSetState(() {}),
                              child: AssinaturaRenovarWidget(),
                            ),
                          ],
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
