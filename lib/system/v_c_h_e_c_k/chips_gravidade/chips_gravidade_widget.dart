import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'chips_gravidade_model.dart';
export 'chips_gravidade_model.dart';

class ChipsGravidadeWidget extends StatefulWidget {
  const ChipsGravidadeWidget({super.key});

  @override
  State<ChipsGravidadeWidget> createState() => _ChipsGravidadeWidgetState();
}

class _ChipsGravidadeWidgetState extends State<ChipsGravidadeWidget>
    with TickerProviderStateMixin {
  late ChipsGravidadeModel _model;

  final animationsMap = <String, AnimationInfo>{};

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ChipsGravidadeModel());

    animationsMap.addAll({
      'choiceChipsOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          VisibilityEffect(duration: 200.ms),
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 200.0.ms,
            duration: 400.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 200.0.ms,
            duration: 400.0.ms,
            begin: Offset(0.0, 110.0),
            end: Offset(0.0, 0.0),
          ),
        ],
      ),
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
    return FlutterFlowChoiceChips(
      options: [
        ChipData('BAIXA', Icons.keyboard_double_arrow_down_outlined),
        ChipData('MÉDIA', Icons.keyboard_control_sharp),
        ChipData('ALTA', Icons.keyboard_double_arrow_up_rounded)
      ],
      onChanged: (val) =>
          safeSetState(() => _model.choiceChipsValue = val?.firstOrNull),
      selectedChipStyle: ChipStyle(
        backgroundColor: FlutterFlowTheme.of(context).accent1,
        textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
              font: GoogleFonts.manrope(
                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
              ),
              color: FlutterFlowTheme.of(context).primary,
              letterSpacing: 0.0,
              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
            ),
        iconColor: FlutterFlowTheme.of(context).primary,
        iconSize: 18.0,
        labelPadding: EdgeInsetsDirectional.fromSTEB(12.0, 4.0, 12.0, 4.0),
        elevation: 0.0,
        borderColor: FlutterFlowTheme.of(context).primary,
        borderWidth: 2.0,
        borderRadius: BorderRadius.circular(12.0),
      ),
      unselectedChipStyle: ChipStyle(
        backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
        textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
              font: GoogleFonts.manrope(
                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
              ),
              color: FlutterFlowTheme.of(context).secondaryText,
              letterSpacing: 0.0,
              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
            ),
        iconColor: FlutterFlowTheme.of(context).secondaryText,
        iconSize: 18.0,
        labelPadding: EdgeInsetsDirectional.fromSTEB(12.0, 4.0, 12.0, 4.0),
        elevation: 0.0,
        borderColor: FlutterFlowTheme.of(context).alternate,
        borderWidth: 2.0,
        borderRadius: BorderRadius.circular(12.0),
      ),
      chipSpacing: 8.0,
      rowSpacing: 8.0,
      multiselect: false,
      initialized: _model.choiceChipsValue != null,
      alignment: WrapAlignment.start,
      controller: _model.choiceChipsValueController ??=
          FormFieldController<List<String>>(
        ['BAIXA'],
      ),
      wrapped: false,
    ).animateOnPageLoad(animationsMap['choiceChipsOnPageLoadAnimation']!);
  }
}
