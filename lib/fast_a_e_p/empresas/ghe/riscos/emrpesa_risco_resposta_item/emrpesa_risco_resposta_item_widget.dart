import '/auth/firebase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/fast_a_e_p/componentes/drop_down_classificacao/drop_down_classificacao_widget.dart';
import '/fast_a_e_p/componentes/drop_down_melhoria/drop_down_melhoria_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/instant_timer.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'emrpesa_risco_resposta_item_model.dart';
export 'emrpesa_risco_resposta_item_model.dart';

class EmrpesaRiscoRespostaItemWidget extends StatefulWidget {
  const EmrpesaRiscoRespostaItemWidget({
    super.key,
    required this.docGHE,
    required this.riscoId,
    required this.docEmpresa,
  });

  final EmpresasGheRow? docGHE;
  final String? riscoId;
  final EmpresasRow? docEmpresa;

  @override
  State<EmrpesaRiscoRespostaItemWidget> createState() =>
      _EmrpesaRiscoRespostaItemWidgetState();
}

class _EmrpesaRiscoRespostaItemWidgetState
    extends State<EmrpesaRiscoRespostaItemWidget> {
  late EmrpesaRiscoRespostaItemModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EmrpesaRiscoRespostaItemModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.existeResposta = await EmpresasGheRiscosTable().queryRows(
        queryFn: (q) => q
            .eqOrNull(
              'grupo_homogeneo_id',
              widget.docGHE?.id,
            )
            .eqOrNull(
              'risco_id',
              widget.riscoId,
            ),
      );
      if (_model.existeResposta!.length > 0) {
        _model.docRisco = _model.existeResposta?.firstOrNull;
        safeSetState(() {});
      } else {
        _model.respostaRiscoCriada = await EmpresasGheRiscosTable().insert({
          'grupo_homogeneo_id': widget.docGHE?.id,
          'risco_id': widget.riscoId,
          'ambiente_id': valueOrDefault(currentUserDocument?.ambienteId, ''),
          'escopo': 'privado',
          'criado_por': valueOrDefault(currentUserDocument?.usuarioId, ''),
          'atualizado_por': valueOrDefault(currentUserDocument?.usuarioId, ''),
          'atualizado_em': supaSerialize<DateTime>(getCurrentTimestamp),
          'data_avaliacao': supaSerialize<DateTime>(getCurrentTimestamp),
          'probabilidade': 0,
          'severidade': 0,
          'controle': 0,
        });
        _model.docRisco = _model.respostaRiscoCriada;
        safeSetState(() {});
      }

      safeSetState(() {
        _model.tfFonteAtividadeGeradoraTextController?.text =
            (_model.docRisco?.fonteGeradora != null &&
                    _model.docRisco?.fonteGeradora != ''
                ? _model.docRisco!.fonteGeradora!
                : '');
      });
      safeSetState(() {
        _model.tfObservacoesTextController?.text =
            (_model.docRisco?.obs != null && _model.docRisco?.obs != ''
                ? _model.docRisco!.obs!
                : '');
      });
      _model.buscaTodasMelhoriasMarcadasOnLoad =
          await EmpresasGheRiscosMelhoriasTable().queryRows(
        queryFn: (q) => q.eqOrNull(
          'risco_grupo_id',
          _model.docRisco?.id,
        ),
      );
      _model.onTerminate = true;
      _model.listaDocMelhoriasGrupo = _model.buscaTodasMelhoriasMarcadasOnLoad!
          .toList()
          .cast<EmpresasGheRiscosMelhoriasRow>();
      _model.listaMelhorias = _model.listaDocMelhoriasGrupo
          .map((e) => e.id)
          .toList()
          .toList()
          .cast<String>();
      safeSetState(() {});
      _model.listaMelhorias = _model.listaDocMelhoriasGrupo
          .map((e) => e.melhoriaId)
          .withoutNulls
          .toList()
          .toList()
          .cast<String>();
      safeSetState(() {});
      safeSetState(() {
        _model.ddProbabilidadeModel.dropDownValorValueController?.value =
            valueOrDefault<int>(
          _model.docRisco?.probabilidade,
          0,
        );
        _model.ddProbabilidadeModel.dropDownValorValue = valueOrDefault<int>(
          _model.docRisco?.probabilidade,
          0,
        );
      });
      safeSetState(() {
        _model.ddSeveridadeModel.dropDownValorValueController?.value =
            valueOrDefault<int>(
          _model.docRisco?.severidade,
          0,
        );
        _model.ddSeveridadeModel.dropDownValorValue = valueOrDefault<int>(
          _model.docRisco?.severidade,
          0,
        );
      });
    });

    _model.tfFonteAtividadeGeradoraTextController ??= TextEditingController();
    _model.tfFonteAtividadeGeradoraFocusNode ??= FocusNode();

    _model.tfObservacoesTextController ??= TextEditingController();
    _model.tfObservacoesFocusNode ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: _model.onTerminate,
      child: Container(
        decoration: BoxDecoration(),
        child: Container(
          decoration: BoxDecoration(),
          child: FutureBuilder<List<AmbientesRiscosRow>>(
            future: AmbientesRiscosTable().querySingleRow(
              queryFn: (q) => q.eqOrNull(
                'id',
                widget.riscoId,
              ),
            ),
            builder: (context, snapshot) {
              // Customize what your widget looks like when it's loading.
              if (!snapshot.hasData) {
                return Center(
                  child: SizedBox(
                    width: 50.0,
                    height: 50.0,
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        FlutterFlowTheme.of(context).primary,
                      ),
                    ),
                  ),
                );
              }
              List<AmbientesRiscosRow> riscoItemAmbientesRiscosRowList =
                  snapshot.data!;

              final riscoItemAmbientesRiscosRow =
                  riscoItemAmbientesRiscosRowList.isNotEmpty
                      ? riscoItemAmbientesRiscosRowList.first
                      : null;

              return Container(
                decoration: BoxDecoration(),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Padding(
                              padding: EdgeInsets.all(16.0),
                              child: Container(
                                decoration: BoxDecoration(
                                  boxShadow: [
                                    BoxShadow(
                                      blurRadius: 4.0,
                                      color: Color(0x33000000),
                                      offset: Offset(
                                        0.0,
                                        2.0,
                                      ),
                                    )
                                  ],
                                  gradient: LinearGradient(
                                    colors: [
                                      FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                      FlutterFlowTheme.of(context).alternate
                                    ],
                                    stops: [0.0, 1.0],
                                    begin: AlignmentDirectional(0.0, -1.0),
                                    end: AlignmentDirectional(0, 1.0),
                                  ),
                                  borderRadius: BorderRadius.circular(12.0),
                                  border: Border.all(
                                    color:
                                        FlutterFlowTheme.of(context).alternate,
                                  ),
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          8.0, 8.0, 8.0, 0.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            width: 60.0,
                                            height: 60.0,
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .alternate,
                                              image: DecorationImage(
                                                fit: BoxFit.cover,
                                                image: Image.network(
                                                  getCORSProxyUrl(
                                                    '500x500?logo',
                                                  ),
                                                ).image,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                if (riscoItemAmbientesRiscosRow
                                                            ?.imagem !=
                                                        null &&
                                                    riscoItemAmbientesRiscosRow
                                                            ?.imagem !=
                                                        '')
                                                  Expanded(
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsets.all(1.0),
                                                      child: Container(
                                                        width: 100.0,
                                                        height: 100.0,
                                                        decoration:
                                                            BoxDecoration(),
                                                        child: ClipRRect(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                          child:
                                                              CachedNetworkImage(
                                                            fadeInDuration:
                                                                Duration(
                                                                    milliseconds:
                                                                        500),
                                                            fadeOutDuration:
                                                                Duration(
                                                                    milliseconds:
                                                                        500),
                                                            imageUrl:
                                                                getCORSProxyUrl(
                                                              riscoItemAmbientesRiscosRow!
                                                                  .imagem!,
                                                            ),
                                                            width: 200.0,
                                                            height: 200.0,
                                                            fit: BoxFit.contain,
                                                            alignment:
                                                                Alignment(
                                                                    0.0, 0.0),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                if (riscoItemAmbientesRiscosRow
                                                            ?.imagem ==
                                                        null ||
                                                    riscoItemAmbientesRiscosRow
                                                            ?.imagem ==
                                                        '')
                                                  Expanded(
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsets.all(1.0),
                                                      child: Container(
                                                        width: 100.0,
                                                        height: 100.0,
                                                        decoration:
                                                            BoxDecoration(),
                                                        child: Icon(
                                                          Icons.photo,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primaryBackground,
                                                          size: 40.0,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                              ],
                                            ),
                                          ),
                                          Expanded(
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Expanded(
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    8.0,
                                                                    0.0,
                                                                    0.0,
                                                                    0.0),
                                                        child: Text(
                                                          valueOrDefault<
                                                              String>(
                                                            riscoItemAmbientesRiscosRow
                                                                ?.nome,
                                                            'S/N',
                                                          ),
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .titleLarge
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .outfit(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleLarge
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleLarge
                                                                      .fontStyle,
                                                                ),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleLarge
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleLarge
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ].divide(SizedBox(height: 12.0)),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Divider(
                                      thickness: 1.0,
                                      color: FlutterFlowTheme.of(context)
                                          .alternate,
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          8.0, 4.0, 8.0, 10.0),
                                      child: Text(
                                        valueOrDefault<String>(
                                          riscoItemAmbientesRiscosRow
                                              ?.descricao,
                                          'S/N',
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
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  16.0, 0.0, 16.0, 16.0),
                              child: Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  boxShadow: [
                                    BoxShadow(
                                      blurRadius: 4.0,
                                      color: Color(0x33000000),
                                      offset: Offset(
                                        0.0,
                                        2.0,
                                      ),
                                    )
                                  ],
                                  gradient: LinearGradient(
                                    colors: [
                                      FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                      FlutterFlowTheme.of(context).alternate
                                    ],
                                    stops: [0.0, 1.0],
                                    begin: AlignmentDirectional(0.0, -1.0),
                                    end: AlignmentDirectional(0, 1.0),
                                  ),
                                  borderRadius: BorderRadius.circular(12.0),
                                  border: Border.all(
                                    color:
                                        FlutterFlowTheme.of(context).alternate,
                                  ),
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.all(16.0),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            width: double.infinity,
                                            child: TextFormField(
                                              controller: _model
                                                  .tfFonteAtividadeGeradoraTextController,
                                              focusNode: _model
                                                  .tfFonteAtividadeGeradoraFocusNode,
                                              onChanged: (_) =>
                                                  EasyDebounce.debounce(
                                                '_model.tfFonteAtividadeGeradoraTextController',
                                                Duration(milliseconds: 1000),
                                                () async {
                                                  _model.riscoAtualizadoFonteAtividadeGeradora =
                                                      await EmpresasGheRiscosTable()
                                                          .update(
                                                    data: {
                                                      'fonte_geradora': _model
                                                          .tfFonteAtividadeGeradoraTextController
                                                          .text,
                                                    },
                                                    matchingRows: (rows) =>
                                                        rows.eqOrNull(
                                                      'id',
                                                      _model.docRisco?.id,
                                                    ),
                                                    returnRows: true,
                                                  );
                                                  _model.docRisco = _model
                                                      .riscoAtualizadoFonteAtividadeGeradora
                                                      ?.firstOrNull;
                                                  safeSetState(() {});

                                                  safeSetState(() {});
                                                },
                                              ),
                                              autofocus: false,
                                              obscureText: false,
                                              decoration: InputDecoration(
                                                isDense: true,
                                                labelText:
                                                    'Fonte / Atividade geradora',
                                                labelStyle: FlutterFlowTheme.of(
                                                        context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.manrope(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                                hintStyle: FlutterFlowTheme.of(
                                                        context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.manrope(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                                enabledBorder:
                                                    OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .alternate,
                                                    width: 1.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                focusedBorder:
                                                    OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .secondary,
                                                    width: 1.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                errorBorder: OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .error,
                                                    width: 1.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                focusedErrorBorder:
                                                    OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .error,
                                                    width: 1.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                filled: true,
                                                fillColor:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryBackground,
                                              ),
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        font:
                                                            GoogleFonts.manrope(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                              cursorColor:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              validator: _model
                                                  .tfFonteAtividadeGeradoraTextControllerValidator
                                                  .asValidator(context),
                                            ),
                                          ),
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Expanded(
                                                child:
                                                    FlutterFlowDropDown<String>(
                                                  controller: _model
                                                          .ddFrequenciaExposicaoValueController ??=
                                                      FormFieldController<
                                                          String>(
                                                    _model.ddFrequenciaExposicaoValue ??=
                                                        valueOrDefault<String>(
                                                      _model.docRisco != null
                                                          ? _model.docRisco
                                                              ?.frequenciaExposicao
                                                              ?.toString()
                                                          : '1',
                                                      '1',
                                                    ),
                                                  ),
                                                  options: List<String>.from([
                                                    '1',
                                                    '2',
                                                    '3',
                                                    '4',
                                                    '5',
                                                    '6',
                                                    '7'
                                                  ]),
                                                  optionLabels: [
                                                    'Frequência 1 dia',
                                                    'Frequência 2 dias',
                                                    'Frequência 3 dias',
                                                    'Frequência 4 dias',
                                                    'Frequência 5 dias',
                                                    'Frequência 6 dias',
                                                    'Frequência 7 dias'
                                                  ],
                                                  onChanged: (val) async {
                                                    safeSetState(() => _model
                                                            .ddFrequenciaExposicaoValue =
                                                        val);
                                                    _model.riscoAtualizadoFonteFrequenciaExposicao =
                                                        await EmpresasGheRiscosTable()
                                                            .update(
                                                      data: {
                                                        'frequencia_exposicao':
                                                            valueOrDefault<int>(
                                                          functions.strToInt(_model
                                                              .ddFrequenciaExposicaoValue),
                                                          0,
                                                        ),
                                                      },
                                                      matchingRows: (rows) =>
                                                          rows.eqOrNull(
                                                        'id',
                                                        _model.docRisco?.id,
                                                      ),
                                                      returnRows: true,
                                                    );
                                                    _model.docRisco = _model
                                                        .riscoAtualizadoFonteFrequenciaExposicao
                                                        ?.firstOrNull;
                                                    safeSetState(() {});

                                                    safeSetState(() {});
                                                  },
                                                  width: 130.0,
                                                  height: 40.0,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .bodyMedium
                                                      .override(
                                                        font:
                                                            GoogleFonts.manrope(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                  hintText: 'Frequência',
                                                  icon: Icon(
                                                    Icons
                                                        .keyboard_arrow_down_rounded,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .secondaryText,
                                                    size: 24.0,
                                                  ),
                                                  fillColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondaryBackground,
                                                  elevation: 2.0,
                                                  borderColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .alternate,
                                                  borderWidth: 0.0,
                                                  borderRadius: 8.0,
                                                  margin: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          12.0, 0.0, 12.0, 0.0),
                                                  hidesUnderline: true,
                                                  isOverButton: false,
                                                  isSearchable: false,
                                                  isMultiSelect: false,
                                                ),
                                              ),
                                              Expanded(
                                                child:
                                                    FlutterFlowDropDown<String>(
                                                  controller: _model
                                                          .ddControleValueController ??=
                                                      FormFieldController<
                                                          String>(
                                                    _model.ddControleValue ??=
                                                        valueOrDefault<String>(
                                                      _model.docRisco != null
                                                          ? valueOrDefault<
                                                              String>(
                                                              _model.docRisco
                                                                  ?.controle
                                                                  .toString(),
                                                              '0',
                                                            )
                                                          : '0',
                                                      '0',
                                                    ),
                                                  ),
                                                  options: List<String>.from(
                                                      ['0', '1', '2', '3']),
                                                  optionLabels: [
                                                    'Controle Inexistente',
                                                    'Controle Baixo',
                                                    'Controle Médio',
                                                    'Controle Alto'
                                                  ],
                                                  onChanged: (val) async {
                                                    safeSetState(() => _model
                                                        .ddControleValue = val);
                                                    _model.riscoAtualizadoControle =
                                                        await EmpresasGheRiscosTable()
                                                            .update(
                                                      data: {
                                                        'controle':
                                                            valueOrDefault<int>(
                                                          functions.strToInt(_model
                                                              .ddControleValue),
                                                          0,
                                                        ),
                                                      },
                                                      matchingRows: (rows) =>
                                                          rows.eqOrNull(
                                                        'id',
                                                        _model.docRisco?.id,
                                                      ),
                                                      returnRows: true,
                                                    );
                                                    _model.docRisco = _model
                                                        .riscoAtualizadoControle
                                                        ?.firstOrNull;
                                                    safeSetState(() {});

                                                    safeSetState(() {});
                                                  },
                                                  width: 110.0,
                                                  height: 40.0,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .bodyMedium
                                                      .override(
                                                        font:
                                                            GoogleFonts.manrope(
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                  hintText: 'Controle',
                                                  icon: Icon(
                                                    Icons
                                                        .keyboard_arrow_down_rounded,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .secondaryText,
                                                    size: 24.0,
                                                  ),
                                                  fillColor:
                                                      valueOrDefault<Color>(
                                                    () {
                                                      if (valueOrDefault<int>(
                                                            _model.docRisco
                                                                ?.controle,
                                                            0,
                                                          ) ==
                                                          0) {
                                                        return FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground;
                                                      } else if (valueOrDefault<
                                                              int>(
                                                            _model.docRisco
                                                                ?.controle,
                                                            0,
                                                          ) ==
                                                          1) {
                                                        return FlutterFlowTheme
                                                                .of(context)
                                                            .muitoAlto;
                                                      } else if (valueOrDefault<
                                                              int>(
                                                            _model.docRisco
                                                                ?.controle,
                                                            0,
                                                          ) ==
                                                          2) {
                                                        return FlutterFlowTheme
                                                                .of(context)
                                                            .baixo;
                                                      } else if (valueOrDefault<
                                                              int>(
                                                            _model.docRisco
                                                                ?.controle,
                                                            0,
                                                          ) ==
                                                          3) {
                                                        return FlutterFlowTheme
                                                                .of(context)
                                                            .trivial;
                                                      } else {
                                                        return FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground;
                                                      }
                                                    }(),
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryBackground,
                                                  ),
                                                  elevation: 2.0,
                                                  borderColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .alternate,
                                                  borderWidth: 0.0,
                                                  borderRadius: 8.0,
                                                  margin: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          12.0, 0.0, 12.0, 0.0),
                                                  hidesUnderline: true,
                                                  isOverButton: false,
                                                  isSearchable: false,
                                                  isMultiSelect: false,
                                                ),
                                              ),
                                            ].divide(SizedBox(width: 16.0)),
                                          ),
                                        ].divide(SizedBox(height: 16.0)),
                                      ),
                                    ),
                                    Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Container(
                                          width: double.infinity,
                                          child: Slider(
                                            activeColor:
                                                FlutterFlowTheme.of(context)
                                                    .primary,
                                            inactiveColor:
                                                FlutterFlowTheme.of(context)
                                                    .alternate,
                                            min: 5.0,
                                            max: 720.0,
                                            value: _model
                                                    .sliderTempoExposicaoValue ??=
                                                valueOrDefault<double>(
                                              _model.docRisco != null
                                                  ? valueOrDefault<double>(
                                                      _model.docRisco
                                                          ?.tempoExposicao
                                                          ?.toDouble(),
                                                      5.0,
                                                    )
                                                  : 5.0,
                                              5.0,
                                            ),
                                            label: _model
                                                .sliderTempoExposicaoValue
                                                ?.toStringAsFixed(0),
                                            divisions: 143,
                                            onChanged: (newValue) async {
                                              newValue = double.parse(
                                                  newValue.toStringAsFixed(0));
                                              safeSetState(() => _model
                                                      .sliderTempoExposicaoValue =
                                                  newValue);
                                              _model.riscoAtualizadoTempoExposicao =
                                                  await EmpresasGheRiscosTable()
                                                      .update(
                                                data: {
                                                  'tempo_exposicao':
                                                      valueOrDefault<int>(
                                                    functions.strToInt(
                                                        valueOrDefault<String>(
                                                      _model
                                                          .sliderTempoExposicaoValue
                                                          ?.toString(),
                                                      '5',
                                                    )),
                                                    5,
                                                  ),
                                                },
                                                matchingRows: (rows) =>
                                                    rows.eqOrNull(
                                                  'id',
                                                  _model.docRisco?.id,
                                                ),
                                                returnRows: true,
                                              );
                                              _model.docRisco = _model
                                                  .riscoAtualizadoTempoExposicao
                                                  ?.firstOrNull;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                        ),
                                        if (_model.sliderTempoExposicaoValue !=
                                            null)
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    24.0, 0.0, 24.0, 0.0),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  '${valueOrDefault<String>(
                                                    formatNumber(
                                                      _model
                                                          .sliderTempoExposicaoValue,
                                                      formatType:
                                                          FormatType.custom,
                                                      format: '##0',
                                                      locale: '',
                                                    ),
                                                    '5',
                                                  )} minutos',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font:
                                                            GoogleFonts.manrope(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                                Text(
                                                  valueOrDefault<String>(
                                                    functions
                                                        .convertMinutosInhoraMinutos(
                                                            functions.strToInt(
                                                                valueOrDefault<
                                                                    String>(
                                                      _model
                                                          .sliderTempoExposicaoValue
                                                          ?.toString(),
                                                      '5',
                                                    ))),
                                                    '5',
                                                  ),
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font:
                                                            GoogleFonts.manrope(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ].divide(SizedBox(width: 16.0)),
                                            ),
                                          ),
                                      ],
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          16.0, 16.0, 16.0, 16.0),
                                      child: Container(
                                        width: double.infinity,
                                        child: TextFormField(
                                          controller: _model
                                              .tfObservacoesTextController,
                                          focusNode:
                                              _model.tfObservacoesFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.tfObservacoesTextController',
                                            Duration(milliseconds: 1000),
                                            () async {
                                              _model.riscoAtualizadoObservacoes =
                                                  await EmpresasGheRiscosTable()
                                                      .update(
                                                data: {
                                                  'obs': _model
                                                      .tfObservacoesTextController
                                                      .text,
                                                },
                                                matchingRows: (rows) =>
                                                    rows.eqOrNull(
                                                  'id',
                                                  _model.docRisco?.id,
                                                ),
                                                returnRows: true,
                                              );
                                              _model.docRisco = _model
                                                  .riscoAtualizadoObservacoes
                                                  ?.firstOrNull;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelText: 'Observações',
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.manrope(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.manrope(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .alternate,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.manrope(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          validator: _model
                                              .tfObservacoesTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  16.0, 0.0, 16.0, 0.0),
                              child: Container(
                                decoration: BoxDecoration(
                                  boxShadow: [
                                    BoxShadow(
                                      blurRadius: 4.0,
                                      color: Color(0x33000000),
                                      offset: Offset(
                                        0.0,
                                        2.0,
                                      ),
                                    )
                                  ],
                                  gradient: LinearGradient(
                                    colors: [
                                      FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                      FlutterFlowTheme.of(context).alternate
                                    ],
                                    stops: [0.0, 1.0],
                                    begin: AlignmentDirectional(0.0, -1.0),
                                    end: AlignmentDirectional(0, 1.0),
                                  ),
                                  borderRadius: BorderRadius.circular(12.0),
                                  border: Border.all(
                                    color:
                                        FlutterFlowTheme.of(context).alternate,
                                  ),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(16.0),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    8.0, 0.0, 8.0, 0.0),
                                            child: Icon(
                                              Icons.trending_up,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                              size: 24.0,
                                            ),
                                          ),
                                          Expanded(
                                            child: Text(
                                              'PROBABILIDADE',
                                              style: FlutterFlowTheme.of(
                                                      context)
                                                  .titleMedium
                                                  .override(
                                                    font: GoogleFonts.manrope(
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .titleMedium
                                                              .fontStyle,
                                                    ),
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primaryText,
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.w600,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .titleMedium
                                                            .fontStyle,
                                                  ),
                                            ),
                                          ),
                                          wrapWithModel(
                                            model: _model.ddProbabilidadeModel,
                                            updateCallback: () =>
                                                safeSetState(() {}),
                                            updateOnChange: true,
                                            child: DropDownClassificacaoWidget(
                                              valorSetado: valueOrDefault<int>(
                                                _model.docRisco?.probabilidade,
                                                0,
                                              ),
                                              onSelect: (valor) async {
                                                if (_model.docRisco != null) {
                                                  _model.riscoAtualizadoProbabilidade =
                                                      await EmpresasGheRiscosTable()
                                                          .update(
                                                    data: {
                                                      'probabilidade':
                                                          valueOrDefault<int>(
                                                        _model
                                                            .ddProbabilidadeModel
                                                            .valorSet,
                                                        0,
                                                      ),
                                                      'soma_resposta':
                                                          valueOrDefault<int>(
                                                        valueOrDefault<int>(
                                                              _model
                                                                  .ddProbabilidadeModel
                                                                  .valorSet,
                                                              0,
                                                            ) +
                                                            valueOrDefault<int>(
                                                              _model
                                                                  .ddSeveridadeModel
                                                                  .valorSet,
                                                              0,
                                                            ),
                                                        0,
                                                      ),
                                                    },
                                                    matchingRows: (rows) =>
                                                        rows.eqOrNull(
                                                      'id',
                                                      _model.docRisco?.id,
                                                    ),
                                                    returnRows: true,
                                                  );
                                                  if (_model
                                                          .riscoAtualizadoProbabilidade!
                                                          .length >
                                                      0) {
                                                    _model.docRisco = _model
                                                        .riscoAtualizadoProbabilidade
                                                        ?.firstOrNull;
                                                    safeSetState(() {});
                                                  }
                                                } else {
                                                  await showDialog(
                                                    context: context,
                                                    builder:
                                                        (alertDialogContext) {
                                                      return WebViewAware(
                                                        child: AlertDialog(
                                                          title: Text(
                                                              'docRisco vazio!'),
                                                          actions: [
                                                            TextButton(
                                                              onPressed: () =>
                                                                  Navigator.pop(
                                                                      alertDialogContext),
                                                              child: Text('Ok'),
                                                            ),
                                                          ],
                                                        ),
                                                      );
                                                    },
                                                  );
                                                }

                                                safeSetState(() {});
                                              },
                                            ),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    8.0, 0.0, 8.0, 0.0),
                                            child: Icon(
                                              Icons.warning_rounded,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .error,
                                              size: 24.0,
                                            ),
                                          ),
                                          Expanded(
                                            child: Text(
                                              'SEVERIDADE',
                                              style: FlutterFlowTheme.of(
                                                      context)
                                                  .titleMedium
                                                  .override(
                                                    font: GoogleFonts.manrope(
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .titleMedium
                                                              .fontStyle,
                                                    ),
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primaryText,
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.w600,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .titleMedium
                                                            .fontStyle,
                                                  ),
                                            ),
                                          ),
                                          wrapWithModel(
                                            model: _model.ddSeveridadeModel,
                                            updateCallback: () =>
                                                safeSetState(() {}),
                                            updateOnChange: true,
                                            child: DropDownClassificacaoWidget(
                                              valorSetado: valueOrDefault<int>(
                                                _model.docRisco?.severidade,
                                                0,
                                              ),
                                              onSelect: (valor) async {
                                                if (_model.docRisco != null) {
                                                  _model.riscoAtualizadoSeveridade =
                                                      await EmpresasGheRiscosTable()
                                                          .update(
                                                    data: {
                                                      'soma_resposta':
                                                          valueOrDefault<int>(
                                                        valueOrDefault<int>(
                                                              _model
                                                                  .ddProbabilidadeModel
                                                                  .valorSet,
                                                              0,
                                                            ) +
                                                            valueOrDefault<int>(
                                                              _model
                                                                  .ddSeveridadeModel
                                                                  .valorSet,
                                                              0,
                                                            ),
                                                        0,
                                                      ),
                                                      'severidade': _model
                                                          .ddSeveridadeModel
                                                          .valorSet,
                                                    },
                                                    matchingRows: (rows) =>
                                                        rows.eqOrNull(
                                                      'id',
                                                      _model.docRisco?.id,
                                                    ),
                                                    returnRows: true,
                                                  );
                                                  if (_model
                                                          .riscoAtualizadoSeveridade!
                                                          .length >
                                                      0) {
                                                    _model.docRisco = _model
                                                        .riscoAtualizadoSeveridade
                                                        ?.firstOrNull;
                                                    safeSetState(() {});
                                                  }
                                                } else {
                                                  await showDialog(
                                                    context: context,
                                                    builder:
                                                        (alertDialogContext) {
                                                      return WebViewAware(
                                                        child: AlertDialog(
                                                          title: Text(
                                                              'docRisco vazio!'),
                                                          actions: [
                                                            TextButton(
                                                              onPressed: () =>
                                                                  Navigator.pop(
                                                                      alertDialogContext),
                                                              child: Text('Ok'),
                                                            ),
                                                          ],
                                                        ),
                                                      );
                                                    },
                                                  );
                                                }

                                                safeSetState(() {});
                                              },
                                            ),
                                          ),
                                        ],
                                      ),
                                    ].divide(SizedBox(height: 16.0)),
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  16.0, 16.0, 16.0, 0.0),
                              child: Material(
                                color: Colors.transparent,
                                elevation: 4.0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                child: Container(
                                  decoration: BoxDecoration(
                                    boxShadow: [
                                      BoxShadow(
                                        blurRadius: 4.0,
                                        color: Color(0x20000000),
                                        offset: Offset(
                                          0.0,
                                          2.0,
                                        ),
                                      )
                                    ],
                                    gradient: LinearGradient(
                                      colors: [
                                        FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                        FlutterFlowTheme.of(context).alternate
                                      ],
                                      stops: [0.0, 1.0],
                                      begin: AlignmentDirectional(0.0, -1.0),
                                      end: AlignmentDirectional(0, 1.0),
                                    ),
                                    borderRadius: BorderRadius.circular(12.0),
                                    border: Border.all(
                                      color: FlutterFlowTheme.of(context)
                                          .alternate,
                                    ),
                                  ),
                                  child: Container(
                                    decoration: BoxDecoration(),
                                    child: Padding(
                                      padding: EdgeInsets.all(16.0),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.max,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Grau de Risco',
                                            style: FlutterFlowTheme.of(context)
                                                .titleLarge
                                                .override(
                                                  font: GoogleFonts.outfit(
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .titleLarge
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .titleLarge
                                                            .fontStyle,
                                                  ),
                                                  letterSpacing: 0.0,
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleLarge
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleLarge
                                                          .fontStyle,
                                                ),
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 16.0, 0.0, 16.0),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      'Baseado nas suas respostas:',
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
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  8.0,
                                                                  0.0,
                                                                  0.0),
                                                      child: Text(
                                                        valueOrDefault<String>(
                                                          () {
                                                            if (_model.docRisco!
                                                                    .somaResposta <
                                                                2) {
                                                              return '--';
                                                            } else if ((_model
                                                                        .docRisco!
                                                                        .somaResposta >=
                                                                    2) &&
                                                                (_model.docRisco!
                                                                        .somaResposta <=
                                                                    3)) {
                                                              return 'TRIVIAL';
                                                            } else if ((_model
                                                                        .docRisco!
                                                                        .somaResposta >=
                                                                    4) &&
                                                                (_model.docRisco!
                                                                        .somaResposta <=
                                                                    5)) {
                                                              return 'BAIXO';
                                                            } else if ((_model
                                                                        .docRisco!
                                                                        .somaResposta >=
                                                                    6) &&
                                                                (_model.docRisco!
                                                                        .somaResposta <=
                                                                    7)) {
                                                              return 'MODERADO';
                                                            } else if (_model
                                                                    .docRisco
                                                                    ?.somaResposta ==
                                                                8) {
                                                              return 'ALTO';
                                                            } else if ((_model
                                                                        .docRisco!
                                                                        .somaResposta >=
                                                                    9) &&
                                                                (_model.docRisco!
                                                                        .somaResposta <=
                                                                    10)) {
                                                              return 'MUITO ALTO';
                                                            } else {
                                                              return '';
                                                            }
                                                          }(),
                                                          '--',
                                                        ),
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .headlineMedium
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .outfit(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .headlineMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  color:
                                                                      valueOrDefault<
                                                                          Color>(
                                                                    () {
                                                                      if (_model
                                                                              .docRisco!
                                                                              .somaResposta <
                                                                          2) {
                                                                        return FlutterFlowTheme.of(context)
                                                                            .secondaryText;
                                                                      } else if ((_model.docRisco!.somaResposta >=
                                                                              2) &&
                                                                          (_model.docRisco!.somaResposta <=
                                                                              3)) {
                                                                        return FlutterFlowTheme.of(context)
                                                                            .trivial;
                                                                      } else if ((_model.docRisco!.somaResposta >=
                                                                              4) &&
                                                                          (_model.docRisco!.somaResposta <=
                                                                              5)) {
                                                                        return FlutterFlowTheme.of(context)
                                                                            .baixo;
                                                                      } else if ((_model.docRisco!.somaResposta >=
                                                                              6) &&
                                                                          (_model.docRisco!.somaResposta <=
                                                                              7)) {
                                                                        return FlutterFlowTheme.of(context)
                                                                            .moderado;
                                                                      } else if (_model
                                                                              .docRisco
                                                                              ?.somaResposta ==
                                                                          8) {
                                                                        return FlutterFlowTheme.of(context)
                                                                            .alto;
                                                                      } else if ((_model.docRisco!.somaResposta >=
                                                                              9) &&
                                                                          (_model.docRisco!.somaResposta <=
                                                                              10)) {
                                                                        return FlutterFlowTheme.of(context)
                                                                            .muitoAlto;
                                                                      } else {
                                                                        return Color(
                                                                            0x00000000);
                                                                      }
                                                                    }(),
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondaryText,
                                                                  ),
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .headlineMedium
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                Material(
                                                  color: Colors.transparent,
                                                  elevation: 10.0,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            40.0),
                                                  ),
                                                  child: Container(
                                                    width: 80.0,
                                                    height: 80.0,
                                                    decoration: BoxDecoration(
                                                      color:
                                                          valueOrDefault<Color>(
                                                        () {
                                                          if (_model.docRisco!
                                                                  .somaResposta <
                                                              2) {
                                                            return FlutterFlowTheme
                                                                    .of(context)
                                                                .secondaryText;
                                                          } else if ((_model
                                                                      .docRisco!
                                                                      .somaResposta >=
                                                                  2) &&
                                                              (_model.docRisco!
                                                                      .somaResposta <=
                                                                  3)) {
                                                            return FlutterFlowTheme
                                                                    .of(context)
                                                                .trivial;
                                                          } else if ((_model
                                                                      .docRisco!
                                                                      .somaResposta >=
                                                                  4) &&
                                                              (_model.docRisco!
                                                                      .somaResposta <=
                                                                  5)) {
                                                            return FlutterFlowTheme
                                                                    .of(context)
                                                                .baixo;
                                                          } else if ((_model
                                                                      .docRisco!
                                                                      .somaResposta >=
                                                                  6) &&
                                                              (_model.docRisco!
                                                                      .somaResposta <=
                                                                  7)) {
                                                            return FlutterFlowTheme
                                                                    .of(context)
                                                                .moderado;
                                                          } else if (_model
                                                                  .docRisco
                                                                  ?.somaResposta ==
                                                              8) {
                                                            return FlutterFlowTheme
                                                                    .of(context)
                                                                .alto;
                                                          } else if ((_model
                                                                      .docRisco!
                                                                      .somaResposta >=
                                                                  9) &&
                                                              (_model.docRisco!
                                                                      .somaResposta <=
                                                                  10)) {
                                                            return FlutterFlowTheme
                                                                    .of(context)
                                                                .muitoAlto;
                                                          } else {
                                                            return Color(
                                                                0x00000000);
                                                          }
                                                        }(),
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .secondaryText,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              40.0),
                                                    ),
                                                    child: Builder(
                                                      builder: (context) {
                                                        if (_model.docRisco!
                                                                .somaResposta <
                                                            2) {
                                                          return Align(
                                                            alignment:
                                                                AlignmentDirectional(
                                                                    0.0, 0.0),
                                                            child: Icon(
                                                              Icons
                                                                  .question_mark,
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .info,
                                                              size: 48.0,
                                                            ),
                                                          );
                                                        } else if ((_model
                                                                    .docRisco!
                                                                    .somaResposta >=
                                                                2) &&
                                                            (_model.docRisco!
                                                                    .somaResposta <=
                                                                3)) {
                                                          return Align(
                                                            alignment:
                                                                AlignmentDirectional(
                                                                    0.0, 0.0),
                                                            child: FaIcon(
                                                              FontAwesomeIcons
                                                                  .thermometerEmpty,
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .info,
                                                              size: 48.0,
                                                            ),
                                                          );
                                                        } else if ((_model
                                                                    .docRisco!
                                                                    .somaResposta >=
                                                                4) &&
                                                            (_model.docRisco!
                                                                    .somaResposta <=
                                                                5)) {
                                                          return Align(
                                                            alignment:
                                                                AlignmentDirectional(
                                                                    0.0, 0.0),
                                                            child: FaIcon(
                                                              FontAwesomeIcons
                                                                  .thermometerQuarter,
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .info,
                                                              size: 48.0,
                                                            ),
                                                          );
                                                        } else if ((_model
                                                                    .docRisco!
                                                                    .somaResposta >=
                                                                6) &&
                                                            (_model.docRisco!
                                                                    .somaResposta <=
                                                                7)) {
                                                          return Align(
                                                            alignment:
                                                                AlignmentDirectional(
                                                                    0.0, 0.0),
                                                            child: FaIcon(
                                                              FontAwesomeIcons
                                                                  .thermometerHalf,
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .info,
                                                              size: 48.0,
                                                            ),
                                                          );
                                                        } else if (_model
                                                                .docRisco
                                                                ?.somaResposta ==
                                                            8) {
                                                          return Align(
                                                            alignment:
                                                                AlignmentDirectional(
                                                                    0.0, 0.0),
                                                            child: FaIcon(
                                                              FontAwesomeIcons
                                                                  .thermometerThreeQuarters,
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .info,
                                                              size: 48.0,
                                                            ),
                                                          );
                                                        } else if ((_model
                                                                    .docRisco!
                                                                    .somaResposta >=
                                                                9) &&
                                                            (_model.docRisco!
                                                                    .somaResposta <=
                                                                10)) {
                                                          return Align(
                                                            alignment:
                                                                AlignmentDirectional(
                                                                    0.0, 0.0),
                                                            child: FaIcon(
                                                              FontAwesomeIcons
                                                                  .thermometerFull,
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .info,
                                                              size: 48.0,
                                                            ),
                                                          );
                                                        } else {
                                                          return Align(
                                                            alignment:
                                                                AlignmentDirectional(
                                                                    0.0, 0.0),
                                                            child: Icon(
                                                              Icons
                                                                  .warning_amber_rounded,
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .info,
                                                              size: 48.0,
                                                            ),
                                                          );
                                                        }
                                                      },
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          if (false)
                                            Text(
                                              'Recomendação: É necessário implementar medidas de controle adicionais imediatamente antes de iniciar a atividade.',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        font:
                                                            GoogleFonts.manrope(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                            ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            if (!_model.docRisco!.melhoriaInformada)
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    16.0, 16.0, 16.0, 16.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    FFButtonWidget(
                                      onPressed: () async {
                                        _model.docRiscoAtualizadoExibirMelhorias =
                                            await EmpresasGheRiscosTable()
                                                .update(
                                          data: {
                                            'melhoria_informada': !_model
                                                .docRisco!.melhoriaInformada,
                                          },
                                          matchingRows: (rows) => rows.eqOrNull(
                                            'id',
                                            _model.docRisco?.id,
                                          ),
                                          returnRows: true,
                                        );
                                        _model.docRisco = _model
                                            .docRiscoAtualizadoExibirMelhorias
                                            ?.firstOrNull;
                                        safeSetState(() {});

                                        safeSetState(() {});
                                      },
                                      text: 'Informar melhorias...',
                                      options: FFButtonOptions(
                                        height: 30.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .secondary,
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
                                              color: Colors.white,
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
                                        elevation: 0.0,
                                        borderRadius:
                                            BorderRadius.circular(8.0),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            if (_model.docRisco?.melhoriaInformada ?? true)
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    16.0, 16.0, 16.0, 40.0),
                                child: Material(
                                  color: Colors.transparent,
                                  elevation: 4.0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12.0),
                                  ),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      boxShadow: [
                                        BoxShadow(
                                          blurRadius: 4.0,
                                          color: Color(0x20000000),
                                          offset: Offset(
                                            0.0,
                                            2.0,
                                          ),
                                        )
                                      ],
                                      gradient: LinearGradient(
                                        colors: [
                                          FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                          FlutterFlowTheme.of(context).alternate
                                        ],
                                        stops: [0.0, 1.0],
                                        begin: AlignmentDirectional(0.0, -1.0),
                                        end: AlignmentDirectional(0, 1.0),
                                      ),
                                      borderRadius: BorderRadius.circular(12.0),
                                      border: Border.all(
                                        color: FlutterFlowTheme.of(context)
                                            .alternate,
                                      ),
                                    ),
                                    child: FutureBuilder<
                                        List<AmbientesMelhoriasRow>>(
                                      future:
                                          AmbientesMelhoriasTable().queryRows(
                                        queryFn: (q) => q
                                            .eqOrNull(
                                              'ambiente_id',
                                              widget.docEmpresa?.ambienteId,
                                            )
                                            .order('nome', ascending: true),
                                      ),
                                      builder: (context, snapshot) {
                                        // Customize what your widget looks like when it's loading.
                                        if (!snapshot.hasData) {
                                          return Center(
                                            child: SizedBox(
                                              width: 50.0,
                                              height: 50.0,
                                              child: CircularProgressIndicator(
                                                valueColor:
                                                    AlwaysStoppedAnimation<
                                                        Color>(
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                                ),
                                              ),
                                            ),
                                          );
                                        }
                                        List<AmbientesMelhoriasRow>
                                            todasMelhoriasAmbientesMelhoriasRowList =
                                            snapshot.data!;

                                        return Container(
                                          decoration: BoxDecoration(),
                                          child: Padding(
                                            padding: EdgeInsets.all(16.0),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 0.0, 0.0, 16.0),
                                                  child: Text(
                                                    'Melhorias',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .titleLarge
                                                        .override(
                                                          font: GoogleFonts
                                                              .outfit(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleLarge
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleLarge
                                                                    .fontStyle,
                                                          ),
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleLarge
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleLarge
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                ),
                                                if (false)
                                                  Text(
                                                    'Recomendação: É necessário implementar medidas de controle adicionais imediatamente antes de iniciar a atividade.',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          font: GoogleFonts
                                                              .manrope(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                if (_model
                                                    .onRefreshPainelMelhorias)
                                                  Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      FlutterFlowDropDown<
                                                          String>(
                                                        multiSelectController: _model
                                                                .ddMelhoriasValueController ??=
                                                            FormListFieldController<
                                                                String>(_model
                                                                    .ddMelhoriasValue ??=
                                                                List<
                                                                    String>.from(
                                                          _model.listaDocMelhoriasGrupo
                                                                  .map((e) => e
                                                                      .melhoriaId)
                                                                  .withoutNulls
                                                                  .toList() ??
                                                              [],
                                                        )),
                                                        options: List<
                                                                String>.from(
                                                            todasMelhoriasAmbientesMelhoriasRowList
                                                                .map(
                                                                    (e) => e.id)
                                                                .toList()),
                                                        optionLabels:
                                                            todasMelhoriasAmbientesMelhoriasRowList
                                                                .map((e) =>
                                                                    e.nome)
                                                                .toList(),
                                                        width: double.infinity,
                                                        height: 40.0,
                                                        searchHintTextStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .manrope(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                        searchTextStyle:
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
                                                        textStyle:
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
                                                        hintText:
                                                            'Selecionar  opções...',
                                                        searchHintText:
                                                            'Digite a melhoria...',
                                                        icon: Icon(
                                                          Icons
                                                              .keyboard_arrow_down_rounded,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primaryText,
                                                          size: 24.0,
                                                        ),
                                                        fillColor: FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground,
                                                        elevation: 2.0,
                                                        borderColor:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .secondaryText,
                                                        borderWidth: 0.0,
                                                        borderRadius: 8.0,
                                                        margin:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    12.0,
                                                                    0.0,
                                                                    12.0,
                                                                    0.0),
                                                        hidesUnderline: true,
                                                        isOverButton: false,
                                                        isSearchable: true,
                                                        isMultiSelect: true,
                                                        onMultiSelectChanged:
                                                            (val) async {
                                                          safeSetState(() =>
                                                              _model.ddMelhoriasValue =
                                                                  val);
                                                          _model.listaMelhorias =
                                                              _model
                                                                  .ddMelhoriasValue!
                                                                  .toList()
                                                                  .cast<
                                                                      String>();
                                                          _model.indexLocal = 0;
                                                          _model.onRefreshListaMelhorias =
                                                              false;
                                                          safeSetState(() {});
                                                          _model.melhoriasGrupoExistentes =
                                                              await EmpresasGheRiscosMelhoriasTable()
                                                                  .queryRows(
                                                            queryFn: (q) => q
                                                                .eqOrNull(
                                                                  'risco_grupo_id',
                                                                  _model
                                                                      .docRisco
                                                                      ?.id,
                                                                )
                                                                .inFilterOrNull(
                                                                  'melhoria_id',
                                                                  _model
                                                                      .listaMelhorias,
                                                                ),
                                                          );
                                                          _model.listaMelhoriasGravadasNoBanco =
                                                              _model
                                                                  .melhoriasGrupoExistentes!
                                                                  .map((e) => e
                                                                      .melhoriaId)
                                                                  .withoutNulls
                                                                  .toList()
                                                                  .cast<
                                                                      String>();
                                                          safeSetState(() {});
                                                          while (_model
                                                                  .indexLocal <
                                                              valueOrDefault<
                                                                  int>(
                                                                _model
                                                                    .ddMelhoriasValue
                                                                    ?.length,
                                                                0,
                                                              )) {
                                                            safeSetState(() {});
                                                            if (!_model
                                                                .listaMelhoriasGravadasNoBanco
                                                                .contains(_model
                                                                    .listaMelhorias
                                                                    .elementAtOrNull(
                                                                        _model
                                                                            .indexLocal))) {
                                                              await EmpresasGheRiscosMelhoriasTable()
                                                                  .insert({
                                                                'risco_grupo_id':
                                                                    _model
                                                                        .docRisco
                                                                        ?.id,
                                                                'melhoria_id': _model
                                                                    .listaMelhorias
                                                                    .elementAtOrNull(
                                                                        _model
                                                                            .indexLocal),
                                                                'prioridade': 0,
                                                                'ambiente_id': widget
                                                                    .docEmpresa
                                                                    ?.ambienteId,
                                                                'escopo':
                                                                    'privado',
                                                                'criado_por':
                                                                    valueOrDefault(
                                                                        currentUserDocument
                                                                            ?.usuarioId,
                                                                        ''),
                                                                'atualizado_por':
                                                                    valueOrDefault(
                                                                        currentUserDocument
                                                                            ?.usuarioId,
                                                                        ''),
                                                                'atualizado_em':
                                                                    supaSerialize<
                                                                            DateTime>(
                                                                        getCurrentTimestamp),
                                                                'responsavel':
                                                                    '',
                                                                'prazo': supaSerialize<
                                                                        DateTime>(
                                                                    getCurrentTimestamp),
                                                              });
                                                            }
                                                            _model.indexLocal =
                                                                _model.indexLocal +
                                                                    1;
                                                            safeSetState(() {});
                                                          }
                                                          _model.buscaTodasMelhoriasMarcadas =
                                                              await EmpresasGheRiscosMelhoriasTable()
                                                                  .queryRows(
                                                            queryFn: (q) =>
                                                                q.eqOrNull(
                                                              'risco_grupo_id',
                                                              _model
                                                                  .docRisco?.id,
                                                            ),
                                                          );
                                                          _model.listaDocMelhoriasGrupo = _model
                                                              .buscaTodasMelhoriasMarcadas!
                                                              .toList()
                                                              .cast<
                                                                  EmpresasGheRiscosMelhoriasRow>();
                                                          _model.indexLocal = 0;
                                                          safeSetState(() {});
                                                          while (_model
                                                                  .indexLocal <
                                                              _model
                                                                  .listaDocMelhoriasGrupo
                                                                  .length) {
                                                            safeSetState(() {});
                                                            if (!_model
                                                                .listaMelhorias
                                                                .contains(_model
                                                                    .listaDocMelhoriasGrupo
                                                                    .elementAtOrNull(
                                                                        _model
                                                                            .indexLocal)
                                                                    ?.melhoriaId)) {
                                                              await EmpresasGheRiscosMelhoriasTable()
                                                                  .delete(
                                                                matchingRows:
                                                                    (rows) => rows
                                                                        .eqOrNull(
                                                                  'id',
                                                                  _model
                                                                      .listaDocMelhoriasGrupo
                                                                      .elementAtOrNull(
                                                                          _model
                                                                              .indexLocal)
                                                                      ?.id,
                                                                ),
                                                              );
                                                              _model.removeAtIndexFromListaDocMelhoriasGrupo(
                                                                  _model
                                                                      .indexLocal);
                                                              safeSetState(
                                                                  () {});
                                                            }
                                                            _model.indexLocal =
                                                                _model.indexLocal +
                                                                    1;
                                                            safeSetState(() {});
                                                          }
                                                          _model.listaMelhorias =
                                                              _model
                                                                  .listaDocMelhoriasGrupo
                                                                  .map((e) => e
                                                                      .melhoriaId)
                                                                  .withoutNulls
                                                                  .toList()
                                                                  .cast<
                                                                      String>();
                                                          safeSetState(() {});
                                                          _model.dropdownMelhoriasRefresh =
                                                              InstantTimer
                                                                  .periodic(
                                                            duration: Duration(
                                                                milliseconds:
                                                                    1000),
                                                            callback:
                                                                (timer) async {
                                                              await Future
                                                                  .delayed(
                                                                Duration(
                                                                  milliseconds:
                                                                      1000,
                                                                ),
                                                              );
                                                              _model.onRefreshListaMelhorias =
                                                                  true;
                                                              safeSetState(
                                                                  () {});
                                                              _model
                                                                  .dropdownMelhoriasRefresh
                                                                  ?.cancel();
                                                            },
                                                            startImmediately:
                                                                true,
                                                          );

                                                          safeSetState(() {});
                                                        },
                                                      ),
                                                      if (_model
                                                          .onRefreshListaMelhorias)
                                                        Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      0.0,
                                                                      4.0,
                                                                      0.0,
                                                                      0.0),
                                                          child: StreamBuilder<
                                                              List<
                                                                  EmpresasGheRiscosMelhoriasRow>>(
                                                            stream: _model.listViewSupabaseStream ??= SupaFlow
                                                                .client
                                                                .from(
                                                                    "empresas_ghe_riscos_melhorias")
                                                                .stream(
                                                                    primaryKey: [
                                                                      'id'
                                                                    ])
                                                                .eqOrNull(
                                                                  'risco_grupo_id',
                                                                  _model
                                                                      .docRisco
                                                                      ?.id,
                                                                )
                                                                .map((list) => list
                                                                    .map((item) =>
                                                                        EmpresasGheRiscosMelhoriasRow(
                                                                            item))
                                                                    .toList()),
                                                            builder: (context,
                                                                snapshot) {
                                                              // Customize what your widget looks like when it's loading.
                                                              if (!snapshot
                                                                  .hasData) {
                                                                return Center(
                                                                  child:
                                                                      SizedBox(
                                                                    width: 50.0,
                                                                    height:
                                                                        50.0,
                                                                    child:
                                                                        CircularProgressIndicator(
                                                                      valueColor:
                                                                          AlwaysStoppedAnimation<
                                                                              Color>(
                                                                        FlutterFlowTheme.of(context)
                                                                            .primary,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                );
                                                              }
                                                              List<EmpresasGheRiscosMelhoriasRow>
                                                                  listViewEmpresasGheRiscosMelhoriasRowList =
                                                                  snapshot
                                                                      .data!;

                                                              return ListView
                                                                  .builder(
                                                                padding:
                                                                    EdgeInsets
                                                                        .zero,
                                                                primary: false,
                                                                shrinkWrap:
                                                                    true,
                                                                scrollDirection:
                                                                    Axis.vertical,
                                                                itemCount:
                                                                    listViewEmpresasGheRiscosMelhoriasRowList
                                                                        .length,
                                                                itemBuilder:
                                                                    (context,
                                                                        listViewIndex) {
                                                                  final listViewEmpresasGheRiscosMelhoriasRow =
                                                                      listViewEmpresasGheRiscosMelhoriasRowList[
                                                                          listViewIndex];
                                                                  return Padding(
                                                                    padding: EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            0.0,
                                                                            4.0),
                                                                    child: Row(
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .max,
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment
                                                                              .center,
                                                                      children: [
                                                                        InkWell(
                                                                          splashColor:
                                                                              Colors.transparent,
                                                                          focusColor:
                                                                              Colors.transparent,
                                                                          hoverColor:
                                                                              Colors.transparent,
                                                                          highlightColor:
                                                                              Colors.transparent,
                                                                          onTap:
                                                                              () async {
                                                                            var confirmDialogResponse = await showDialog<bool>(
                                                                                  context: context,
                                                                                  builder: (alertDialogContext) {
                                                                                    return WebViewAware(
                                                                                      child: AlertDialog(
                                                                                        title: Text('Deseja remover o item abaixo ?'),
                                                                                        content: Text(valueOrDefault<String>(
                                                                                          todasMelhoriasAmbientesMelhoriasRowList.where((e) => e.id == listViewEmpresasGheRiscosMelhoriasRow.melhoriaId).toList().firstOrNull?.nome,
                                                                                          'S/A',
                                                                                        )),
                                                                                        actions: [
                                                                                          TextButton(
                                                                                            onPressed: () => Navigator.pop(alertDialogContext, false),
                                                                                            child: Text('Não'),
                                                                                          ),
                                                                                          TextButton(
                                                                                            onPressed: () => Navigator.pop(alertDialogContext, true),
                                                                                            child: Text('Remover'),
                                                                                          ),
                                                                                        ],
                                                                                      ),
                                                                                    );
                                                                                  },
                                                                                ) ??
                                                                                false;
                                                                            if (confirmDialogResponse) {
                                                                              _model.onRefreshPainelMelhorias = false;
                                                                              safeSetState(() {});
                                                                              await EmpresasGheRiscosMelhoriasTable().delete(
                                                                                matchingRows: (rows) => rows.eqOrNull(
                                                                                  'id',
                                                                                  listViewEmpresasGheRiscosMelhoriasRow.id,
                                                                                ),
                                                                              );
                                                                              _model.removerMelhoriasRefresh = InstantTimer.periodic(
                                                                                duration: Duration(milliseconds: 1000),
                                                                                callback: (timer) async {
                                                                                  await Future.delayed(
                                                                                    Duration(
                                                                                      milliseconds: 1000,
                                                                                    ),
                                                                                  );
                                                                                  _model.onRefreshPainelMelhorias = true;
                                                                                  safeSetState(() {});
                                                                                  _model.removerMelhoriasRefresh?.cancel();
                                                                                },
                                                                                startImmediately: true,
                                                                              );
                                                                            }
                                                                          },
                                                                          child:
                                                                              Icon(
                                                                            Icons.delete_outline,
                                                                            color:
                                                                                Color(0x95889D9D),
                                                                            size:
                                                                                24.0,
                                                                          ),
                                                                        ),
                                                                        Expanded(
                                                                          child:
                                                                              Text(
                                                                            valueOrDefault<String>(
                                                                              todasMelhoriasAmbientesMelhoriasRowList.where((e) => e.id == listViewEmpresasGheRiscosMelhoriasRow.melhoriaId).toList().firstOrNull?.nome,
                                                                              'S/A',
                                                                            ),
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.manrope(
                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  fontSize: 14.0,
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                        ),
                                                                        Container(
                                                                          child:
                                                                              DropDownMelhoriaWidget(
                                                                            key:
                                                                                Key('Keym7a_${listViewIndex}_of_${listViewEmpresasGheRiscosMelhoriasRowList.length}'),
                                                                            onSelect:
                                                                                (valor) async {},
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  );
                                                                },
                                                              );
                                                            },
                                                          ),
                                                        ),
                                                    ],
                                                  ),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
