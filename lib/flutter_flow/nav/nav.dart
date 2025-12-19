import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/backend/backend.dart';
import '/backend/supabase/supabase.dart';

import '/auth/base_auth_user_provider.dart';

import '/backend/push_notifications/push_notifications_handler.dart'
    show PushNotificationsHandler;
import '/main.dart';
import '/flutter_flow/flutter_flow_util.dart';

import '/index.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  BaseAuthUser? initialUser;
  BaseAuthUser? user;
  bool showSplashImage = true;
  String? _redirectLocation;

  /// Determines whether the app will refresh and build again when a sign
  /// in or sign out happens. This is useful when the app is launched or
  /// on an unexpected logout. However, this must be turned off when we
  /// intend to sign in/out and then navigate or perform any actions after.
  /// Otherwise, this will trigger a refresh and interrupt the action(s).
  bool notifyOnAuthChange = true;

  bool get loading => user == null || showSplashImage;
  bool get loggedIn => user?.loggedIn ?? false;
  bool get initiallyLoggedIn => initialUser?.loggedIn ?? false;
  bool get shouldRedirect => loggedIn && _redirectLocation != null;

  String getRedirectLocation() => _redirectLocation!;
  bool hasRedirect() => _redirectLocation != null;
  void setRedirectLocationIfUnset(String loc) => _redirectLocation ??= loc;
  void clearRedirectLocation() => _redirectLocation = null;

  /// Mark as not needing to notify on a sign in / out when we intend
  /// to perform subsequent actions (such as navigation) afterwards.
  void updateNotifyOnAuthChange(bool notify) => notifyOnAuthChange = notify;

  void update(BaseAuthUser newUser) {
    final shouldUpdate =
        user?.uid == null || newUser.uid == null || user?.uid != newUser.uid;
    initialUser ??= newUser;
    user = newUser;
    // Refresh the app on auth change unless explicitly marked otherwise.
    // No need to update unless the user has changed.
    if (notifyOnAuthChange && shouldUpdate) {
      notifyListeners();
    }
    // Once again mark the notifier as needing to update on auth change
    // (in order to catch sign in / out events).
    updateNotifyOnAuthChange(true);
  }

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) =>
          appStateNotifier.loggedIn ? NavBarPage() : AuthLoginWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) =>
              appStateNotifier.loggedIn ? NavBarPage() : AuthLoginWidget(),
        ),
        FFRoute(
          name: AdicionaEmpresaWidget.routeName,
          path: AdicionaEmpresaWidget.routePath,
          requireAuth: true,
          builder: (context, params) => AdicionaEmpresaWidget(),
        ),
        FFRoute(
          name: CalendarWidget.routeName,
          path: CalendarWidget.routePath,
          requireAuth: true,
          builder: (context, params) => CalendarWidget(),
        ),
        FFRoute(
          name: SupportTicketListWidget.routeName,
          path: SupportTicketListWidget.routePath,
          requireAuth: true,
          builder: (context, params) => SupportTicketListWidget(),
        ),
        FFRoute(
          name: SupportSubmitTicketWidget.routeName,
          path: SupportSubmitTicketWidget.routePath,
          requireAuth: true,
          builder: (context, params) => SupportSubmitTicketWidget(),
        ),
        FFRoute(
          name: SupportTicketDetailsWidget.routeName,
          path: SupportTicketDetailsWidget.routePath,
          requireAuth: true,
          asyncParams: {
            'ticketRef':
                getDoc(['supportTickets'], SupportTicketsRecord.fromSnapshot),
          },
          builder: (context, params) => SupportTicketDetailsWidget(
            ticketRef: params.getParam(
              'ticketRef',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: AuthCreateWidget.routeName,
          path: AuthCreateWidget.routePath,
          builder: (context, params) => AuthCreateWidget(),
        ),
        FFRoute(
          name: AuthLoginWidget.routeName,
          path: AuthLoginWidget.routePath,
          builder: (context, params) => AuthLoginWidget(),
        ),
        FFRoute(
          name: AuthForgotPasswordWidget.routeName,
          path: AuthForgotPasswordWidget.routePath,
          builder: (context, params) => AuthForgotPasswordWidget(),
        ),
        FFRoute(
          name: CriarTicketWidget.routeName,
          path: CriarTicketWidget.routePath,
          requireAuth: true,
          builder: (context, params) => CriarTicketWidget(),
        ),
        FFRoute(
          name: EditaEmpresaWidget.routeName,
          path: EditaEmpresaWidget.routePath,
          requireAuth: true,
          builder: (context, params) => EditaEmpresaWidget(
            empresa: params.getParam(
              'empresa',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['empresas'],
            ),
          ),
        ),
        FFRoute(
          name: MinhasEmpresaWidget.routeName,
          path: MinhasEmpresaWidget.routePath,
          requireAuth: true,
          builder: (context, params) => MinhasEmpresaWidget(),
        ),
        FFRoute(
          name: HomeWidget.routeName,
          path: HomeWidget.routePath,
          requireAuth: true,
          builder: (context, params) => HomeWidget(),
        ),
        FFRoute(
          name: ProfileWidget.routeName,
          path: ProfileWidget.routePath,
          requireAuth: true,
          builder: (context, params) => ProfileWidget(),
        ),
        FFRoute(
          name: VerEmpresaWidget.routeName,
          path: VerEmpresaWidget.routePath,
          requireAuth: true,
          asyncParams: {
            'empresa': getDoc(['empresas'], EmpresasRecord.fromSnapshot),
          },
          builder: (context, params) => VerEmpresaWidget(
            empresa: params.getParam(
              'empresa',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: ModelosAdicionarWidget.routeName,
          path: ModelosAdicionarWidget.routePath,
          requireAuth: true,
          builder: (context, params) => ModelosAdicionarWidget(),
        ),
        FFRoute(
          name: ModelosListarWidget.routeName,
          path: ModelosListarWidget.routePath,
          requireAuth: true,
          builder: (context, params) => ModelosListarWidget(),
        ),
        FFRoute(
          name: ModelosEditarWidget.routeName,
          path: ModelosEditarWidget.routePath,
          requireAuth: true,
          builder: (context, params) => ModelosEditarWidget(
            modeloStart: params.getParam(
              'modeloStart',
              ParamType.DataStruct,
              isList: false,
              structBuilder: CheckListModelStruct.fromSerializableMap,
            ),
          ),
        ),
        FFRoute(
          name: ListUsersWidget.routeName,
          path: ListUsersWidget.routePath,
          requireAuth: true,
          builder: (context, params) => ListUsersWidget(),
        ),
        FFRoute(
          name: EditUserWidget.routeName,
          path: EditUserWidget.routePath,
          requireAuth: true,
          asyncParams: {
            'user': getDoc(['users'], UsersRecord.fromSnapshot),
          },
          builder: (context, params) => EditUserWidget(
            user: params.getParam(
              'user',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: EmpresasAutorizadasWidget.routeName,
          path: EmpresasAutorizadasWidget.routePath,
          requireAuth: true,
          builder: (context, params) => EmpresasAutorizadasWidget(),
        ),
        FFRoute(
          name: ResourceWidget.routeName,
          path: ResourceWidget.routePath,
          builder: (context, params) => ResourceWidget(),
        ),
        FFRoute(
          name: PoliticaWidget.routeName,
          path: PoliticaWidget.routePath,
          builder: (context, params) => PoliticaWidget(),
        ),
        FFRoute(
            name: RiscosErgonomicosListPageWidget.routeName,
            path: RiscosErgonomicosListPageWidget.routePath,
            requireAuth: true,
            builder: (context, params) => NavBarPage(
                  initialPage: '',
                  page: RiscosErgonomicosListPageWidget(),
                )),
        FFRoute(
          name: RiscoErgonomicoFormPageWidget.routeName,
          path: RiscoErgonomicoFormPageWidget.routePath,
          requireAuth: true,
          builder: (context, params) => RiscoErgonomicoFormPageWidget(
            docRiscoErgonomico: params.getParam<AmbientesRiscosRow>(
              'docRiscoErgonomico',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: WorkGroupsListPageWidget.routeName,
          path: WorkGroupsListPageWidget.routePath,
          requireAuth: true,
          builder: (context, params) => WorkGroupsListPageWidget(),
        ),
        FFRoute(
          name: WorkGroupsFormPageWidget.routeName,
          path: WorkGroupsFormPageWidget.routePath,
          requireAuth: true,
          builder: (context, params) => WorkGroupsFormPageWidget(),
        ),
        FFRoute(
          name: AmbientesListPageDESATIVADOWidget.routeName,
          path: AmbientesListPageDESATIVADOWidget.routePath,
          requireAuth: true,
          builder: (context, params) => AmbientesListPageDESATIVADOWidget(),
        ),
        FFRoute(
          name: AmbienteFormPageWidget.routeName,
          path: AmbienteFormPageWidget.routePath,
          requireAuth: true,
          builder: (context, params) => AmbienteFormPageWidget(
            docAmbiente: params.getParam<AmbientesRow>(
              'docAmbiente',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: InitializeWidget.routeName,
          path: InitializeWidget.routePath,
          requireAuth: true,
          builder: (context, params) => InitializeWidget(
            dataTimeStamp: params.getParam(
              'dataTimeStamp',
              ParamType.DateTime,
            ),
          ),
        ),
        FFRoute(
          name: UsuarioDashboardWidget.routeName,
          path: UsuarioDashboardWidget.routePath,
          requireAuth: true,
          builder: (context, params) => UsuarioDashboardWidget(),
        ),
        FFRoute(
          name: PlanoListPageWidget.routeName,
          path: PlanoListPageWidget.routePath,
          requireAuth: true,
          builder: (context, params) => PlanoListPageWidget(),
        ),
        FFRoute(
          name: PlanoFormPageWidget.routeName,
          path: PlanoFormPageWidget.routePath,
          requireAuth: true,
          builder: (context, params) => PlanoFormPageWidget(
            docPlano: params.getParam<PlanosRow>(
              'docPlano',
              ParamType.SupabaseRow,
            ),
            lastOrder: params.getParam(
              'lastOrder',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: PagamentoFormPageWidget.routeName,
          path: PagamentoFormPageWidget.routePath,
          requireAuth: true,
          builder: (context, params) => PagamentoFormPageWidget(
            docPlano: params.getParam<PlanosRow>(
              'docPlano',
              ParamType.SupabaseRow,
            ),
            periodicidade: params.getParam(
              'periodicidade',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: PrivacidadeViewPageWidget.routeName,
          path: PrivacidadeViewPageWidget.routePath,
          requireAuth: true,
          builder: (context, params) => PrivacidadeViewPageWidget(),
        ),
        FFRoute(
          name: PagamentoViewPageWidget.routeName,
          path: PagamentoViewPageWidget.routePath,
          requireAuth: true,
          builder: (context, params) => PagamentoViewPageWidget(
            docPagamanto: params.getParam<AmbientesPagamentosRow>(
              'docPagamanto',
              ParamType.SupabaseRow,
            ),
            ambienteNovo: params.getParam(
              'ambienteNovo',
              ParamType.bool,
            ),
          ),
        ),
        FFRoute(
            name: AmbienteDashboardWidget.routeName,
            path: AmbienteDashboardWidget.routePath,
            requireAuth: true,
            builder: (context, params) => params.isEmpty
                ? NavBarPage(initialPage: 'Ambiente_Dashboard')
                : NavBarPage(
                    initialPage: 'Ambiente_Dashboard',
                    page: AmbienteDashboardWidget(
                      forcShowPage: params.getParam(
                        'forcShowPage',
                        ParamType.bool,
                      ),
                      timeStamp: params.getParam(
                        'timeStamp',
                        ParamType.DateTime,
                      ),
                    ),
                  )),
        FFRoute(
          name: MelhoriasFormPageWidget.routeName,
          path: MelhoriasFormPageWidget.routePath,
          requireAuth: true,
          builder: (context, params) => MelhoriasFormPageWidget(
            docMelhorias: params.getParam<AmbientesMelhoriasRow>(
              'docMelhorias',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
            name: MelhoriasListPageWidget.routeName,
            path: MelhoriasListPageWidget.routePath,
            requireAuth: true,
            builder: (context, params) => NavBarPage(
                  initialPage: '',
                  page: MelhoriasListPageWidget(),
                )),
        FFRoute(
          name: EmpresasListPageWidget.routeName,
          path: EmpresasListPageWidget.routePath,
          requireAuth: true,
          builder: (context, params) => params.isEmpty
              ? NavBarPage(initialPage: 'EmpresasListPage')
              : EmpresasListPageWidget(),
        ),
        FFRoute(
          name: EmpresaFormPageWidget.routeName,
          path: EmpresaFormPageWidget.routePath,
          requireAuth: true,
          builder: (context, params) => EmpresaFormPageWidget(
            docEmpresa: params.getParam<EmpresasRow>(
              'docEmpresa',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
            name: EmpresaViewPageWidget.routeName,
            path: EmpresaViewPageWidget.routePath,
            requireAuth: true,
            builder: (context, params) => NavBarPage(
                  initialPage: '',
                  page: EmpresaViewPageWidget(
                    docEmpresa: params.getParam<EmpresasRow>(
                      'docEmpresa',
                      ParamType.SupabaseRow,
                    ),
                    pageIndex: params.getParam(
                      'pageIndex',
                      ParamType.int,
                    ),
                  ),
                )),
        FFRoute(
          name: EmpresaGHEFormPageWidget.routeName,
          path: EmpresaGHEFormPageWidget.routePath,
          requireAuth: true,
          builder: (context, params) => EmpresaGHEFormPageWidget(
            docGrupoHomogenio: params.getParam<EmpresasGheRow>(
              'docGrupoHomogenio',
              ParamType.SupabaseRow,
            ),
            docEmpresa: params.getParam<EmpresasRow>(
              'docEmpresa',
              ParamType.SupabaseRow,
            ),
            docAEP: params.getParam<EmpresasAepRow>(
              'docAEP',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: SuporteWidget.routeName,
          path: SuporteWidget.routePath,
          builder: (context, params) => SuporteWidget(),
        ),
        FFRoute(
          name: AvaliadoresFormPageWidget.routeName,
          path: AvaliadoresFormPageWidget.routePath,
          requireAuth: true,
          builder: (context, params) => AvaliadoresFormPageWidget(
            docAvaliador: params.getParam<AmbientesAutorizadosRow>(
              'docAvaliador',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
            name: AvaliadoresViewPageWidget.routeName,
            path: AvaliadoresViewPageWidget.routePath,
            requireAuth: true,
            builder: (context, params) => NavBarPage(
                  initialPage: '',
                  page: AvaliadoresViewPageWidget(
                    docAvaliador: params.getParam<AmbientesAutorizadosRow>(
                      'docAvaliador',
                      ParamType.SupabaseRow,
                    ),
                  ),
                )),
        FFRoute(
          name: EmpresaAEPFormPageWidget.routeName,
          path: EmpresaAEPFormPageWidget.routePath,
          requireAuth: true,
          builder: (context, params) => EmpresaAEPFormPageWidget(
            docAEP: params.getParam<EmpresasAepRow>(
              'docAEP',
              ParamType.SupabaseRow,
            ),
            docEmpresa: params.getParam<EmpresasRow>(
              'docEmpresa',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: EmpresaAEPViewPageWidget.routeName,
          path: EmpresaAEPViewPageWidget.routePath,
          requireAuth: true,
          builder: (context, params) => EmpresaAEPViewPageWidget(
            docAEP: params.getParam<EmpresasAepRow>(
              'docAEP',
              ParamType.SupabaseRow,
            ),
            docEmpresa: params.getParam<EmpresasRow>(
              'docEmpresa',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: EmpresaRiscoFormPageWidget.routeName,
          path: EmpresaRiscoFormPageWidget.routePath,
          requireAuth: true,
          builder: (context, params) => EmpresaRiscoFormPageWidget(
            docGHE: params.getParam<EmpresasGheRow>(
              'docGHE',
              ParamType.SupabaseRow,
            ),
            docAEP: params.getParam<EmpresasAepRow>(
              'docAEP',
              ParamType.SupabaseRow,
            ),
            docEmpresa: params.getParam<EmpresasRow>(
              'docEmpresa',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: EmpresaRiscoRespondendoPageWidget.routeName,
          path: EmpresaRiscoRespondendoPageWidget.routePath,
          requireAuth: true,
          builder: (context, params) => EmpresaRiscoRespondendoPageWidget(
            docGHE: params.getParam<EmpresasGheRow>(
              'docGHE',
              ParamType.SupabaseRow,
            ),
            docAEP: params.getParam<EmpresasAepRow>(
              'docAEP',
              ParamType.SupabaseRow,
            ),
            docEmpresa: params.getParam<EmpresasRow>(
              'docEmpresa',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: EmpresaRiscoResultadoFinalPageWidget.routeName,
          path: EmpresaRiscoResultadoFinalPageWidget.routePath,
          requireAuth: true,
          builder: (context, params) => EmpresaRiscoResultadoFinalPageWidget(
            docEmpresa: params.getParam<EmpresasRow>(
              'docEmpresa',
              ParamType.SupabaseRow,
            ),
            docGHE: params.getParam<EmpresasGheRow>(
              'docGHE',
              ParamType.SupabaseRow,
            ),
            docAEP: params.getParam<EmpresasAepRow>(
              'docAEP',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: Teste2Widget.routeName,
          path: Teste2Widget.routePath,
          builder: (context, params) => Teste2Widget(),
        ),
        FFRoute(
          name: LogoutWidget.routeName,
          path: LogoutWidget.routePath,
          builder: (context, params) => LogoutWidget(),
        ),
        FFRoute(
          name: RelatorioAEPPageWidget.routeName,
          path: RelatorioAEPPageWidget.routePath,
          requireAuth: true,
          builder: (context, params) => RelatorioAEPPageWidget(
            docEmpresa: params.getParam<EmpresasRow>(
              'docEmpresa',
              ParamType.SupabaseRow,
            ),
            docAEP: params.getParam<EmpresasAepRow>(
              'docAEP',
              ParamType.SupabaseRow,
            ),
            docsGHE: params.getParam<EmpresasGheRow>(
              'docsGHE',
              ParamType.SupabaseRow,
              isList: true,
            ),
            docsRiscos: params.getParam<EmpresasGheRiscosRow>(
              'docsRiscos',
              ParamType.SupabaseRow,
              isList: true,
            ),
            docsMelhorias: params.getParam<EmpresasGheRiscosMelhoriasRow>(
              'docsMelhorias',
              ParamType.SupabaseRow,
              isList: true,
            ),
          ),
        ),
        FFRoute(
          name: EmpresaGHEItem2Widget.routeName,
          path: EmpresaGHEItem2Widget.routePath,
          builder: (context, params) => EmpresaGHEItem2Widget(),
        ),
        FFRoute(
            name: TemplatesListPageWidget.routeName,
            path: TemplatesListPageWidget.routePath,
            requireAuth: true,
            builder: (context, params) => NavBarPage(
                  initialPage: '',
                  page: TemplatesListPageWidget(),
                )),
        FFRoute(
          name: TemplateFormPageWidget.routeName,
          path: TemplateFormPageWidget.routePath,
          requireAuth: true,
          builder: (context, params) => TemplateFormPageWidget(
            docTemplate: params.getParam<AmbientesTemplatesRow>(
              'docTemplate',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: TemplateBlocoFormPageWidget.routeName,
          path: TemplateBlocoFormPageWidget.routePath,
          requireAuth: true,
          builder: (context, params) => TemplateBlocoFormPageWidget(
            docTemplateBloco: params.getParam<AmbientesTemplatesBlocosRow>(
              'docTemplateBloco',
              ParamType.SupabaseRow,
            ),
            docTemplate: params.getParam<AmbientesTemplatesRow>(
              'docTemplate',
              ParamType.SupabaseRow,
            ),
            posicaoConteudo: params.getParam(
              'posicaoConteudo',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: TemplateBlocosListPageWidget.routeName,
          path: TemplateBlocosListPageWidget.routePath,
          requireAuth: true,
          builder: (context, params) => TemplateBlocosListPageWidget(
            docTemplate: params.getParam<AmbientesTemplatesRow>(
              'docTemplate',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: AnalisesListPageWidget.routeName,
          path: AnalisesListPageWidget.routePath,
          requireAuth: true,
          builder: (context, params) => params.isEmpty
              ? NavBarPage(initialPage: 'AnalisesListPage')
              : AnalisesListPageWidget(),
        ),
        FFRoute(
          name: AmbienteSelectedWidget.routeName,
          path: AmbienteSelectedWidget.routePath,
          requireAuth: true,
          builder: (context, params) => AmbienteSelectedWidget(),
        ),
        FFRoute(
          name: EquipesListPageWidget.routeName,
          path: EquipesListPageWidget.routePath,
          requireAuth: true,
          builder: (context, params) => params.isEmpty
              ? NavBarPage(initialPage: 'Equipes_ListPage')
              : EquipesListPageWidget(),
        ),
        FFRoute(
          name: UsuaroProfileWidget.routeName,
          path: UsuaroProfileWidget.routePath,
          requireAuth: true,
          builder: (context, params) => params.isEmpty
              ? NavBarPage(initialPage: 'UsuaroProfile')
              : UsuaroProfileWidget(),
        ),
        FFRoute(
          name: UsuarioEmptyWidget.routeName,
          path: UsuarioEmptyWidget.routePath,
          builder: (context, params) => UsuarioEmptyWidget(),
        ),
        FFRoute(
          name: UsuarioEditarWidget.routeName,
          path: UsuarioEditarWidget.routePath,
          requireAuth: true,
          builder: (context, params) => UsuarioEditarWidget(),
        ),
        FFRoute(
          name: AmbienteDesativadoWidget.routeName,
          path: AmbienteDesativadoWidget.routePath,
          requireAuth: true,
          builder: (context, params) => AmbienteDesativadoWidget(),
        )
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void goNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : goNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void pushNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : pushNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension GoRouterExtensions on GoRouter {
  AppStateNotifier get appState => AppStateNotifier.instance;
  void prepareAuthEvent([bool ignoreRedirect = false]) =>
      appState.hasRedirect() && !ignoreRedirect
          ? null
          : appState.updateNotifyOnAuthChange(false);
  bool shouldRedirect(bool ignoreRedirect) =>
      !ignoreRedirect && appState.hasRedirect();
  void clearRedirectLocation() => appState.clearRedirectLocation();
  void setRedirectLocationIfUnset(String location) =>
      appState.updateNotifyOnAuthChange(false);
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
    List<String>? collectionNamePath,
    StructBuilder<T>? structBuilder,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
      collectionNamePath: collectionNamePath,
      structBuilder: structBuilder,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        redirect: (context, state) {
          if (appStateNotifier.shouldRedirect) {
            final redirectLocation = appStateNotifier.getRedirectLocation();
            appStateNotifier.clearRedirectLocation();
            return redirectLocation;
          }

          if (requireAuth && !appStateNotifier.loggedIn) {
            appStateNotifier.setRedirectLocationIfUnset(state.uri.toString());
            return '/authLogin';
          }
          return null;
        },
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = appStateNotifier.loading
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
              : PushNotificationsHandler(child: page);

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(key: state.pageKey, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
