import 'dart:async';

import 'serialization_util.dart';
import '/backend/backend.dart';
import '../../flutter_flow/flutter_flow_util.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';


final _handledMessageIds = <String?>{};

class PushNotificationsHandler extends StatefulWidget {
  const PushNotificationsHandler({Key? key, required this.child})
      : super(key: key);

  final Widget child;

  @override
  _PushNotificationsHandlerState createState() =>
      _PushNotificationsHandlerState();
}

class _PushNotificationsHandlerState extends State<PushNotificationsHandler> {
  bool _loading = false;

  Future handleOpenedPushNotification() async {
    if (isWeb) {
      return;
    }

    final notification = await FirebaseMessaging.instance.getInitialMessage();
    if (notification != null) {
      await _handlePushNotification(notification);
    }
    FirebaseMessaging.onMessageOpenedApp.listen(_handlePushNotification);
  }

  Future _handlePushNotification(RemoteMessage message) async {
    if (_handledMessageIds.contains(message.messageId)) {
      return;
    }
    _handledMessageIds.add(message.messageId);

    safeSetState(() => _loading = true);
    try {
      final initialPageName = message.data['initialPageName'] as String;
      final initialParameterData = getInitialParameterData(message.data);
      final parametersBuilder = parametersBuilderMap[initialPageName];
      if (parametersBuilder != null) {
        final parameterData = await parametersBuilder(initialParameterData);
        if (mounted) {
          context.pushNamed(
            initialPageName,
            pathParameters: parameterData.pathParameters,
            extra: parameterData.extra,
          );
        } else {
          appNavigatorKey.currentContext?.pushNamed(
            initialPageName,
            pathParameters: parameterData.pathParameters,
            extra: parameterData.extra,
          );
        }
      }
    } catch (e) {
      print('Error: $e');
    } finally {
      safeSetState(() => _loading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      handleOpenedPushNotification();
    });
  }

  @override
  Widget build(BuildContext context) => _loading
      ? Container(
          color: Color(0xCDFFFFFF),
          child: Center(
            child: Image.asset(
              'assets/images/fastAEP.png',
              width: 300.0,
              fit: BoxFit.fitWidth,
            ),
          ),
        )
      : widget.child;
}

class ParameterData {
  const ParameterData(
      {this.requiredParams = const {}, this.allParams = const {}});
  final Map<String, String?> requiredParams;
  final Map<String, dynamic> allParams;

  Map<String, String> get pathParameters => Map.fromEntries(
        requiredParams.entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
  Map<String, dynamic> get extra => Map.fromEntries(
        allParams.entries.where((e) => e.value != null),
      );

  static Future<ParameterData> Function(Map<String, dynamic>) none() =>
      (data) async => ParameterData();
}

final parametersBuilderMap =
    <String, Future<ParameterData> Function(Map<String, dynamic>)>{
  'adicionaEmpresa': ParameterData.none(),
  'Calendar': ParameterData.none(),
  'support_TicketList': ParameterData.none(),
  'support_SubmitTicket': ParameterData.none(),
  'support_TicketDetails': (data) async => ParameterData(
        allParams: {
          'ticketRef': await getDocumentParameter<SupportTicketsRecord>(
              data, 'ticketRef', SupportTicketsRecord.fromSnapshot),
        },
      ),
  'Auth_Create': ParameterData.none(),
  'Auth_Login': ParameterData.none(),
  'Auth_ForgotPassword': ParameterData.none(),
  'criarTicket': ParameterData.none(),
  'editaEmpresa': (data) async => ParameterData(
        allParams: {
          'empresa': getParameter<DocumentReference>(data, 'empresa'),
        },
      ),
  'minhasEmpresa': ParameterData.none(),
  'Home': ParameterData.none(),
  'Profile': ParameterData.none(),
  'verEmpresa': (data) async => ParameterData(
        allParams: {
          'empresa': await getDocumentParameter<EmpresasRecord>(
              data, 'empresa', EmpresasRecord.fromSnapshot),
        },
      ),
  'modelos_adicionar': ParameterData.none(),
  'modelos_listar': ParameterData.none(),
  'modelos_editar': (data) async => ParameterData(
        allParams: <String, dynamic>{},
      ),
  'listUsers': ParameterData.none(),
  'editUser': (data) async => ParameterData(
        allParams: {
          'user': await getDocumentParameter<UsersRecord>(
              data, 'user', UsersRecord.fromSnapshot),
        },
      ),
  'empresasAutorizadas': ParameterData.none(),
  'Resource': ParameterData.none(),
  'politica': ParameterData.none(),
  'RiscosErgonomicosListPage': ParameterData.none(),
  'RiscoErgonomicoFormPage': (data) async => ParameterData(
        allParams: <String, dynamic>{},
      ),
  'WorkGroupsListPage': ParameterData.none(),
  'WorkGroupsFormPage': ParameterData.none(),
  'AmbientesListPage_DESATIVADO': ParameterData.none(),
  'AmbienteFormPage': (data) async => ParameterData(
        allParams: <String, dynamic>{},
      ),
  'initialize': (data) async => ParameterData(
        allParams: {
          'dataTimeStamp': getParameter<DateTime>(data, 'dataTimeStamp'),
        },
      ),
  'UsuarioDashboard': ParameterData.none(),
  'PlanoListPage': ParameterData.none(),
  'PlanoFormPage': (data) async => ParameterData(
        allParams: {
          'lastOrder': getParameter<int>(data, 'lastOrder'),
        },
      ),
  'PagamentoFormPage': (data) async => ParameterData(
        allParams: {
          'periodicidade': getParameter<String>(data, 'periodicidade'),
        },
      ),
  'PrivacidadeViewPage': ParameterData.none(),
  'PagamentoViewPage': (data) async => ParameterData(
        allParams: {
          'ambienteNovo': getParameter<bool>(data, 'ambienteNovo'),
        },
      ),
  'Ambiente_Dashboard': (data) async => ParameterData(
        allParams: {
          'forcShowPage': getParameter<bool>(data, 'forcShowPage'),
          'timeStamp': getParameter<DateTime>(data, 'timeStamp'),
        },
      ),
  'MelhoriasFormPage': (data) async => ParameterData(
        allParams: <String, dynamic>{},
      ),
  'MelhoriasListPage': ParameterData.none(),
  'EmpresasListPage': ParameterData.none(),
  'EmpresaFormPage': (data) async => ParameterData(
        allParams: <String, dynamic>{},
      ),
  'EmpresaViewPage': (data) async => ParameterData(
        allParams: {
          'pageIndex': getParameter<int>(data, 'pageIndex'),
        },
      ),
  'EmpresaGHEFormPage': (data) async => ParameterData(
        allParams: <String, dynamic>{},
      ),
  'Suporte': ParameterData.none(),
  'AvaliadoresFormPage': (data) async => ParameterData(
        allParams: <String, dynamic>{},
      ),
  'AvaliadoresViewPage': (data) async => ParameterData(
        allParams: <String, dynamic>{},
      ),
  'EmpresaAEPFormPage': (data) async => ParameterData(
        allParams: <String, dynamic>{},
      ),
  'EmpresaAEPViewPage': (data) async => ParameterData(
        allParams: <String, dynamic>{},
      ),
  'EmpresaRiscoFormPage': (data) async => ParameterData(
        allParams: <String, dynamic>{},
      ),
  'EmpresaRiscoRespondendoPage': (data) async => ParameterData(
        allParams: <String, dynamic>{},
      ),
  'EmpresaRiscoResultadoFinalPage': (data) async => ParameterData(
        allParams: <String, dynamic>{},
      ),
  'teste2': ParameterData.none(),
  'logout': ParameterData.none(),
  'RelatorioAEPPage': (data) async => ParameterData(
        allParams: <String, dynamic>{},
      ),
  'EmpresaGHEItem2': ParameterData.none(),
  'TemplatesListPage': ParameterData.none(),
  'TemplateFormPage': (data) async => ParameterData(
        allParams: <String, dynamic>{},
      ),
  'TemplateBlocoFormPage': (data) async => ParameterData(
        allParams: {
          'posicaoConteudo': getParameter<String>(data, 'posicaoConteudo'),
        },
      ),
  'TemplateBlocosListPage': (data) async => ParameterData(
        allParams: <String, dynamic>{},
      ),
  'AnalisesListPage': ParameterData.none(),
  'AmbienteSelected': ParameterData.none(),
  'Equipes_ListPage': ParameterData.none(),
  'UsuaroProfile': ParameterData.none(),
  'UsuarioEmpty': ParameterData.none(),
  'UsuarioEditar': ParameterData.none(),
  'Ambiente_Desativado': ParameterData.none(),
};

Map<String, dynamic> getInitialParameterData(Map<String, dynamic> data) {
  try {
    final parameterDataStr = data['parameterData'];
    if (parameterDataStr == null ||
        parameterDataStr is! String ||
        parameterDataStr.isEmpty) {
      return {};
    }
    return jsonDecode(parameterDataStr) as Map<String, dynamic>;
  } catch (e) {
    print('Error parsing parameter data: $e');
    return {};
  }
}
