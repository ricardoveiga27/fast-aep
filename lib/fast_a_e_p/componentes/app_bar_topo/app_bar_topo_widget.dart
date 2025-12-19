import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:styled_divider/styled_divider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_bar_topo_model.dart';
export 'app_bar_topo_model.dart';

class AppBarTopoWidget extends StatefulWidget {
  const AppBarTopoWidget({
    super.key,
    required this.docEmpresa,
    this.docAEP,
    this.docGHE,
    String? labelRight,
    this.colorBackground,
  }) : this.labelRight = labelRight ?? ' ';

  final EmpresasRow? docEmpresa;
  final EmpresasAepRow? docAEP;
  final EmpresasGheRow? docGHE;
  final String labelRight;
  final Color? colorBackground;

  @override
  State<AppBarTopoWidget> createState() => _AppBarTopoWidgetState();
}

class _AppBarTopoWidgetState extends State<AppBarTopoWidget> {
  late AppBarTopoModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AppBarTopoModel());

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
        color: widget.colorBackground != null
            ? widget.colorBackground
            : Color(0x00000000),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          StyledDivider(
            height: 4.0,
            thickness: 1.0,
            color: Color(0x71E0E3E7),
            lineStyle: DividerLineStyle.dashed,
          ),
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                if (widget.docEmpresa?.urlLogo != null &&
                    widget.docEmpresa?.urlLogo != '')
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10.0),
                    child: Image.network(
                      getCORSProxyUrl(
                        valueOrDefault<String>(
                          widget.docEmpresa?.urlLogo,
                          'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/v-check-ixjhje/assets/8v5qnm1bx4i8/nulo(32).png',
                        ),
                      ),
                      width: 40.0,
                      height: 40.0,
                      fit: BoxFit.cover,
                    ),
                  ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 0.0, 0.0),
                  child: Text(
                    valueOrDefault<String>(
                      widget.docEmpresa?.razaoSocial,
                      'S/N',
                    ),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.manrope(
                            fontWeight: FontWeight.bold,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                          fontSize: 18.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.bold,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                  ),
                ),
              ],
            ),
          ),
          if (widget.docAEP != null)
            StyledDivider(
              height: 4.0,
              thickness: 1.0,
              color: Color(0x71E0E3E7),
              lineStyle: DividerLineStyle.dashed,
            ),
          if (widget.docAEP != null)
            Padding(
              padding: EdgeInsets.all(8.0),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Text(
                    valueOrDefault<String>(
                      widget.docAEP?.titulo,
                      'S/N',
                    ),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.manrope(
                            fontWeight: FontWeight.bold,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.bold,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                  ),
                ],
              ),
            ),
          if (widget.docGHE != null)
            StyledDivider(
              height: 4.0,
              thickness: 1.0,
              color: Color(0x75E0E3E7),
              lineStyle: DividerLineStyle.dashed,
            ),
          if (widget.docGHE != null)
            Padding(
              padding: EdgeInsets.all(8.0),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 16.0, 0.0),
                      child: Text(
                        valueOrDefault<String>(
                          widget.docGHE?.nome,
                          'S/N',
                        ),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.manrope(
                                fontWeight: FontWeight.bold,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                              color: FlutterFlowTheme.of(context)
                                  .secondaryBackground,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.bold,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                      ),
                    ),
                  ),
                  Text(
                    widget.labelRight,
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.manrope(
                            fontWeight: FontWeight.bold,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.bold,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
