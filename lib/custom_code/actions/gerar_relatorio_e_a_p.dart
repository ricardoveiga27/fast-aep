// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'index.dart'; // Imports other custom actions

import 'index.dart'; // Imports other custom actions

import 'index.dart'; // Imports other custom actions

import 'index.dart'; // Imports other custom actions

import 'index.dart'; // Imports other custom actions

import 'index.dart'; // Imports other custom actions

import '../../backend/schema/index.dart';
import 'index.dart'; // Imports other custom actions

import 'index.dart'; // Imports other custom actions

import 'index.dart'; // Imports other custom actions

import 'package:printing/printing.dart';

import 'index.dart'; // Imports other custom actions

import 'dart:typed_data';
import 'package:pdf/widgets.dart' as pw;
import 'package:pdf/pdf.dart';
import 'package:intl/intl.dart';
import 'package:flutter/services.dart' show Color, rootBundle;

import 'dart:typed_data';
import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class IconePdfHelper {
  static final Map<String, pw.Font> _fontCache = {};

  /// Inicia e carrega a fonte customizada para ícones no PDF
  /// Exemplo de uso:
  /// await IconePdfHelper.iniciarIcones('Icomoon', 'assets/fonts/icomoon.ttf');
  static Future<void> iniciarIcones(String fontFamily, String fontPath) async {
    if (_fontCache.containsKey(fontFamily)) return;

    final fontData = await rootBundle.load(fontPath);
    final font = pw.Font.ttf(fontData);
    _fontCache[fontFamily] = font;
  }

  /// Retorna o widget do ícone renderizado a partir da string serializada
  /// Exemplo de uso:
  /// IconePdfHelper.getIconWidget(serializedIconData: '59648,Icomoon,true');
  ///
  /// Essa função é síncrona e usa cache (sem await).
  static pw.Widget getIconWidget({
    required String serializedIconData,
    double size = 24,
    PdfColor color = PdfColors.black,
  }) {
    final parts = serializedIconData.split(',');
    if (parts.length < 3) {
      return pw.Text(
        '�',
        style: pw.TextStyle(
          fontSize: size,
          color: PdfColors.red,
          fontFallback:
              _fontCache.values.toList(), // evita crash por falta de fonte
        ),
      );
    }

    final int codePoint = int.tryParse(parts[0]) ?? 0;
    final String fontFamily = parts[1];

    final pw.Font? font = _fontCache[fontFamily];
    if (font == null) {
      return pw.Text(
        '⚠️',
        style: pw.TextStyle(
          fontSize: size,
          color: PdfColors.red,
          fontFallback: _fontCache.values.toList(),
        ),
      );
    }

    final iconChar = String.fromCharCode(codePoint);

    return pw.Text(
      iconChar,
      style: pw.TextStyle(
        font: font,
        fontSize: size,
        color: color,
        fontFallback:
            _fontCache.values.toList(), // fallback seguro para renderização
      ),
    );
  }
}

String sanitizeText(String? input) {
  if (input == null || input.isEmpty) return '';
  String output = input;

  // Converte quebras de linha para \n
  output = output.replaceAll('\r\n', '\n').replaceAll('\r', '\n');

  // Substitui caracteres especiais por suas versões ASCII
  final Map<String, String> replacements = {
    // Aspas
    '\u2018': "'", // LEFT SINGLE QUOTATION MARK
    '\u2019': "'", // RIGHT SINGLE QUOTATION MARK
    '\u201C': '"', // LEFT DOUBLE QUOTATION MARK
    '\u201D': '"', // RIGHT DOUBLE QUOTATION MARK

    // Hífens e traços
    '\u2013': '-', // EN DASH
    '\u2014': '-', // EM DASH
    '\u2015': '-', // HORIZONTAL BAR

    // Espaços
    '\u00A0': ' ', // NO-BREAK SPACE
    '\u200B': '', // ZERO WIDTH SPACE

    // Pontuação
    '\u2026': '...', // HORIZONTAL ELLIPSIS
    '\u2010': '-', // HYPHEN
    '\u2011': '-', // NON-BREAKING HYPHEN
    '\u2012': '-', // FIGURE DASH
  };

  replacements.forEach((key, value) {
    output = output.replaceAll(key, value);
  });

  // Remove caracteres de controle exceto \n
  output = output.replaceAll(RegExp(r'[\x00-\x08\x0B-\x0C\x0E-\x1F\x7F]'), '');

  return output;
}

String convertUnicodeToAnsi(String? input) {
  if (input == null || input.isEmpty) return '';
  String output = input;

  // 1. Normaliza as quebras de linha: converte CR+LF (\r\n) e CR (\r) para LF (\n).
  output = output.replaceAll('\r\n', '\n').replaceAll('\r', '\n');

  // 2. Converte caracteres acentuados comuns para suas versões sem acento.
  output = output
      .replaceAll(RegExp('[áàâãäå]'), 'a')
      .replaceAll(RegExp('[ÁÀÂÃÄÅ]'), 'A')
      .replaceAll(RegExp('[éèêë]'), 'e')
      .replaceAll(RegExp('[ÉÈÊË]'), 'E')
      .replaceAll(RegExp('[íìîï]'), 'i')
      .replaceAll(RegExp('[ÍÌÎÏ]'), 'I')
      .replaceAll(RegExp('[óòôõöø]'), 'o')
      .replaceAll(RegExp('[ÓÒÔÕÖØ]'), 'O')
      .replaceAll(RegExp('[úùûü]'), 'u')
      .replaceAll(RegExp('[ÚÙÛÜ]'), 'U')
      .replaceAll('ñ', 'n')
      .replaceAll('Ñ', 'N')
      .replaceAll('ç', 'c')
      .replaceAll('Ç', 'C');

  // 3. Substitui hífens e traços:
  //    - EN DASH (U+2013) e EM DASH (U+2014) → hífen simples "-"
  output = output.replaceAll('\u2013', '-').replaceAll('\u2014', '-');

  // 4. Substitui aspas curvas (smart quotes) por aspas simples e duplas normais.
  output = output
      .replaceAll('\u2018', "'")
      .replaceAll('\u2019', "'")
      .replaceAll('\u201C', '"')
      .replaceAll('\u201D', '"');

  // 5. Substitui reticências (ellipsis U+2026) por três pontos.
  output = output.replaceAll('\u2026', '...');

  // 6. Substitui o non-breaking space (U+00A0) por espaço comum.
  output = output.replaceAll('\u00A0', ' ');

  // 7. Remove quaisquer caracteres que não estejam no intervalo ASCII visível (32 a 126) ou quebra de linha "\n".
  //    Assim, preservamos as quebras de linha, mas removemos caracteres não suportados.
  output = output.replaceAll(RegExp(r'[^\x20-\x7E\n]'), '');

  return output;
}

// -------------------------------------------------------------
// WIDGET DE DIÁLOGO DE PROGRESSO
// -------------------------------------------------------------
class _ProgressDialog extends StatelessWidget {
  const _ProgressDialog({
    required this.progress,
    required this.message,
    Key? key,
  }) : super(key: key);

  final ValueNotifier<double> progress;
  final ValueNotifier<String> message;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Gerando relatório…'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ValueListenableBuilder<String>(
            valueListenable: message,
            builder: (_, value, __) => Text(value),
          ),
          const SizedBox(height: 16),
          ValueListenableBuilder<double>(
            valueListenable: progress,
            builder: (_, value, __) =>
                LinearProgressIndicator(value: value.clamp(0.0, 1.0)),
          ),
        ],
      ),
    );
  }
}

// -------------------------------------------------------------
// FUNÇÃO PRINCIPAL COMPLETA
// -------------------------------------------------------------
Future<FFUploadedFile?> gerarRelatorioEAP(
  BuildContext context, // <-- NOVO PARÂMETRO
  EmpresasRow doEmpresa,
  EmpresasAepRow? docAEP,
  AmbientesTemplatesRow? docTemplate,
  UsuariosRow? docAvaliador,
  List<AmbientesTemplatesBlocosRow>? docsBlocos,
  List<EmpresasGheRow>? docsGHE,
  List<EmpresasGheRiscosRow>? docsRiscos,
  List<EmpresasGheRiscosMelhoriasRow>? docsMelhorias,
) async {
  // Proteção mínima
  if (docAEP == null || docTemplate == null || docsBlocos == null) return null;

  // -----------------------------------------------------------
  // CONFIGURA DIÁLOGO DE PROGRESSO
  // -----------------------------------------------------------
  final progress = ValueNotifier<double>(0.0);
  final message = ValueNotifier<String>('Iniciando…');

  showDialog(
    context: context,
    barrierDismissible: false,
    useRootNavigator: true,
    builder: (_) => _ProgressDialog(progress: progress, message: message),
  );

  void Function(String) makeStepCounter(int totalSteps) {
    var current = 0;
    return (String msg) {
      current++;
      message.value = msg;
      progress.value = current / totalSteps;
      print('[gerarRelatorioEAP] $msg  – $current/$totalSteps');
    };
  }

  final totalSteps = 5 +
      (docsBlocos?.length ?? 0) +
      (docsGHE?.length ?? 0) +
      (docsRiscos?.length ?? 0);
  final step = makeStepCounter(totalSteps == 0 ? 1 : totalSteps);

  FFUploadedFile? resultado;
  try {
    // === 1) Fonte de Ícones ==============================================
    step('Carregando fonte de ícones');
    await IconePdfHelper.iniciarIcones('Icomoon', 'assets/fonts/icomoon.ttf');

    // === 2) Carregamento de imagens ======================================
    step('Mapeando imagens');
    final Map<String, pw.ImageProvider> imagensCarregadas = {};
    final urlsImagens = <String>{
      if (doEmpresa.urlLogo?.isNotEmpty ?? false) doEmpresa.urlLogo!,
      ...docsBlocos
          .expand((b) => [b.imagem1, b.imagem2, b.imagem3])
          .where((u) => u != null && u!.isNotEmpty)
          .cast<String>(),
      ...?docsGHE?.expand((g) => g.galeriaFotos),
      ...?docsRiscos
          ?.map((r) => r.riscoImagem)
          .where((u) => u != null && u!.isNotEmpty)
          .cast<String>(),
    };

    var imgCount = 0;
    for (final url in urlsImagens) {
      try {
        final provider = await networkImage(url);
        imagensCarregadas[url] = provider;
        imgCount++;
        message.value = 'Baixando imagens… ($imgCount/${urlsImagens.length})';
        progress.value = progress.value;
      } catch (e, st) {
        print('Erro ao baixar imagem $url → $e\n$st');
      }
    }
    step('Imagens carregadas');

    // === 3) Construção do PDF ============================================
    final pdf = pw.Document();
    final dateFormat = DateFormat('dd/MM/yyyy');
    final agoraFormatada = dateFormat.format(DateTime.now());
    final font = pw.Font.helvetica();
    final fontBold = pw.Font.helveticaBold();

    final blocosInicio = docsBlocos
        .where((b) => b.posicaoConteudo == 'INICIO')
        .toList()
      ..sort((a, b) => a.ordem.compareTo(b.ordem));
    final blocosFinal = docsBlocos
        .where((b) => b.posicaoConteudo == 'FINAL')
        .toList()
      ..sort((a, b) => a.ordem.compareTo(b.ordem));

    void addPage(List<pw.Widget> content, {bool isCapa = false}) {
      pdf.addPage(
        pw.MultiPage(
          maxPages: 100,
          pageTheme: pw.PageTheme(
            pageFormat: PdfPageFormat.a4,
            margin: const pw.EdgeInsets.all(32),
          ),
          build: (_) => content,
        ),
      );
    }

    // CAPA ----------------------------------------------------------------
    if (docTemplate.capaTitulo?.isNotEmpty ?? false) {
      step('Gerando capa');
      final logoUrl = doEmpresa.urlLogo;
      final logoProvider =
          (logoUrl != null && imagensCarregadas.containsKey(logoUrl))
              ? imagensCarregadas[logoUrl]
              : null;

      addPage(
        [
          pw.SizedBox(height: 40),
          pw.Center(
            child: pw.Text(
              sanitizeText(docTemplate.capaTitulo!),
              style: pw.TextStyle(font: fontBold, fontSize: 40),
              textAlign: pw.TextAlign.center,
            ),
          ),
          pw.SizedBox(height: 30),
          pw.Center(
            child: pw.Container(
              width: 600,
              padding: const pw.EdgeInsets.all(20),
              decoration: pw.BoxDecoration(
                border: pw.Border.all(color: PdfColors.grey, width: 1),
                borderRadius: pw.BorderRadius.circular(16),
              ),
              child: pw.Column(
                mainAxisSize: pw.MainAxisSize.min,
                children: [
                  if (logoProvider != null)
                    pw.ClipRRect(
                      horizontalRadius: 12,
                      verticalRadius: 12,
                      child: pw.Image(logoProvider,
                          width: 500, height: 300, fit: pw.BoxFit.contain),
                    ),
                  if (doEmpresa.razaoSocial?.isNotEmpty ?? false)
                    pw.Padding(
                      padding: const pw.EdgeInsets.only(top: 16),
                      child: pw.Text(
                        sanitizeText(doEmpresa.razaoSocial!),
                        style: pw.TextStyle(font: font, fontSize: 14),
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
        isCapa: true,
      );
    }

    // BLOCOS DE INÍCIO ----------------------------------------------------
    step('Blocos de início');
    addPage([
      ..._buildBlocosTemplate(blocosInicio, font, fontBold, imagensCarregadas),
    ]);

    // DADOS DA EMPRESA / AVALIADOR / AEP ----------------------------------
    step('Dados da empresa');
    addPage([
      pw.SizedBox(height: 50),
      pw.Center(
        child: pw.Text(
          sanitizeText('RELATÓRIO TÉCNICO - AEP'),
          style: pw.TextStyle(font: fontBold, fontSize: 24),
        ),
      ),
      pw.SizedBox(height: 20),
      pw.Divider(thickness: 1),
      pw.Text(
        'DADOS DA EMPRESA',
        style: pw.TextStyle(font: fontBold, fontSize: 16),
      ),
      pw.SizedBox(height: 8),
      _textoIfNotEmpty('Razão Social', doEmpresa.razaoSocial, font, fontBold),
      _textoIfNotEmpty('Nome Fantasia', doEmpresa.nomeFantasia, font, fontBold),
      _textoIfNotEmpty('CNPJ', doEmpresa.cnpj, font, fontBold),
      _textoIfNotEmpty(
          'Responsável', doEmpresa.nomeResponsavel, font, fontBold),
      _textoIfNotEmpty('Telefone', doEmpresa.telefone, font, fontBold),
      _textoIfNotEmpty('E-mail', doEmpresa.email, font, fontBold),
      pw.Text(
        sanitizeText(
          'Endereço: '
          '${doEmpresa.endereco?.isNotEmpty == true ? doEmpresa.endereco : '-'}, '
          '${doEmpresa.cidade?.isNotEmpty == true ? doEmpresa.cidade : '-'} - '
          '${doEmpresa.estado?.isNotEmpty == true ? doEmpresa.estado : '-'}',
        ),
        style: pw.TextStyle(font: font, fontSize: 11),
      ),
      _textoIfNotEmpty('CEP', doEmpresa.cep, font, fontBold),
      pw.Text(
        sanitizeText('Nível de Risco: ${doEmpresa.nivelRisco}'),
        style: pw.TextStyle(font: font, fontSize: 11),
      ),
      pw.Text(
        sanitizeText('Qtd. Funcionários: ${doEmpresa.quantidadeFuncionarios}'),
        style: pw.TextStyle(font: font, fontSize: 11),
      ),
      pw.Text(
        sanitizeText(
          'CNAE: '
          '${(doEmpresa.codigoCnae?.isNotEmpty ?? false) ? doEmpresa.codigoCnae : '-'}'
          ' - '
          '${(doEmpresa.descricaoCnae?.isNotEmpty ?? false) ? doEmpresa.descricaoCnae : '-'}',
        ),
        style: pw.TextStyle(font: font, fontSize: 11),
      ),
      pw.SizedBox(height: 30),
      pw.Divider(thickness: 1),
      pw.Text(
        'DADOS DO AVALIADOR',
        style: pw.TextStyle(font: fontBold, fontSize: 16),
      ),
      pw.SizedBox(height: 8),
      _textoIfNotEmpty('Nome', docAvaliador?.nome, font, fontBold),
      _textoIfNotEmpty('E-mail', docAvaliador?.email, font, fontBold),
      _textoIfNotEmpty('Tipo', docAvaliador?.tipo, font, fontBold),
      _textoIfNotEmpty('Escopo', docAvaliador?.escopo, font, fontBold),
      pw.SizedBox(height: 30),
      pw.Divider(thickness: 1),
      pw.Text(
        'INFORMAÇÕES DA AEP',
        style: pw.TextStyle(font: fontBold, fontSize: 16),
      ),
      pw.SizedBox(height: 8),
      _textoIfNotEmpty('Título', docAEP.titulo, font, fontBold),
      _textoIfNotEmpty('Descrição', docAEP.descricao, font, fontBold),
      _textoIfNotEmpty('Conclusão', docAEP.conclusao, font, fontBold),
      _textoDataIfNotNull(
          'Data Realização', docAEP.dataRealizacao, dateFormat, font, fontBold),
      _textoDataIfNotNull(
          'Data Inspeção', docAEP.dataInspecao, dateFormat, font, fontBold),
      _textoDataIfNotNull(
          'Data Revisão', docAEP.dataRevisao, dateFormat, font, fontBold),
      _textoDataIfNotNull('Data Encerramento', docAEP.dataEncerramento,
          dateFormat, font, fontBold),
    ]);

    // GRUPOS HOMOGÊNEOS ----------------------------------------------------
    if (docsGHE != null && docsGHE.isNotEmpty) {
      for (final ghe in docsGHE) {
        step('GHE: ${ghe.nome}');
        // ===== Página principal do GHE =====
        final imageRows = <pw.Widget>[];
        if (ghe.galeriaFotos.isNotEmpty) {
          var currentRow = <pw.Widget>[];
          for (final url in ghe.galeriaFotos) {
            final provider = imagensCarregadas[url];
            currentRow.add(
              provider != null
                  ? pw.Image(provider,
                      width: 150, height: 150, fit: pw.BoxFit.scaleDown)
                  : pw.Container(
                      width: 150,
                      height: 150,
                      alignment: pw.Alignment.center,
                      child: pw.Text('Imagem não carregada'),
                    ),
            );
            if (currentRow.length == 3) {
              imageRows.add(
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                  children: currentRow,
                ),
              );
              currentRow = [];
            }
          }
          if (currentRow.isNotEmpty) {
            imageRows.add(
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                children: currentRow,
              ),
            );
          }
        }

        final riscos =
            docsRiscos?.where((r) => r.grupoHomogeneoId == ghe.id).toList() ??
                [];

        addPage([
          pw.Text(
            'GRUPO HOMOGÊNEO: ${sanitizeText(ghe.nome)}',
            style: pw.TextStyle(font: fontBold, fontSize: 16),
          ),
          pw.SizedBox(height: 8),
          _textoIfNotEmpty('Descrição', ghe.descricao, font, fontBold),
          _textoIfNotEmpty('Localização', ghe.localizacao, font, fontBold),
          _textoIfNotEmpty('Funções/Cargos', ghe.funcoesCargos, font, fontBold),
          if (ghe.numeroHomens != null || ghe.numeroMulheres != null)
            pw.Text(
              'Composição: ${ghe.numeroHomens ?? 0} homens / ${ghe.numeroMulheres ?? 0} mulheres',
              style: pw.TextStyle(font: font, fontSize: 11),
            ),
          _textoIfNotEmpty(
              'Atividades', ghe.descricaoAtividades, font, fontBold),
          _textoIfNotEmpty('Mobiliário', ghe.mobiliario, font, fontBold),
          _textoIfNotEmpty('Equipamentos', ghe.equipamentos, font, fontBold),
          _textoIfNotEmpty('Máquinas', ghe.maquinas, font, fontBold),
          _textoIfNotEmpty('Tipo de Piso', ghe.tipoPiso, font, fontBold),
          _textoIfNotEmpty(
              'Divisões/Paredes', ghe.tipoDivisoesParedes, font, fontBold),
          _textoIfNotEmpty(
              'Cobertura/Telhado', ghe.tipoCoberturaTelhado, font, fontBold),
          if (ghe.alturaPeDireito != null)
            pw.Text(
              'Altura Pé Direito: ${ghe.alturaPeDireito} m',
              style: pw.TextStyle(font: font, fontSize: 11),
            ),
          _textoIfNotEmpty(
              'Tipo de Iluminação', ghe.tipoIluminacao, font, fontBold),
          if (ghe.iluminamentoLux != null)
            pw.Text(
              'Iluminamento: ${ghe.iluminamentoLux} lux',
              style: pw.TextStyle(font: font, fontSize: 11),
            ),
          _textoIfNotEmpty('Ventilação', ghe.tipoVentilacao, font, fontBold),
          if (ghe.temperatura != null)
            pw.Text(
              'Temperatura: ${ghe.temperatura} °C',
              style: pw.TextStyle(font: font, fontSize: 11),
            ),
          if (ghe.umidadeRelativaAr != null)
            pw.Text(
              'Umidade Relativa: ${ghe.umidadeRelativaAr}%',
              style: pw.TextStyle(font: font, fontSize: 11),
            ),
          if (ghe.jornadaTrabalho != null)
            pw.Text(
              'Jornada de Trabalho: ${ghe.jornadaTrabalho}%',
              style: pw.TextStyle(font: font, fontSize: 11),
            ),
          if (ghe.obsJornadaAlmocoPausa != null)
            pw.Text(
              'Pausa da Jornada: ${ghe.obsJornadaAlmocoPausa}%',
              style: pw.TextStyle(font: font, fontSize: 11),
            ),
          _textoIfNotEmpty('Observações Gerais', ghe.obsGeral, font, fontBold),
          pw.SizedBox(height: 16),
          ...imageRows,
          pw.SizedBox(height: 16),
          pw.Divider(thickness: 1),
        ]);

        // ===== Página de Riscos / Melhorias =====
        if (riscos.isNotEmpty) {
          addPage([
            pw.Text(
              'RISCOS E MELHORIAS DO GRUPO: ${sanitizeText(ghe.nome)}',
              style: pw.TextStyle(font: fontBold, fontSize: 16),
            ),
            pw.SizedBox(height: 8),
            ...riscos.map((r) {
              step('Risco: ${r.riscoNome ?? r.id}');
              final iconeStr = r.riscoIcone ?? '59648,Icomoon,true';
              final sr = r.somaResposta ?? 0;
              final corSomaResposta = _definirCor(sr);
              final melhorias = docsMelhorias
                      ?.where((m) => m.riscoGrupoId == r.id)
                      .toList() ??
                  [];
              return pw.Container(
                margin: const pw.EdgeInsets.only(bottom: 16),
                decoration: pw.BoxDecoration(
                  border: pw.Border.all(color: PdfColors.grey, width: 1),
                  borderRadius: pw.BorderRadius.circular(4),
                ),
                padding: const pw.EdgeInsets.all(8),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    // Cabeçalho com círculo / ícone e nome do perigo --------
                    pw.Row(
                      crossAxisAlignment: pw.CrossAxisAlignment.center,
                      children: [
                        pw.Container(
                          width: 40,
                          height: 40,
                          decoration: pw.BoxDecoration(
                            color: corSomaResposta,
                            shape: pw.BoxShape.circle,
                          ),
                          child: pw.Center(
                            child: () {
                              final imgUrl = r.riscoImagem;
                              if (imgUrl != null &&
                                  imgUrl.isNotEmpty &&
                                  imagensCarregadas.containsKey(imgUrl)) {
                                return pw.ClipOval(
                                  child: pw.Image(imagensCarregadas[imgUrl]!,
                                      width: 36,
                                      height: 36,
                                      fit: pw.BoxFit.cover),
                                );
                              }
                              return IconePdfHelper.getIconWidget(
                                serializedIconData: iconeStr,
                                size: 36,
                                color: PdfColors.white,
                              );
                            }(),
                          ),
                        ),
                        pw.SizedBox(width: 10),
                        pw.Expanded(
                          child: pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Text('Perigo',
                                  style: pw.TextStyle(
                                      fontSize: 10,
                                      fontWeight: pw.FontWeight.bold)),
                              pw.Text(sanitizeText(r.riscoNome ?? '-'),
                                  style: pw.TextStyle(fontSize: 12)),
                              pw.Text(sanitizeText(r.riscoDescricao ?? '-'),
                                  style: pw.TextStyle(fontSize: 12)),
                            ],
                          ),
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 10),
                    // Danos à saúde ----------------------------------------
                    pw.Text('Possíveis danos à saúde',
                        style: pw.TextStyle(
                            fontSize: 10, fontWeight: pw.FontWeight.bold)),
                    pw.Text(sanitizeText(r.riscoConsequencia ?? '-'),
                        style: pw.TextStyle(fontSize: 11)),
                    pw.SizedBox(height: 8),
                    // Fonte -----------------------------------------------
                    pw.Text('Fonte / atividade geradora',
                        style: pw.TextStyle(
                            fontSize: 10, fontWeight: pw.FontWeight.bold)),
                    pw.Text(sanitizeText(r.fonteGeradora ?? '-'),
                        style: pw.TextStyle(fontSize: 11)),
                    pw.SizedBox(height: 8),
                    // Tabela F, T, P, S, Classificação --------------------
                    pw.Table(
                      border: pw.TableBorder.all(color: PdfColors.grey),
                      columnWidths: const {
                        0: pw.FlexColumnWidth(1),
                        1: pw.FlexColumnWidth(1),
                        2: pw.FlexColumnWidth(1),
                        3: pw.FlexColumnWidth(1),
                        4: pw.FlexColumnWidth(1),
                      },
                      defaultVerticalAlignment:
                          pw.TableCellVerticalAlignment.middle,
                      children: [
                        pw.TableRow(
                          decoration:
                              pw.BoxDecoration(color: PdfColors.grey200),
                          children: [
                            pw.Padding(
                              padding: const pw.EdgeInsets.all(4),
                              child: pw.Text('Frequência Exposição\n(dias/sem)',
                                  style: pw.TextStyle(fontSize: 9),
                                  textAlign: pw.TextAlign.center),
                            ),
                            pw.Padding(
                              padding: const pw.EdgeInsets.all(4),
                              child: pw.Text('Tempo de Exposição\n(min/dia)',
                                  style: pw.TextStyle(fontSize: 9),
                                  textAlign: pw.TextAlign.center),
                            ),
                            pw.Padding(
                              padding: const pw.EdgeInsets.all(4),
                              child: pw.Text('Probabilidade',
                                  style: pw.TextStyle(fontSize: 9),
                                  textAlign: pw.TextAlign.center),
                            ),
                            pw.Padding(
                              padding: const pw.EdgeInsets.all(4),
                              child: pw.Text('Severidade',
                                  style: pw.TextStyle(fontSize: 9),
                                  textAlign: pw.TextAlign.center),
                            ),
                            pw.Padding(
                              padding: const pw.EdgeInsets.all(4),
                              child: pw.Text('Classificação',
                                  style: pw.TextStyle(fontSize: 9),
                                  textAlign: pw.TextAlign.center),
                            ),
                          ],
                        ),
                        pw.TableRow(
                          children: [
                            pw.Padding(
                              padding: const pw.EdgeInsets.all(4),
                              child: pw.Text(
                                '${r.frequenciaExposicao ?? '...'} DIAS',
                                style: pw.TextStyle(fontSize: 9),
                                textAlign: pw.TextAlign.center,
                              ),
                            ),
                            pw.Padding(
                              padding: const pw.EdgeInsets.all(4),
                              child: pw.Text(
                                '${r.tempoExposicao ?? '...'} MIN',
                                style: pw.TextStyle(fontSize: 9),
                                textAlign: pw.TextAlign.center,
                              ),
                            ),
                            pw.Padding(
                              padding: const pw.EdgeInsets.all(4),
                              child: pw.Text(
                                _definirSeveridade(r.probabilidade),
                                style: pw.TextStyle(fontSize: 9),
                                textAlign: pw.TextAlign.center,
                              ),
                            ),
                            pw.Padding(
                              padding: const pw.EdgeInsets.all(4),
                              child: pw.Text(
                                _definirSeveridade(r.severidade),
                                style: pw.TextStyle(fontSize: 9),
                                textAlign: pw.TextAlign.center,
                              ),
                            ),
                            pw.Container(
                              color: corClassificacao(sr),
                              alignment: pw.Alignment.center,
                              padding: const pw.EdgeInsets.all(4),
                              child: pw.Text(
                                _definirClassificacao(sr),
                                style: pw.TextStyle(fontSize: 9),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 8),
                    // Melhorias -------------------------------------------
                    if (r.melhoriaInformada && melhorias.isNotEmpty) ...[
                      pw.Text('Ações / Medidas Implementadas',
                          style: pw.TextStyle(
                              fontSize: 10, fontWeight: pw.FontWeight.bold)),
                      pw.SizedBox(height: 6),
                      ...melhorias.map(
                        (mel) => pw.Table(
                          border: pw.TableBorder.all(color: PdfColors.grey),
                          columnWidths: const {
                            0: pw.FlexColumnWidth(4),
                            1: pw.FlexColumnWidth(1),
                          },
                          children: [
                            pw.TableRow(
                              children: [
                                pw.Padding(
                                  padding: const pw.EdgeInsets.all(6),
                                  child: pw.Column(
                                    crossAxisAlignment:
                                        pw.CrossAxisAlignment.start,
                                    children: [
                                      pw.Text(
                                        sanitizeText(mel.melhoriaNome ?? '-'),
                                        style: pw.TextStyle(
                                            fontSize: 10,
                                            fontWeight: pw.FontWeight.bold),
                                      ),
                                      pw.SizedBox(height: 4),
                                      pw.Text(
                                        sanitizeText(
                                            mel.melhoriaDescricao ?? '-'),
                                        style: pw.TextStyle(fontSize: 10),
                                      ),
                                    ],
                                  ),
                                ),
                                pw.Container(
                                  alignment: pw.Alignment.center,
                                  child: pw.Text(
                                    mel.prioridade != null
                                        ? _definirSeveridade(mel.prioridade!)
                                        : '...',
                                    style: pw.TextStyle(fontSize: 10),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              );
            }),
          ]);
        }
      }
    }

    // BLOCOS DE FINAL / ASSINATURAS ---------------------------------------
    step('Blocos de encerramento');
    addPage([
      ..._buildBlocosTemplate(blocosFinal, font, fontBold, imagensCarregadas),
      if (docTemplate.exibirAssinatura ?? false)
        pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.stretch,
          children: [
            pw.SizedBox(height: 40),
            pw.Text(
              '${sanitizeText(doEmpresa.cidade ?? '')}-'
              '${sanitizeText(doEmpresa.estado ?? '')}, '
              '$agoraFormatada',
              textAlign: pw.TextAlign.right,
              style: pw.TextStyle(font: font, fontSize: 11),
            ),
            pw.SizedBox(height: 60),
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                _linhaAssinatura(
                  titulo: 'Assinatura do Avaliador',
                  nome: docAvaliador?.nome,
                  doc: docAvaliador?.email,
                  font: font,
                  fontBold: fontBold,
                ),
                _linhaAssinatura(
                  titulo: 'Assinatura do Responsável',
                  nome: doEmpresa.nomeResponsavel,
                  doc: doEmpresa.cnpj,
                  font: font,
                  fontBold: fontBold,
                ),
              ],
            ),
          ],
        ),
    ]);

    // === 4) Salva PDF ====================================================
    step('Salvando PDF');
    final bytes = await pdf.save();
    resultado = FFUploadedFile(
      name: 'relatorio_aep.pdf',
      bytes: Uint8List.fromList(bytes),
    );

    // === 5) Concluído ====================================================
    step('Concluído 🎉');
  } catch (e, st) {
    // ignore: avoid_print
    print('Erro geral → $e\n$st');
    message.value = 'Erro: $e';
    progress.value = 1.0;
  } finally {
    if (Navigator.of(context, rootNavigator: true).canPop()) {
      Navigator.of(context, rootNavigator: true).pop();
    }
  }

  return resultado;
}

// Função que define a cor do círculo conforme o valor SR
PdfColor _definirCor(int sr) {
  if (sr == 2 || sr == 3) return PdfColors.green; // TRIVIAL
  if (sr == 4 || sr == 5) return PdfColors.yellow; // BAIXO
  if (sr == 6 || sr == 7) return PdfColors.blue; // MODERADO
  if (sr == 8) return PdfColors.purple; // ALTO
  if (sr == 9 || sr == 10) return PdfColors.red; // MUITO ALTO
  return PdfColors.grey;
}

// -----------------------------------------------------------
// FUNÇÕES AUXILIARES DE TEXTO
// -----------------------------------------------------------
pw.Widget _textoIfNotEmpty(
  String titulo,
  String? valor,
  pw.Font font,
  pw.Font fontBold,
) {
  final val = sanitizeText(valor);
  final content = val.trim().isNotEmpty ? val : '-';
  return pw.Text('$titulo: $content',
      style: pw.TextStyle(font: font, fontSize: 11));
}

pw.Widget _textoDataIfNotNull(
  String titulo,
  DateTime? data,
  DateFormat df,
  pw.Font font,
  pw.Font fontBold,
) {
  final val = (data != null) ? df.format(data) : '-';
  return pw.Text('$titulo: $val',
      style: pw.TextStyle(font: font, fontSize: 11));
}

// Monta string de melhoria
String _textoMelhoria(EmpresasGheRiscosMelhoriasRow mel, DateFormat df) {
  final prazoStr = mel.prazo != null ? df.format(mel.prazo!) : '-';
  final nome =
      mel.melhoriaNome?.isNotEmpty == true ? mel.melhoriaNome : 'Melhoria';
  final local =
      mel.localAplicacao?.isNotEmpty == true ? mel.localAplicacao : '-';
  final conhec = mel.conhecimentoNecessario?.isNotEmpty == true
      ? mel.conhecimentoNecessario
      : '-';
  final ferr = mel.ferramentasNecessarias?.isNotEmpty == true
      ? mel.ferramentasNecessarias
      : '-';
  final resp = mel.responsavel?.isNotEmpty == true ? mel.responsavel : '-';

  return '$nome (Prioridade: ${mel.prioridade}, Prazo: $prazoStr)\n'
      'Responsável: $resp\n'
      'Local: $local\n'
      'Conhecimento: $conhec\n'
      'Ferramentas: $ferr';
}

// ----------------------------------------------------------
// Funções que montam e desenham blocos (INÍCIO / FINAL)
// ----------------------------------------------------------
List<pw.Widget> _buildBlocosTemplate(
  List<AmbientesTemplatesBlocosRow> blocos,
  pw.Font font,
  pw.Font fontBold,
  Map<String, pw.ImageProvider> imgsCarregadas,
) {
  final widgets = <pw.Widget>[];
  for (final bloco in blocos) {
    widgets.addAll(_buildBloco(bloco, font, fontBold, imgsCarregadas));
    widgets.add(pw.SizedBox(height: 10));
  }
  return widgets;
}

List<pw.Widget> _buildBloco(
  AmbientesTemplatesBlocosRow bloco,
  pw.Font font,
  pw.Font fontBold,
  Map<String, pw.ImageProvider> imgsCarregadas,
) {
  final children = <pw.Widget>[];
  final tituloSan = sanitizeText(bloco.titulo);
  final textoSan = sanitizeText(bloco.conteudoHtml);

  if (tituloSan.isNotEmpty) {
    children.add(
      pw.Text(
        tituloSan,
        style: pw.TextStyle(font: fontBold, fontSize: 14),
      ),
    );
    children.add(pw.SizedBox(height: 8));
  }

  if (textoSan.isNotEmpty) {
    final paragrafos = textoSan.split('\n\n');
    for (final paragrafo in paragrafos) {
      if (paragrafo.trim().isNotEmpty) {
        children.add(
          pw.Text(
            paragrafo,
            style: pw.TextStyle(font: font, fontSize: 12),
          ),
        );
        children.add(pw.SizedBox(height: 8));
      }
    }
  }

  // Adiciona imagem1 se existir
  if (bloco.imagem1?.isNotEmpty ?? false) {
    final provider = imgsCarregadas[bloco.imagem1];
    if (provider != null) {
      children.add(pw.SizedBox(height: 10));
      children.add(
        pw.Center(
          child: pw.Image(
            provider,
            width: 300,
            height: 300,
            fit: pw.BoxFit.scaleDown,
          ),
        ),
      );
    }
  }

  return [pw.Column(mainAxisSize: pw.MainAxisSize.min, children: children)];
}

/// Adiciona até 3 imagens ao [widgets] (usando os providers previamente carregados)
void _addImagens(
  AmbientesTemplatesBlocosRow bloco,
  List<pw.Widget> widgets,
  Map<String, pw.ImageProvider> imgsCarregadas,
) {
  // Para cada campo de imagem, se existir e não estiver vazio:
  for (final img in [bloco.imagem1, bloco.imagem2, bloco.imagem3]) {
    if (img != null && img.isNotEmpty) {
      final provider = imgsCarregadas[img];
      if (provider != null) {
        widgets.add(
          pw.Image(
            provider,
            width: 300, // Limita a largura
            height: 300, // Limita a altura para evitar ultrapassar a página
            fit: pw.BoxFit.scaleDown,
          ),
        );
      } else {
        widgets.add(
          pw.Text('Imagem não carregada: ${sanitizeText(img)}'),
        );
      }
      widgets.add(pw.SizedBox(height: 6));
    }
  }
}

String _definirClassificacao(int sr) {
  // SR = probabilidade + severidade
  if (sr == 2 || sr == 3) return 'TRIVIAL';
  if (sr == 4 || sr == 5) return 'BAIXO';
  if (sr == 6 || sr == 7) return 'MODERADO';
  if (sr == 8) return 'ALTO';
  if (sr == 9 || sr == 10) return 'MUITO ALTO';
  return '-';
}

String _definirSeveridade(int sr) {
  // SR = probabilidade + severidade
  if (sr == 0) return '-';
  if (sr == 1) return 'MUITO BAIXA';
  if (sr == 2) return 'BAIXO';
  if (sr == 3) return 'MODERADA';
  if (sr == 4) return 'ALTA';
  if (sr == 5) return 'MUITO ALTO';
  return '-';
}

PdfColor corClassificacao(int sr) {
  if (sr == 2 || sr == 3) return PdfColors.lime; // TRIVIAL
  if (sr == 4 || sr == 5) return PdfColors.yellow; // BAIXO
  if (sr == 6 || sr == 7) return PdfColors.blue; // MODERADO
  if (sr == 8) return PdfColors.purple; // ALTO
  if (sr == 9 || sr == 10) return PdfColors.red; // MUITO ALTO
  return PdfColors.grey; // Default ou desconhecido
}

pw.Widget _linhaAssinatura({
  required String titulo,
  String? nome,
  String? doc,
  required pw.Font font,
  required pw.Font fontBold,
}) {
  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.center,
    children: [
      pw.SizedBox(width: 180, child: pw.Divider(thickness: 1)),
      pw.Text(titulo, style: pw.TextStyle(font: fontBold, fontSize: 10)),
      if (nome?.trim().isNotEmpty ?? false)
        pw.Text(sanitizeText(nome),
            style: pw.TextStyle(font: font, fontSize: 10)),
      if (doc?.trim().isNotEmpty ?? false)
        pw.Text(sanitizeText(doc),
            style: pw.TextStyle(font: font, fontSize: 10)),
    ],
  );
}
