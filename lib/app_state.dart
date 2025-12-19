import 'package:flutter/material.dart';
import '/backend/backend.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      if (prefs.containsKey('ff_matriz')) {
        try {
          _matriz = jsonDecode(prefs.getString('ff_matriz') ?? '');
        } catch (e) {
          print("Can't decode persisted json. Error: $e.");
        }
      }
    });
    _safeInit(() {
      _matrizId = prefs.getString('ff_matrizId') ?? _matrizId;
    });
    _safeInit(() {
      _appAmbienteId = prefs.getString('ff_appAmbienteId') ?? _appAmbienteId;
    });
    _safeInit(() {
      _appTitle = prefs.getString('ff_appTitle') ?? _appTitle;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  bool _uploadingFileWait = false;
  bool get uploadingFileWait => _uploadingFileWait;
  set uploadingFileWait(bool value) {
    _uploadingFileWait = value;
  }

  DocumentReference? _empresaModeloVisualizar =
      FirebaseFirestore.instance.doc('/empresas/6Gh6NyPkcq5f1V4IC7GR');
  DocumentReference? get empresaModeloVisualizar => _empresaModeloVisualizar;
  set empresaModeloVisualizar(DocumentReference? value) {
    _empresaModeloVisualizar = value;
  }

  int _checkListStepFinal = 3;
  int get checkListStepFinal => _checkListStepFinal;
  set checkListStepFinal(int value) {
    _checkListStepFinal = value;
  }

  dynamic _matriz;
  dynamic get matriz => _matriz;
  set matriz(dynamic value) {
    _matriz = value;
    prefs.setString('ff_matriz', jsonEncode(value));
  }

  String _matrizId = '114fcdcf-0eac-40ef-a404-573810bb6db5';
  String get matrizId => _matrizId;
  set matrizId(String value) {
    _matrizId = value;
    prefs.setString('ff_matrizId', value);
  }

  /// E-mail de contato disponibilizado no aplicativo, para contatar o suporte
  String _appEmail = 'ricardo@gmail.com';
  String get appEmail => _appEmail;
  set appEmail(String value) {
    _appEmail = value;
  }

  /// Telefone de contato disponibilizado no aplicativo, para contatar o suporte
  String _appPhone = '37 9 91007768';
  String get appPhone => _appPhone;
  set appPhone(String value) {
    _appPhone = value;
  }

  String _appAmbienteId = '';
  String get appAmbienteId => _appAmbienteId;
  set appAmbienteId(String value) {
    _appAmbienteId = value;
    prefs.setString('ff_appAmbienteId', value);
  }

  bool _appFirstInitialize = false;
  bool get appFirstInitialize => _appFirstInitialize;
  set appFirstInitialize(bool value) {
    _appFirstInitialize = value;
  }

  String _appTitle = 'Meu ambiente';
  String get appTitle => _appTitle;
  set appTitle(String value) {
    _appTitle = value;
    prefs.setString('ff_appTitle', value);
  }

  bool _showPageDashboard = false;
  bool get showPageDashboard => _showPageDashboard;
  set showPageDashboard(bool value) {
    _showPageDashboard = value;
  }

  DataAmbienteStruct _appAmbienteData = DataAmbienteStruct();
  DataAmbienteStruct get appAmbienteData => _appAmbienteData;
  set appAmbienteData(DataAmbienteStruct value) {
    _appAmbienteData = value;
  }

  void updateAppAmbienteDataStruct(Function(DataAmbienteStruct) updateFn) {
    updateFn(_appAmbienteData);
  }

  String _statusPdf = '';
  String get statusPdf => _statusPdf;
  set statusPdf(String value) {
    _statusPdf = value;
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
