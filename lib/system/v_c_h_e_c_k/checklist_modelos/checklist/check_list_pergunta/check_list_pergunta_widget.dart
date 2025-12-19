import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/system/v_c_h_e_c_k/checklist_modelos/pergunta/pergunta_widget.dart';
import '/system/v_c_h_e_c_k/empty/empty/empty_widget.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'check_list_pergunta_model.dart';
export 'check_list_pergunta_model.dart';

class CheckListPerguntaWidget extends StatefulWidget {
  const CheckListPerguntaWidget({
    super.key,
    required this.checkList,
    String? modo,
    this.onUpdate,
    required this.onRefresh,
    this.onScrollEnd,
  }) : this.modo = modo ?? 'aplicar';

  final CheckListModelStruct? checkList;
  final String modo;
  final Future Function(CheckListModelStruct updated)? onUpdate;
  final Future Function()? onRefresh;
  final Future Function()? onScrollEnd;

  @override
  State<CheckListPerguntaWidget> createState() =>
      _CheckListPerguntaWidgetState();
}

class _CheckListPerguntaWidgetState extends State<CheckListPerguntaWidget> {
  late CheckListPerguntaModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CheckListPerguntaModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      if (widget.checkList != null) {
        _model.checkListLocalPergunta = widget.checkList;
        safeSetState(() {});
      } else {
        await showDialog(
          context: context,
          builder: (alertDialogContext) {
            return WebViewAware(
              child: AlertDialog(
                title: Text('checkkListe vazio'),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(alertDialogContext),
                    child: Text('Ok'),
                  ),
                ],
              ),
            );
          },
        );
      }

      _model.onTerminate = true;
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
    return Visibility(
      visible: _model.onTerminate,
      child: Container(
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
          borderRadius: BorderRadius.circular(0.0),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Expanded(
              child: SingleChildScrollView(
                primary: false,
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 8.0, 8.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          if (widget.modo == 'editar')
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  16.0, 0.0, 0.0, 0.0),
                              child: FlutterFlowIconButton(
                                borderColor: Colors.transparent,
                                borderRadius: 8.0,
                                buttonSize: 40.0,
                                fillColor: FlutterFlowTheme.of(context).primary,
                                icon: Icon(
                                  Icons.add,
                                  color: FlutterFlowTheme.of(context).info,
                                  size: 24.0,
                                ),
                                onPressed: () async {
                                  _model.updateCheckListLocalPerguntaStruct(
                                    (e) => e
                                      ..updatePerguntas(
                                        (e) => e.add(PerguntaModelStruct(
                                          id: _model.checkListLocalPergunta
                                              ?.perguntas.length,
                                          texto: '',
                                        )),
                                      ),
                                  );
                                  safeSetState(() {});
                                  await widget.onUpdate?.call(
                                    _model.checkListLocalPergunta!,
                                  );
                                  await widget.onScrollEnd?.call();
                                },
                              ),
                            ),
                          if (false)
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  8.0, 0.0, 0.0, 0.0),
                              child: FlutterFlowIconButton(
                                borderColor: Colors.transparent,
                                borderRadius: 8.0,
                                buttonSize: 40.0,
                                fillColor:
                                    FlutterFlowTheme.of(context).tertiary,
                                icon: Icon(
                                  Icons.check_outlined,
                                  color: FlutterFlowTheme.of(context).info,
                                  size: 24.0,
                                ),
                                onPressed: () async {
                                  await widget.onUpdate?.call(
                                    _model.checkListLocalPergunta!,
                                  );
                                  Navigator.pop(context);
                                },
                              ),
                            ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            valueOrDefault<String>(
                              _model.checkListLocalPergunta?.nome,
                              'S/N',
                            ),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.manrope(
                                    fontWeight: FontWeight.bold,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  fontSize: 18.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.bold,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                          ),
                        ],
                      ),
                    ),
                    Divider(
                      thickness: 2.0,
                      color: FlutterFlowTheme.of(context).alternate,
                    ),
                    Builder(
                      builder: (context) {
                        final pergunta = _model
                                .checkListLocalPergunta?.perguntas
                                .toList() ??
                            [];
                        if (pergunta.isEmpty) {
                          return Center(
                            child: Container(
                              width: double.infinity,
                              height: 700.0,
                              child: EmptyWidget(
                                icon: Icon(
                                  Icons.question_answer_sharp,
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryText,
                                  size: 160.0,
                                ),
                                texto: 'Nenhuma pergunta!',
                              ),
                            ),
                          );
                        }

                        return ListView.builder(
                          padding: EdgeInsets.zero,
                          primary: false,
                          shrinkWrap: true,
                          scrollDirection: Axis.vertical,
                          itemCount: pergunta.length,
                          itemBuilder: (context, perguntaIndex) {
                            final perguntaItem = pergunta[perguntaIndex];
                            return PerguntaWidget(
                              key: Key(
                                  'Key670_${perguntaIndex}_of_${pergunta.length}'),
                              pergunta: perguntaItem,
                              modo: widget.modo,
                              index: perguntaIndex,
                              lastIndex: _model.checkListLocalPergunta!
                                      .perguntas.length -
                                  1,
                              onUpdate: (updated) async {
                                _model.updateCheckListLocalPerguntaStruct(
                                  (e) => e
                                    ..updatePerguntas(
                                      (e) => e[perguntaIndex] = updated,
                                    ),
                                );
                                safeSetState(() {});
                                await widget.onUpdate?.call(
                                  _model.checkListLocalPergunta!,
                                );
                              },
                              onOrder: (moverPara) async {
                                if (moverPara == 'UP') {
                                  _model.updateCheckListLocalPerguntaStruct(
                                    (e) => e
                                      ..updatePerguntas(
                                        (e) => e.insert(
                                            functions.incDec(perguntaIndex, -1),
                                            perguntaItem),
                                      ),
                                  );
                                  safeSetState(() {});
                                  _model.updateCheckListLocalPerguntaStruct(
                                    (e) => e
                                      ..updatePerguntas(
                                        (e) => e.removeAt(perguntaIndex + 1),
                                      ),
                                  );
                                  safeSetState(() {});
                                } else {
                                  _model.updateCheckListLocalPerguntaStruct(
                                    (e) => e
                                      ..updatePerguntas(
                                        (e) => e.insert(
                                            functions.incDec(perguntaIndex, 2),
                                            perguntaItem),
                                      ),
                                  );
                                  safeSetState(() {});
                                  _model.updateCheckListLocalPerguntaStruct(
                                    (e) => e
                                      ..updatePerguntas(
                                        (e) => e.removeAt(perguntaIndex),
                                      ),
                                  );
                                  safeSetState(() {});
                                }

                                await widget.onUpdate?.call(
                                  _model.checkListLocalPergunta!,
                                );
                                await widget.onRefresh?.call();
                              },
                              onDelete: (deleted, indexDeleted) async {
                                _model.updateCheckListLocalPerguntaStruct(
                                  (e) => e
                                    ..updatePerguntas(
                                      (e) => e.removeAt(indexDeleted),
                                    ),
                                );
                                safeSetState(() {});
                                await widget.onUpdate?.call(
                                  _model.checkListLocalPergunta!,
                                );
                              },
                            );
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
