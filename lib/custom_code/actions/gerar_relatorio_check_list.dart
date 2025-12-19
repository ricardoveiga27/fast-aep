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
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:intl/intl.dart';
import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:http/http.dart' as http;

Future<FFUploadedFile?> gerarRelatorioCheckList(
    CheckListModelStruct? checkListModel) async {
  if (checkListModel == null) {
    return null;
  }

  // Carregar a fonte Helvetica
  final robotoFont = pw.Font.helvetica();

  // Carregar as imagens dos ícones
  final checkSimImageData = await rootBundle.load('assets/images/sim(32).png');
  final checkNaoImageData = await rootBundle.load('assets/images/nao(32).png');
  final checkNAImageData = await rootBundle.load('assets/images/nulo(32).png');

  final checkSimImage = pw.MemoryImage(checkSimImageData.buffer.asUint8List());
  final checkNaoImage = pw.MemoryImage(checkNaoImageData.buffer.asUint8List());
  final checkNAImage = pw.MemoryImage(checkNAImageData.buffer.asUint8List());

  // Inicializar o documento PDF
  final pdf = pw.Document();
  final dateFormat = DateFormat('dd/MM/yyyy');

  // Função para buscar dados relacionados
  Future<T?> _fetchDocument<T>(
      DocumentReference? ref, T Function(DocumentSnapshot) fromSnapshot) async {
    if (ref == null) return null;
    try {
      final snapshot = await ref.get();
      return snapshot.exists ? fromSnapshot(snapshot) : null;
    } catch (e) {
      print('Erro ao buscar dados: $e');
      return null;
    }
  }

  final empresa = await _fetchDocument(
      checkListModel.empresaRef, EmpresasRecord.fromSnapshot);
  final avaliador =
      await _fetchDocument(checkListModel.createRef, UsersRecord.fromSnapshot);
  final setor = checkListModel.setor;
  final perguntas = checkListModel.perguntas;
  final assinaturas = checkListModel.assinaturas;

  // Mapa para armazenar as imagens das perguntas
  final Map<PerguntaModelStruct, pw.MemoryImage> perguntaImages = {};

  for (var pergunta in perguntas) {
    if (pergunta.hasRespostaImagem() && pergunta.respostaImagem.isNotEmpty) {
      try {
        // Baixar a imagem
        final imageData = await _downloadImage(pergunta.respostaImagem);

        // Criar uma MemoryImage para o pacote pdf
        final image = pw.MemoryImage(imageData);

        // Armazenar a imagem no mapa
        perguntaImages[pergunta] = image;
      } catch (e) {
        print('Erro ao carregar a imagem para a pergunta ${pergunta.id}: $e');
      }
    }
  }

  // Carregar imagens das assinaturas
  final Map<AssinaturaUserStruct, pw.MemoryImage?> assinaturaImages = {};
  for (var assinatura in assinaturas) {
    if (assinatura.assinaturaImageURL != null &&
        assinatura.assinaturaImageURL.isNotEmpty) {
      try {
        final imageData = await _downloadImage(assinatura.assinaturaImageURL);
        assinaturaImages[assinatura] = pw.MemoryImage(imageData);
      } catch (e) {
        print('Erro ao carregar a imagem da assinatura ${assinatura.nome}: $e');
        assinaturaImages[assinatura] = null;
      }
    } else {
      assinaturaImages[assinatura] = null;
    }
  }

  // Construir o PDF
  pdf.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(40),
      build: (pw.Context context) => <pw.Widget>[
        // Cabeçalho Principal
        pw.Header(
          level: 0,
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                '${checkListModel.nome}',
                style: pw.TextStyle(
                  fontSize: 16,
                  fontWeight: pw.FontWeight.bold,
                  font: robotoFont,
                ),
              ),
              if (assinaturas.isNotEmpty)
                pw.Text(
                  'Data de realização: ${dateFormat.format(assinaturas.first.dataHora!)}',
                  style: pw.TextStyle(
                    fontSize: 12,
                    fontWeight: pw.FontWeight.bold,
                    font: robotoFont,
                  ),
                ),
              pw.SizedBox(
                  height: 16), // Espaço entre o cabeçalho e a próxima seção
            ],
          ),
        ),

        // Seções de Identificação
        pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            if (empresa != null) ...[
              pw.Text(
                'Empresa: ${empresa.razaoSocial}',
                style: pw.TextStyle(
                  fontSize: 12,
                  fontWeight: pw.FontWeight.bold,
                  font: robotoFont,
                ),
              ),
              pw.Text(
                'Endereço: ${empresa.endereco}',
                style: pw.TextStyle(fontSize: 12, font: robotoFont),
              ),
              pw.Text(
                'Cidade: ${empresa.cidade}/${empresa.estado}',
                style: pw.TextStyle(fontSize: 12, font: robotoFont),
              ),
            ],
            pw.SizedBox(height: 8),
            pw.Text(
              'Setor: ${setor.nome}',
              style: pw.TextStyle(
                fontSize: 12,
                fontWeight: pw.FontWeight.bold,
                font: robotoFont,
              ),
            ),
            pw.SizedBox(height: 8),
            if (avaliador != null)
              pw.Text(
                'Avaliador: ${avaliador.displayName}',
                style: pw.TextStyle(fontSize: 12, font: robotoFont),
              ),
          ],
        ),

        pw.SizedBox(height: 16),
        // Respostas
        if (perguntas.isNotEmpty) ...[
          pw.Text('Respostas:',
              style: pw.TextStyle(
                  fontSize: 16,
                  fontWeight: pw.FontWeight.bold,
                  font: robotoFont)),
          pw.SizedBox(height: 8),
          pw.Column(
            children: perguntas.map((pergunta) {
              // Determinar o ícone de status com base na resposta selecionada
              pw.MemoryImage statusIconImage;
              if (pergunta.repostaSelecionada == 'SIM') {
                statusIconImage = checkSimImage;
              } else if (pergunta.repostaSelecionada == 'NÃO') {
                statusIconImage = checkNaoImage;
              } else if (pergunta.repostaSelecionada == 'N/A') {
                statusIconImage = checkNAImage;
              } else {
                // Caso padrão, se a resposta não for reconhecida
                statusIconImage = checkNAImage;
              }

              return pw.Container(
                decoration: pw.BoxDecoration(
                  border: pw.Border.all(color: PdfColors.grey, width: 0.5),
                  borderRadius: pw.BorderRadius.circular(4),
                ),
                padding: const pw.EdgeInsets.all(8),
                margin: const pw.EdgeInsets.only(bottom: 8),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Row(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Image(statusIconImage, width: 20, height: 20),
                        pw.SizedBox(width: 8),
                        pw.Expanded(
                          child: pw.Text('${pergunta.texto}',
                              style:
                                  pw.TextStyle(fontSize: 12, font: robotoFont)),
                        ),
                      ],
                    ),
                    // Adicionar comentário da pergunta, se existir
                    if (pergunta.hasRespostaComentario() &&
                        pergunta.respostaComentario.isNotEmpty)
                      pw.Padding(
                        padding: const pw.EdgeInsets.only(left: 24, top: 4),
                        child: pw.Text(
                            'Comentário: ${pergunta.respostaComentario}',
                            style:
                                pw.TextStyle(fontSize: 12, font: robotoFont)),
                      ),
                    // Adicionar imagem associada à pergunta, se existir
                    if (perguntaImages.containsKey(pergunta))
                      pw.Padding(
                        padding: const pw.EdgeInsets.only(left: 24, top: 8),
                        child: pw.Image(perguntaImages[pergunta]!,
                            width: 200, height: 200),
                      ),
                    pw.SizedBox(height: 8),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
        pw.SizedBox(height: 16),
        // Assinaturas (Movidas para o final do documento)
        if (assinaturas.isNotEmpty) ...[
          pw.Text('Assinaturas:',
              style: pw.TextStyle(
                  fontSize: 16,
                  fontWeight: pw.FontWeight.bold,
                  font: robotoFont)),
          pw.SizedBox(height: 8),
          pw.Column(
            children: assinaturas.map((assinatura) {
              final assinaturaImage = assinaturaImages[assinatura];

              return pw.Container(
                decoration: pw.BoxDecoration(
                  border: pw.Border.all(color: PdfColors.grey, width: 0.5),
                  borderRadius: pw.BorderRadius.circular(4),
                ),
                padding: const pw.EdgeInsets.all(8),
                margin: const pw.EdgeInsets.only(bottom: 16),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Row(
                      children: [
                        pw.Text('Nome: ${assinatura.nome}',
                            style:
                                pw.TextStyle(fontSize: 12, font: robotoFont)),
                        pw.SizedBox(width: 16),
                        pw.Text(
                            'Data: ${dateFormat.format(assinatura.dataHora!)}',
                            style:
                                pw.TextStyle(fontSize: 12, font: robotoFont)),
                      ],
                    ),
                    if (assinaturaImage != null)
                      pw.Padding(
                        padding: const pw.EdgeInsets.only(top: 8),
                        child:
                            pw.Image(assinaturaImage, width: 100, height: 50),
                      ),
                    pw.SizedBox(height: 8),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ],
    ),
  );

  final bytes = await pdf.save();

  return FFUploadedFile(
    name: 'relatorio_checklist.pdf',
    bytes: Uint8List.fromList(bytes),
  );
}

// Função auxiliar para baixar imagens de URLs
Future<Uint8List> _downloadImage(String url) async {
  final response = await http.get(Uri.parse(url));
  if (response.statusCode == 200) {
    return response.bodyBytes;
  } else {
    throw Exception('Falha ao carregar a imagem');
  }
}
