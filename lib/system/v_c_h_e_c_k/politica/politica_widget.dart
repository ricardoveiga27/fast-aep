import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_web_view.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'politica_model.dart';
export 'politica_model.dart';

class PoliticaWidget extends StatefulWidget {
  const PoliticaWidget({super.key});

  static String routeName = 'politica';
  static String routePath = '/politica';

  @override
  State<PoliticaWidget> createState() => _PoliticaWidgetState();
}

class _PoliticaWidgetState extends State<PoliticaWidget> {
  late PoliticaModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PoliticaModel());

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
        title: 'politica',
        color: FlutterFlowTheme.of(context).primary.withAlpha(0XFF),
        child: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            appBar: AppBar(
              backgroundColor: FlutterFlowTheme.of(context).primary,
              automaticallyImplyLeading: false,
              title: Text(
                'Política de Privacidade',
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
              centerTitle: false,
              elevation: 2.0,
            ),
            body: SafeArea(
              top: true,
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  FlutterFlowWebView(
                    content:
                        '<!DOCTYPE html>\n<html lang=\"pt-br\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Política de Privacidade - fastAEP</title>\n    <link rel=\"stylesheet\" href=\"https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.1.3/css/bootstrap.min.css\">\n    <style>\n        body {\n            font-family: Arial, sans-serif;\n            background-color: #f8f9fa;\n            line-height: 1.6;\n            padding: 2rem;\n        }\n        h1, h2 {\n            color: #0d6efd;\n        }\n        h1 {\n            text-align: center;\n            margin-bottom: 2rem;\n        }\n        .section {\n            margin-bottom: 2rem;\n            padding: 1rem;\n            background: #ffffff;\n            border-radius: 8px;\n            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);\n        }\n        .section h2 {\n            border-bottom: 2px solid #0d6efd;\n            padding-bottom: 0.5rem;\n        }\n    </style>\n</head>\n<body>\n    <div class=\"container\">\n        <h1>Política de Privacidade - fastAEP</h1>\n        \n        <div class=\"section\">\n            <h2>SEÇÃO 1 - INFORMAÇÕES GERAIS</h2>\n            <p>A presente Política de Privacidade contém informações sobre coleta, uso, armazenamento, tratamento e proteção dos dados pessoais dos usuários e visitantes dos aplicativos fastAEP e site fastAEP.com, com a finalidade de demonstrar absoluta transparência quanto ao assunto e esclarecer a todos interessados sobre os tipos de dados que são coletados, os motivos da coleta e a forma como os usuários podem gerenciar ou excluir as suas informações pessoais.</p>\n            <p>Esta Política aplica-se a todos os usuários e visitantes do fastAEP e integra os Termos e Condições Gerais de Uso dos aplicativos fastAEP e site fastAEP.com, sob responsabilidade de Ricardo Veiga, devidamente inscrito no CPF sob o nº 218.599.838-20, situado na Rua Otelo Rodrigues Franco, 38, AP1, Praia Grande, São Paulo.</p>\n        </div>\n\n        <div class=\"section\">\n            <h2>SEÇÃO 2 - COMO RECOLHEMOS OS DADOS PESSOAIS DO USUÁRIO E DO VISITANTE?</h2>\n            <p>Os dados pessoais do usuário e visitante são recolhidos pela plataforma das seguintes formas:</p>\n            <ul>\n                <li>Quando o usuário cria uma conta/perfil na plataforma fastAEP, os dados como e-mail, nome completo, cidade de residência e profissão são coletados.</li>\n                <li>Quando um usuário acessa o site ou o aplicativo fastAEP, são coletadas informações sobre interação e acesso para garantir uma melhor experiência.</li>\n                <li>Por intermédio de terceiros, como Facebook e Google, quando o usuário faz login com o seu perfil de um desses sites.</li>\n            </ul>\n        </div>\n\n        <div class=\"section\">\n            <h2>SEÇÃO 3 - QUAIS DADOS PESSOAIS RECOLHEMOS SOBRE O USUÁRIO E VISITANTE?</h2>\n            <ul>\n                <li><strong>Dados para a criação da conta:</strong> e-mail, nome completo, cidade de residência e profissão.</li>\n                <li><strong>Dados para otimização da navegação:</strong> acesso a páginas, palavras-chave utilizadas na busca, recomendações, endereço de IP.</li>\n                <li><strong>Dados sensíveis:</strong> origem étnica ou racial, opinião política, convicção religiosa, dados genéticos, dados relativos à saúde, orientação sexual.</li>\n            </ul>\n        </div>\n\n        <div class=\"section\">\n            <h2>SEÇÃO 4 - FINALIDADES DOS DADOS PESSOAIS</h2>\n            <p>Os dados pessoais do usuário e visitante coletados e armazenados pela plataforma fastAEP têm por finalidade:</p>\n            <ul>\n                <li>Bem-estar do usuário e visitante, aprimorando os produtos e/ou serviços oferecidos.</li>\n                <li>Melhoria da plataforma, compreendendo como o usuário utiliza os serviços para ajudar no desenvolvimento.</li>\n                <li>Apresentar anúncios personalizados com base nos dados fornecidos.</li>\n            </ul>\n        </div>\n\n        <div class=\"section\">\n            <h2>SEÇÃO 5 - POR QUANTO TEMPO OS DADOS FICAM ARMAZENADOS?</h2>\n            <p>Os dados pessoais do usuário e visitante são armazenados durante o período necessário para a prestação do serviço ou o cumprimento das finalidades previstas neste documento, conforme o artigo 15 da Lei 13.709/18.</p>\n        </div>\n\n        <div class=\"section\">\n            <h2>SEÇÃO 6 - SEGURANÇA DOS DADOS PESSOAIS</h2>\n            <p>A plataforma se compromete a aplicar as medidas técnicas e organizativas aptas a proteger os dados pessoais contra acessos não autorizados, destruição, perda, alteração ou difusão de tais dados.</p>\n        </div>\n\n        <div class=\"section\">\n            <h2>SEÇÃO 7 - COMPARTILHAMENTO DOS DADOS</h2>\n            <p>O compartilhamento de dados do usuário ocorre apenas com os dados referentes a publicações realizadas pelo próprio usuário, sendo essas ações compartilhadas publicamente com outros usuários.</p>\n        </div>\n\n        <div class=\"section\">\n            <h2>SEÇÃO 8 - TRANSFERÊNCIA A TERCEIROS</h2>\n            <p>Os dados pessoais não podem ser compartilhados com terceiros, exceto quando você autoriza, como no caso de empresas de pagamento.</p>\n        </div>\n\n        <div class=\"section\">\n            <h2>SEÇÃO 9 - COOKIES OU DADOS DE NAVEGAÇÃO</h2>\n            <p>Os cookies referem-se a arquivos de texto enviados pela plataforma ao computador do usuário e visitante, e que nele ficam armazenados, com informações relacionadas à navegação no site.</p>\n        </div>\n\n        <div class=\"section\">\n            <h2>SEÇÃO 10 - CONSENTIMENTO</h2>\n            <p>Ao utilizar os serviços e fornecer informações pessoais, o usuário está consentindo com a presente Política de Privacidade.</p>\n        </div>\n\n        <div class=\"section\">\n            <h2>SEÇÃO 11 - ALTERAÇÕES PARA ESSA POLÍTICA DE PRIVACIDADE</h2>\n            <p>Reservamos o direito de modificar essa Política de Privacidade a qualquer momento. É recomendável que o usuário e visitante revise-a frequentemente.</p>\n        </div>\n\n        <div class=\"section\">\n            <h2>SEÇÃO 12 - JURISDIÇÃO PARA RESOLUÇÃO DE CONFLITOS</h2>\n            <p>Os litígios deverão ser apresentados no foro da comarca em que se encontra a sede da empresa.</p>\n        </div>\n    </div>\n</body>\n</html>\n',
                    width: MediaQuery.sizeOf(context).width * 1.0,
                    height: MediaQuery.sizeOf(context).height * 1.0,
                    verticalScroll: false,
                    horizontalScroll: false,
                    html: true,
                  ),
                ],
              ),
            ),
          ),
        ));
  }
}
