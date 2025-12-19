import '/auth/firebase_auth/auth_util.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/system/v_c_h_e_c_k/empty/empty/empty_widget.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'templates_list_page_model.dart';
export 'templates_list_page_model.dart';

/// Resenha: Tela de Gerenciamento de Templates de Relatórios
/// Criar uma tela de aplicativo para gerenciar templates de relatórios no
/// FlutterFlow, utilizando dados das tabelas ambientes_templates e
/// ambientes_templates_blocos do Supabase.
///
/// Essa tela deve permitir ao usuário visualizar, criar, editar e excluir
/// templates, organizados por escopo: privado (do próprio usuário) e global
/// (compartilhado com todos).
///
/// 🎯 Objetivo da Tela
/// Permitir que o usuário:
///
/// Veja seus próprios templates (escopo privado).
///
/// Veja templates públicos (escopo global).
///
/// Crie, edite e organize templates de relatório e seus blocos (conteúdo HTML
/// estruturado).
///
/// Gerencie a ordem, o nome e o tipo de cada bloco.
///
/// 🧩 Funcionalidades
/// Dois filtros principais no topo: “Meus Templates” (privados) e “Templates
/// Globais”.
///
/// Lista com cards exibindo:
///
/// Nome do template
///
/// Descrição
///
/// Data de criação
///
/// Botão flutuante para criar novo template.
///
/// Ao selecionar um template, abrir uma nova tela com os blocos vinculados.
///
/// Mostrar blocos ordenados pelo campo ordem.
///
/// Exibir: nome, tipo (tipo_container), conteúdo HTML.
///
/// Permitir adicionar, editar e excluir blocos.
///
/// Permitir bloquear blocos (campo bloqueado).
///
/// Validação de escopo:
///
/// Templates privados: só podem ser visualizados e editados por quem os criou
/// (criado_por = user.uid).
///
/// Templates globais: visíveis por todos, mas editáveis somente por
/// administradores (lógica futura).
class TemplatesListPageWidget extends StatefulWidget {
  const TemplatesListPageWidget({super.key});

  static String routeName = 'TemplatesListPage';
  static String routePath = '/templatesListPage';

  @override
  State<TemplatesListPageWidget> createState() =>
      _TemplatesListPageWidgetState();
}

class _TemplatesListPageWidgetState extends State<TemplatesListPageWidget> {
  late TemplatesListPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TemplatesListPageModel());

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
        title: 'TemplatesListPage',
        color: FlutterFlowTheme.of(context).primary.withAlpha(0XFF),
        child: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            floatingActionButton: FloatingActionButton.extended(
              onPressed: () async {
                context.pushNamed(TemplateFormPageWidget.routeName);
              },
              backgroundColor: FlutterFlowTheme.of(context).secondary,
              icon: Icon(
                Icons.add,
              ),
              elevation: 3.0,
              label: Text(
                'Novo Template',
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      font: GoogleFonts.manrope(
                        fontWeight: FontWeight.w600,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                      color: Colors.white,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.w600,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
              ),
            ),
            appBar: AppBar(
              backgroundColor: FlutterFlowTheme.of(context).primary,
              automaticallyImplyLeading: false,
              leading: FlutterFlowIconButton(
                borderColor: Colors.transparent,
                borderRadius: 30.0,
                borderWidth: 1.0,
                buttonSize: 60.0,
                icon: Icon(
                  Icons.arrow_back_rounded,
                  color: Colors.white,
                  size: 30.0,
                ),
                onPressed: () async {
                  context.pop();
                },
              ),
              title: Text(
                'Gerenciador de Templates',
                style: FlutterFlowTheme.of(context).headlineMedium.override(
                      font: GoogleFonts.outfit(
                        fontWeight: FlutterFlowTheme.of(context)
                            .headlineMedium
                            .fontWeight,
                        fontStyle: FlutterFlowTheme.of(context)
                            .headlineMedium
                            .fontStyle,
                      ),
                      color: Colors.white,
                      fontSize: 22.0,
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
              elevation: 2.0,
            ),
            body: SafeArea(
              top: true,
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  if (false)
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                          borderRadius: BorderRadius.circular(0.0),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(12.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Container(
                                width: 160.0,
                                height: 40.0,
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(context).primary,
                                  boxShadow: [
                                    BoxShadow(
                                      blurRadius: 4.0,
                                      color: Color(0x1A000000),
                                      offset: Offset(
                                        0.0,
                                        2.0,
                                      ),
                                    )
                                  ],
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                child: Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: Padding(
                                    padding: EdgeInsets.all(8.0),
                                    child: Text(
                                      'Meus Templates',
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.manrope(
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            color: Colors.white,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                ),
                              ),
                              Container(
                                width: 160.0,
                                height: 40.0,
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                  borderRadius: BorderRadius.circular(8.0),
                                  border: Border.all(
                                    color: FlutterFlowTheme.of(context).primary,
                                    width: 1.0,
                                  ),
                                ),
                                child: Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: Padding(
                                    padding: EdgeInsets.all(8.0),
                                    child: Text(
                                      'Templates Globais',
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.manrope(
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .primary,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                ),
                              ),
                            ].divide(SizedBox(width: 12.0)),
                          ),
                        ),
                      ),
                    ),
                  Expanded(
                    child: AuthUserStreamWidget(
                      builder: (context) =>
                          FutureBuilder<List<AmbientesTemplatesRow>>(
                        future: AmbientesTemplatesTable().queryRows(
                          queryFn: (q) => q
                              .or("ambiente_id.eq.${valueOrDefault(currentUserDocument?.ambienteId, '')}, escopo.eq.\"global\"")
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
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    FlutterFlowTheme.of(context).primary,
                                  ),
                                ),
                              ),
                            );
                          }
                          List<AmbientesTemplatesRow>
                              listViewAmbientesTemplatesRowList =
                              snapshot.data!;

                          if (listViewAmbientesTemplatesRowList.isEmpty) {
                            return Container(
                              width: double.infinity,
                              height: double.infinity,
                              child: EmptyWidget(
                                horizontal: false,
                                fontColor:
                                    FlutterFlowTheme.of(context).secondaryText,
                                fontSize: 30,
                                icon: Icon(
                                  Icons.layers,
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryText,
                                  size: 150.0,
                                ),
                                texto:
                                    'Adicione um template para gerar relatorios',
                              ),
                            );
                          }

                          return ListView.separated(
                            padding: EdgeInsets.fromLTRB(
                              0,
                              16.0,
                              0,
                              16.0,
                            ),
                            shrinkWrap: true,
                            scrollDirection: Axis.vertical,
                            itemCount: listViewAmbientesTemplatesRowList.length,
                            separatorBuilder: (_, __) => SizedBox(height: 12.0),
                            itemBuilder: (context, listViewIndex) {
                              final listViewAmbientesTemplatesRow =
                                  listViewAmbientesTemplatesRowList[
                                      listViewIndex];
                              return Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    16.0, 0.0, 16.0, 16.0),
                                child: Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    boxShadow: [
                                      BoxShadow(
                                        blurRadius: 4.0,
                                        color: Color(0x1A000000),
                                        offset: Offset(
                                          0.0,
                                          2.0,
                                        ),
                                      )
                                    ],
                                    borderRadius: BorderRadius.circular(8.0),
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
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              listViewAmbientesTemplatesRow
                                                  .nome,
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
                                          ],
                                        ),
                                        Text(
                                          valueOrDefault<String>(
                                            listViewAmbientesTemplatesRow
                                                .descricao,
                                            '---',
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodySmall
                                              .override(
                                                font: GoogleFonts.manrope(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodySmall
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodySmall
                                                          .fontStyle,
                                                ),
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontStyle,
                                              ),
                                        ),
                                        Divider(
                                          height: 16.0,
                                          thickness: 1.0,
                                          color: FlutterFlowTheme.of(context)
                                              .alternate,
                                        ),
                                        Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Icon(
                                                  Icons.calendar_today,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondaryText,
                                                  size: 16.0,
                                                ),
                                                Text(
                                                  'Criado em: ${dateTimeFormat("d/M/y", listViewAmbientesTemplatesRow.criadoEm)}',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .labelSmall
                                                      .override(
                                                        font:
                                                            GoogleFonts.manrope(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelSmall
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelSmall
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .secondaryText,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelSmall
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelSmall
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ].divide(SizedBox(width: 8.0)),
                                            ),
                                            FutureBuilder<
                                                List<
                                                    AmbientesTemplatesBlocosRow>>(
                                              future:
                                                  AmbientesTemplatesBlocosTable()
                                                      .queryRows(
                                                queryFn: (q) => q.eqOrNull(
                                                  'template_id',
                                                  listViewAmbientesTemplatesRow
                                                      .id,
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
                                                List<AmbientesTemplatesBlocosRow>
                                                    containerAmbientesTemplatesBlocosRowList =
                                                    snapshot.data!;

                                                return InkWell(
                                                  splashColor:
                                                      Colors.transparent,
                                                  focusColor:
                                                      Colors.transparent,
                                                  hoverColor:
                                                      Colors.transparent,
                                                  highlightColor:
                                                      Colors.transparent,
                                                  onTap: () async {
                                                    context.pushNamed(
                                                      TemplateBlocosListPageWidget
                                                          .routeName,
                                                      queryParameters: {
                                                        'docTemplate':
                                                            serializeParam(
                                                          listViewAmbientesTemplatesRow,
                                                          ParamType.SupabaseRow,
                                                        ),
                                                      }.withoutNulls,
                                                    );
                                                  },
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12.0),
                                                      border: Border.all(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .alternate,
                                                      ),
                                                    ),
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsets.all(8.0),
                                                      child: Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Icon(
                                                            Icons.folder,
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .secondaryText,
                                                            size: 16.0,
                                                          ),
                                                          Text(
                                                            '${valueOrDefault<String>(
                                                              containerAmbientesTemplatesBlocosRowList
                                                                  .length
                                                                  .toString(),
                                                              '0',
                                                            )} bloco(s)',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .labelSmall
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .manrope(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryText,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                        ].divide(SizedBox(
                                                            width: 8.0)),
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              },
                                            ),
                                          ],
                                        ),
                                        if (listViewAmbientesTemplatesRow
                                                .padrao ??
                                            true)
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Icon(
                                                    Icons.check_box_sharp,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .success,
                                                    size: 16.0,
                                                  ),
                                                  Text(
                                                    'Padrão selecioando',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .labelSmall
                                                        .override(
                                                          font: GoogleFonts
                                                              .manrope(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelSmall
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelSmall
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .success,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelSmall
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelSmall
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                ].divide(SizedBox(width: 8.0)),
                                              ),
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  if (((listViewAmbientesTemplatesRow.escopo ==
                                                              'privado') &&
                                                          (currentUserDocument
                                                                  ?.papel ==
                                                              TipoUsuario
                                                                  .administrador)) ||
                                                      ((listViewAmbientesTemplatesRow
                                                                  .escopo ==
                                                              'global') &&
                                                          (currentUserDocument
                                                                  ?.papel ==
                                                              TipoUsuario
                                                                  .administrador) &&
                                                          (currentUserEmail ==
                                                              'admin@admin.com')))
                                                    Row(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      children: [
                                                        FlutterFlowIconButton(
                                                          borderRadius: 18.0,
                                                          buttonSize: 36.0,
                                                          fillColor:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .primary,
                                                          icon: Icon(
                                                            Icons.edit,
                                                            color: Colors.white,
                                                            size: 18.0,
                                                          ),
                                                          onPressed: () async {
                                                            context.pushNamed(
                                                              TemplateFormPageWidget
                                                                  .routeName,
                                                              queryParameters: {
                                                                'docTemplate':
                                                                    serializeParam(
                                                                  listViewAmbientesTemplatesRow,
                                                                  ParamType
                                                                      .SupabaseRow,
                                                                ),
                                                              }.withoutNulls,
                                                            );
                                                          },
                                                        ),
                                                        if ((listViewAmbientesTemplatesRow
                                                                    .escopo ==
                                                                'privado') &&
                                                            (currentUserDocument
                                                                    ?.papel ==
                                                                TipoUsuario
                                                                    .administrador))
                                                          FlutterFlowIconButton(
                                                            borderRadius: 18.0,
                                                            buttonSize: 36.0,
                                                            fillColor:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .error,
                                                            icon: Icon(
                                                              Icons.delete,
                                                              color:
                                                                  Colors.white,
                                                              size: 18.0,
                                                            ),
                                                            onPressed:
                                                                () async {
                                                              var confirmDialogResponse =
                                                                  await showDialog<
                                                                          bool>(
                                                                        context:
                                                                            context,
                                                                        builder:
                                                                            (alertDialogContext) {
                                                                          return WebViewAware(
                                                                            child:
                                                                                AlertDialog(
                                                                              title: Text('Deseja remover este template ?'),
                                                                              content: Text(listViewAmbientesTemplatesRow.nome),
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
                                                                await AmbientesTemplatesTable()
                                                                    .delete(
                                                                  matchingRows:
                                                                      (rows) =>
                                                                          rows.eqOrNull(
                                                                    'id',
                                                                    listViewAmbientesTemplatesRow
                                                                        .id,
                                                                  ),
                                                                );
                                                                if (Navigator.of(
                                                                        context)
                                                                    .canPop()) {
                                                                  context.pop();
                                                                }
                                                                context.pushNamed(
                                                                    TemplatesListPageWidget
                                                                        .routeName);
                                                              }
                                                            },
                                                          ),
                                                      ].divide(
                                                          SizedBox(width: 8.0)),
                                                    ),
                                                  if (listViewAmbientesTemplatesRow
                                                          .escopo ==
                                                      'global')
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  8.0,
                                                                  0.0,
                                                                  0.0,
                                                                  0.0),
                                                      child: FFButtonWidget(
                                                        onPressed: () async {
                                                          _model.docsBlocosDoTemplate =
                                                              await AmbientesTemplatesBlocosTable()
                                                                  .queryRows(
                                                            queryFn: (q) =>
                                                                q.eqOrNull(
                                                              'template_id',
                                                              listViewAmbientesTemplatesRow
                                                                  .id,
                                                            ),
                                                          );
                                                          _model.docTemplateNovoCriado =
                                                              await AmbientesTemplatesTable()
                                                                  .insert({
                                                            'ambiente_id':
                                                                valueOrDefault(
                                                                    currentUserDocument
                                                                        ?.ambienteId,
                                                                    ''),
                                                            'nome':
                                                                listViewAmbientesTemplatesRow
                                                                    .nome,
                                                            'descricao':
                                                                listViewAmbientesTemplatesRow
                                                                    .descricao,
                                                            'criado_em':
                                                                supaSerialize<
                                                                        DateTime>(
                                                                    getCurrentTimestamp),
                                                            'criado_por':
                                                                valueOrDefault(
                                                                    currentUserDocument
                                                                        ?.usuarioId,
                                                                    ''),
                                                            'escopo': 'privado',
                                                            'atualizado_por':
                                                                valueOrDefault(
                                                                    currentUserDocument
                                                                        ?.usuarioId,
                                                                    ''),
                                                            'atualizado_em':
                                                                supaSerialize<
                                                                        DateTime>(
                                                                    getCurrentTimestamp),
                                                            'padrao': false,
                                                            'capa_titulo':
                                                                '${listViewAmbientesTemplatesRow.nome} (duplicado)',
                                                            'capa_imagem':
                                                                listViewAmbientesTemplatesRow
                                                                    .capaImagem,
                                                            'cabecalho':
                                                                listViewAmbientesTemplatesRow
                                                                    .cabecalho,
                                                            'rodape':
                                                                listViewAmbientesTemplatesRow
                                                                    .rodape,
                                                            'exibir_data':
                                                                listViewAmbientesTemplatesRow
                                                                    .exibirData,
                                                            'exibir_numero_pagina':
                                                                listViewAmbientesTemplatesRow
                                                                    .exibirNumeroPagina,
                                                            'exibir_assinatura':
                                                                listViewAmbientesTemplatesRow
                                                                    .exibirAssinatura,
                                                          });
                                                          while (_model.index <
                                                              _model
                                                                  .docsBlocosDoTemplate!
                                                                  .length) {
                                                            safeSetState(() {});
                                                            await AmbientesTemplatesBlocosTable()
                                                                .insert({
                                                              'template_id': _model
                                                                  .docTemplateNovoCriado
                                                                  ?.id,
                                                              'tipo_container': _model
                                                                  .docsBlocosDoTemplate
                                                                  ?.elementAtOrNull(
                                                                      _model
                                                                          .index)
                                                                  ?.tipoContainer,
                                                              'conteudo_html': _model
                                                                  .docsBlocosDoTemplate
                                                                  ?.elementAtOrNull(
                                                                      _model
                                                                          .index)
                                                                  ?.conteudoHtml,
                                                              'ordem': _model
                                                                  .docsBlocosDoTemplate
                                                                  ?.elementAtOrNull(
                                                                      _model
                                                                          .index)
                                                                  ?.ordem,
                                                              'criado_em':
                                                                  supaSerialize<
                                                                          DateTime>(
                                                                      getCurrentTimestamp),
                                                              'bloqueado': _model
                                                                  .docsBlocosDoTemplate
                                                                  ?.elementAtOrNull(
                                                                      _model
                                                                          .index)
                                                                  ?.bloqueado,
                                                              'nome': _model
                                                                  .docsBlocosDoTemplate
                                                                  ?.elementAtOrNull(
                                                                      _model
                                                                          .index)
                                                                  ?.nome,
                                                              'ambiente_id':
                                                                  valueOrDefault(
                                                                      currentUserDocument
                                                                          ?.ambienteId,
                                                                      ''),
                                                              'escopo':
                                                                  'privado',
                                                              'criado_por':
                                                                  valueOrDefault(
                                                                      currentUserDocument
                                                                          ?.usuarioId,
                                                                      ''),
                                                              'atualizado_por':
                                                                  currentUserReference
                                                                      ?.id,
                                                              'atualizado_em':
                                                                  supaSerialize<
                                                                          DateTime>(
                                                                      getCurrentTimestamp),
                                                              'titulo': _model
                                                                  .docsBlocosDoTemplate
                                                                  ?.elementAtOrNull(
                                                                      _model
                                                                          .index)
                                                                  ?.titulo,
                                                              'imagem1': _model
                                                                  .docsBlocosDoTemplate
                                                                  ?.elementAtOrNull(
                                                                      _model
                                                                          .index)
                                                                  ?.imagem1,
                                                              'imagem2': _model
                                                                  .docsBlocosDoTemplate
                                                                  ?.elementAtOrNull(
                                                                      _model
                                                                          .index)
                                                                  ?.imagem2,
                                                              'imagem3': _model
                                                                  .docsBlocosDoTemplate
                                                                  ?.elementAtOrNull(
                                                                      _model
                                                                          .index)
                                                                  ?.imagem3,
                                                              'conteudo_rodape': _model
                                                                  .docsBlocosDoTemplate
                                                                  ?.elementAtOrNull(
                                                                      _model
                                                                          .index)
                                                                  ?.conteudoRodape,
                                                              'posicao_conteudo': _model
                                                                  .docsBlocosDoTemplate
                                                                  ?.elementAtOrNull(
                                                                      _model
                                                                          .index)
                                                                  ?.posicaoConteudo,
                                                            });
                                                            _model.index =
                                                                _model.index +
                                                                    1;
                                                            safeSetState(() {});
                                                          }
                                                          await showDialog(
                                                            context: context,
                                                            builder:
                                                                (alertDialogContext) {
                                                              return WebViewAware(
                                                                child:
                                                                    AlertDialog(
                                                                  title: Text(
                                                                      'Duplicado com sucesso!'),
                                                                  actions: [
                                                                    TextButton(
                                                                      onPressed:
                                                                          () =>
                                                                              Navigator.pop(alertDialogContext),
                                                                      child: Text(
                                                                          'Ok'),
                                                                    ),
                                                                  ],
                                                                ),
                                                              );
                                                            },
                                                          );

                                                          safeSetState(() {});
                                                        },
                                                        text: 'DUPLICAR',
                                                        options:
                                                            FFButtonOptions(
                                                          height: 40.0,
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      16.0,
                                                                      0.0,
                                                                      16.0,
                                                                      0.0),
                                                          iconPadding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      0.0,
                                                                      0.0,
                                                                      0.0,
                                                                      0.0),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondary,
                                                          textStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleSmall
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .manrope(
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleSmall
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleSmall
                                                                          .fontStyle,
                                                                    ),
                                                                    color: Colors
                                                                        .white,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleSmall
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleSmall
                                                                        .fontStyle,
                                                                  ),
                                                          elevation: 0.0,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                        ),
                                                      ),
                                                    ),
                                                ],
                                              ),
                                            ],
                                          ),
                                      ].divide(SizedBox(height: 8.0)),
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ));
  }
}
