import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/supabase/supabase.dart';
import '/fast_a_e_p/componentes/button_exit_app/button_exit_app_widget.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'initialize_model.dart';
export 'initialize_model.dart';

class InitializeWidget extends StatefulWidget {
  const InitializeWidget({
    super.key,
    this.dataTimeStamp,
  });

  final DateTime? dataTimeStamp;

  static String routeName = 'initialize';
  static String routePath = '/initialize';

  @override
  State<InitializeWidget> createState() => _InitializeWidgetState();
}

class _InitializeWidgetState extends State<InitializeWidget>
    with TickerProviderStateMixin {
  late InitializeModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => InitializeModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.usuarioSupabase = await actions.getCurrentUserLocal();
      await Future.delayed(
        Duration(
          milliseconds: 2000,
        ),
      );
      if (!(valueOrDefault(currentUserDocument?.usuarioId, '') != '')) {
        _model.docUsuarioSupabase = await UsuariosTable().queryRows(
          queryFn: (q) => q.eqOrNull(
            'firebase_uid',
            currentUserReference?.id,
          ),
        );
        if (_model.docUsuarioSupabase!.length > 0) {
          await currentUserReference!.update(createUsersRecordData(
            usuarioId: _model.docUsuarioSupabase?.firstOrNull?.id,
            papel: functions
                .getEnumPapel(_model.docUsuarioSupabase?.firstOrNull?.tipo),
          ));

          context.pushNamed(
            InitializeWidget.routeName,
            queryParameters: {
              'dataTimeStamp': serializeParam(
                getCurrentTimestamp,
                ParamType.DateTime,
              ),
            }.withoutNulls,
          );

          return;
        } else {
          context.goNamed(UsuarioEmptyWidget.routeName);

          return;
        }
      }
      FFAppState().appFirstInitialize = true;
      safeSetState(() {});
      if (valueOrDefault(currentUserDocument?.ambienteId, '') != '') {
        _model.docAmbientePageLoad = await AmbientesTable().queryRows(
          queryFn: (q) => q.eqOrNull(
            'id',
            valueOrDefault(currentUserDocument?.ambienteId, ''),
          ),
        );
        FFAppState().appTitle = _model.docAmbientePageLoad!.firstOrNull!.nome;
        safeSetState(() {});
        _model.docUsuarioCarregado = await UsuariosTable().queryRows(
          queryFn: (q) => q.eqOrNull(
            'id',
            valueOrDefault(currentUserDocument?.usuarioId, ''),
          ),
        );
        if (_model.docUsuarioCarregado?.firstOrNull?.ambienteId !=
            valueOrDefault(currentUserDocument?.ambienteId, '')) {
          if (_model.docUsuarioCarregado?.firstOrNull?.ambienteId != null &&
              _model.docUsuarioCarregado?.firstOrNull?.ambienteId != '') {
            await currentUserReference!.update(createUsersRecordData(
              ambienteId: _model.docUsuarioCarregado?.firstOrNull?.ambienteId,
            ));
            FFAppState().appAmbienteId =
                _model.docUsuarioCarregado!.firstOrNull!.ambienteId!;
            safeSetState(() {});

            context.pushNamed(
              InitializeWidget.routeName,
              queryParameters: {
                'dataTimeStamp': serializeParam(
                  getCurrentTimestamp,
                  ParamType.DateTime,
                ),
              }.withoutNulls,
            );

            return;
          } else {
            await currentUserReference!.update({
              ...mapToFirestore(
                {
                  'ambiente_id': FieldValue.delete(),
                },
              ),
            });
            FFAppState().appAmbienteId = '';
            safeSetState(() {});

            context.pushNamed(
              InitializeWidget.routeName,
              queryParameters: {
                'dataTimeStamp': serializeParam(
                  getCurrentTimestamp,
                  ParamType.DateTime,
                ),
              }.withoutNulls,
            );

            return;
          }
        } else {
          if (_model.docUsuarioCarregado?.firstOrNull?.tipo !=
              currentUserDocument?.papel?.name) {
            await currentUserReference!.update(createUsersRecordData(
              papel: functions
                  .getEnumPapel(_model.docUsuarioCarregado?.firstOrNull?.tipo),
            ));

            context.pushNamed(
              InitializeWidget.routeName,
              queryParameters: {
                'dataTimeStamp': serializeParam(
                  getCurrentTimestamp,
                  ParamType.DateTime,
                ),
              }.withoutNulls,
            );

            return;
          }
        }

        FFAppState().appAmbienteId =
            valueOrDefault(currentUserDocument?.ambienteId, '');
        FFAppState().showPageDashboard = true;
        FFAppState().appAmbienteData = DataAmbienteStruct(
          id: _model.docAmbientePageLoad?.firstOrNull?.id,
          nome: _model.docAmbientePageLoad?.firstOrNull?.nome,
          logo: _model.docAmbientePageLoad?.firstOrNull?.logo,
          criadoEm: _model.docAmbientePageLoad?.firstOrNull?.criadoEm,
          quantidadeEmpresas:
              _model.docAmbientePageLoad?.firstOrNull?.quantidadeEmpresas,
          quantidadeAnalises:
              _model.docAmbientePageLoad?.firstOrNull?.quantidadeAnalises,
          quantidadeUsuarios:
              _model.docAmbientePageLoad?.firstOrNull?.quantidadeUsuarios,
          usuarioId: _model.docAmbientePageLoad?.firstOrNull?.usuarioId,
          planoId: _model.docAmbientePageLoad?.firstOrNull?.planoId,
          planoNome: _model.docAmbientePageLoad?.firstOrNull?.planoNome,
          planoValor: _model.docAmbientePageLoad?.firstOrNull?.planoValor,
          planoPeriodicidade:
              _model.docAmbientePageLoad?.firstOrNull?.planoPeriodicidade,
          dataContratacao:
              _model.docAmbientePageLoad?.firstOrNull?.dataContratacao,
          dataValidade: _model.docAmbientePageLoad?.firstOrNull?.dataValidade,
          proximaCobranca:
              _model.docAmbientePageLoad?.firstOrNull?.proximaCobranca,
          downgradeData: _model.docAmbientePageLoad?.firstOrNull?.downgradeData,
          upgradeData: _model.docAmbientePageLoad?.firstOrNull?.upgradeData,
          diasRestantes: functions.countDaysBetween(getCurrentTimestamp,
              _model.docAmbientePageLoad?.firstOrNull?.dataValidade),
          progressoBar: valueOrDefault<double>(
            functions.countProgressBar(
                functions.countDaysBetween(
                    _model.docAmbientePageLoad?.firstOrNull?.dataContratacao,
                    _model.docAmbientePageLoad?.firstOrNull?.dataValidade),
                functions.countDaysBetween(getCurrentTimestamp,
                    _model.docAmbientePageLoad?.firstOrNull?.dataValidade)),
            0.0,
          ),
        );
        FFAppState().update(() {});
        if (FFAppState().appAmbienteData.diasRestantes <= 0) {
          context.goNamed(AmbienteDesativadoWidget.routeName);

          return;
        } else {
          _model.totalStorage =
              await VwEmpresasAepPdfSizePorAmbienteTable().queryRows(
            queryFn: (q) => q.eqOrNull(
              'ambiente_id',
              valueOrDefault(currentUserDocument?.ambienteId, ''),
            ),
          );
          FFAppState().updateAppAmbienteDataStruct(
            (e) => e
              ..storageSizeUsed =
                  _model.totalStorage?.firstOrNull?.totalPdfSize,
          );
          safeSetState(() {});
        }

        context.goNamed(
          AmbienteDashboardWidget.routeName,
          queryParameters: {
            'forcShowPage': serializeParam(
              true,
              ParamType.bool,
            ),
            'timeStamp': serializeParam(
              getCurrentTimestamp,
              ParamType.DateTime,
            ),
          }.withoutNulls,
        );

        return;
      } else {
        _model.docUsuarioAmbienteVazio = await UsuariosTable().queryRows(
          queryFn: (q) => q.eqOrNull(
            'id',
            valueOrDefault(currentUserDocument?.usuarioId, ''),
          ),
        );
        if (_model.docUsuarioAmbienteVazio!.length > 0) {
          if (_model.docUsuarioAmbienteVazio?.firstOrNull?.ambienteId != null &&
              _model.docUsuarioAmbienteVazio?.firstOrNull?.ambienteId != '') {
            await currentUserReference!.update(createUsersRecordData(
              usuarioId: _model.docUsuarioAmbienteVazio?.firstOrNull?.id,
              ambienteId:
                  _model.docUsuarioAmbienteVazio?.firstOrNull?.ambienteId,
              papel: functions.getEnumPapel(
                  _model.docUsuarioAmbienteVazio?.firstOrNull?.tipo),
              displayName: _model.docUsuarioAmbienteVazio?.firstOrNull?.nome,
            ));

            context.pushNamed(
              InitializeWidget.routeName,
              queryParameters: {
                'dataTimeStamp': serializeParam(
                  getCurrentTimestamp,
                  ParamType.DateTime,
                ),
              }.withoutNulls,
            );

            return;
          }
        }

        context.goNamed(UsuarioDashboardWidget.routeName);

        return;
      }
    });

    animationsMap.addAll({
      'containerOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 600.0.ms,
            begin: Offset(0.0, 100.0),
            end: Offset(0.0, 0.0),
          ),
        ],
      ),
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
        title: 'initialize',
        color: FlutterFlowTheme.of(context).primary.withAlpha(0XFF),
        child: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
            body: Align(
              alignment: AlignmentDirectional(0.0, 0.0),
              child: InkWell(
                splashColor: Colors.transparent,
                focusColor: Colors.transparent,
                hoverColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () async {
                  context.pushNamed(
                    InitializeWidget.routeName,
                    queryParameters: {
                      'dataTimeStamp': serializeParam(
                        getCurrentTimestamp,
                        ParamType.DateTime,
                      ),
                    }.withoutNulls,
                  );
                },
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        FlutterFlowTheme.of(context).secondaryBackground,
                        FlutterFlowTheme.of(context).alternate
                      ],
                      stops: [0.0, 1.0],
                      begin: AlignmentDirectional(0.0, -1.0),
                      end: AlignmentDirectional(0, 1.0),
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 300.0,
                              height: 140.0,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  fit: BoxFit.contain,
                                  image: Image.asset(
                                    'assets/images/fastAEP.png',
                                  ).image,
                                ),
                                borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(16.0),
                                  bottomRight: Radius.circular(16.0),
                                  topLeft: Radius.circular(0.0),
                                  topRight: Radius.circular(0.0),
                                ),
                              ),
                              alignment: AlignmentDirectional(-1.0, 0.0),
                            ).animateOnPageLoad(
                                animationsMap['containerOnPageLoadAnimation']!),
                            if (false)
                              Column(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 16.0, 0.0, 0.0),
                                    child: AuthUserStreamWidget(
                                      builder: (context) => Text(
                                        valueOrDefault<String>(
                                          currentUserDisplayName,
                                          'Sem nome do Usuario',
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.manrope(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 16.0, 0.0, 0.0),
                                    child: Text(
                                      valueOrDefault<String>(
                                        FFAppState().appTitle,
                                        'Nenhum ambiente definido',
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.manrope(
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 16.0, 0.0, 0.0),
                                    child: AuthUserStreamWidget(
                                      builder: (context) => Text(
                                        valueOrDefault<String>(
                                          currentUserDocument?.papel?.name,
                                          'Nenhum papel definido',
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.manrope(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                          ],
                        ),
                      ),
                      wrapWithModel(
                        model: _model.buttonExitAppModel,
                        updateCallback: () => safeSetState(() {}),
                        child: ButtonExitAppWidget(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ));
  }
}
