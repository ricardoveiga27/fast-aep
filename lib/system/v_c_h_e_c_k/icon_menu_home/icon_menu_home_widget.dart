import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'icon_menu_home_model.dart';
export 'icon_menu_home_model.dart';

class IconMenuHomeWidget extends StatefulWidget {
  const IconMenuHomeWidget({
    super.key,
    required this.corBG,
    String? titulo,
    required this.icone,
    required this.corTexto,
  }) : this.titulo = titulo ?? '';

  final Color? corBG;
  final String titulo;
  final Widget? icone;
  final Color? corTexto;

  @override
  State<IconMenuHomeWidget> createState() => _IconMenuHomeWidgetState();
}

class _IconMenuHomeWidgetState extends State<IconMenuHomeWidget> {
  late IconMenuHomeModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => IconMenuHomeModel());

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
      width: 100.0,
      height: 100.0,
      decoration: BoxDecoration(
        color: widget.corBG,
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          widget.icone!,
          Text(
            widget.titulo,
            textAlign: TextAlign.center,
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  font: GoogleFonts.manrope(
                    fontWeight: FontWeight.bold,
                    fontStyle:
                        FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  ),
                  color: valueOrDefault<Color>(
                    widget.corTexto,
                    FlutterFlowTheme.of(context).primary,
                  ),
                  fontSize: 12.0,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.bold,
                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                ),
          ),
        ],
      ),
    );
  }
}
