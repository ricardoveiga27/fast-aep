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

import 'package:shared_preferences/shared_preferences.dart';

import 'index.dart'; // Imports other custom actions

import '/initialize/initialize_widget.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '/auth/firebase_auth/auth_util.dart';
import 'package:go_router/go_router.dart';

// Supabase
import 'package:supabase_flutter/supabase_flutter.dart';

/// Se [isSignUp] é true => cria conta no Firebase.
/// Se [isSignUp] é false => faz login no Firebase.
///
/// Se [signSupabase] é true => faz a mesma operação no Supabase:
///   - signUp => cria conta, enviando 'uid' do Firebase e 'display_name'
///   - signIn => faz signInWithPassword
///
/// Em caso de signUp no Supabase, se der certo, salva o 'uid_supabase' no Firestore.
/// Se falhar no Supabase, mas já criou/logou no Firebase, consideramos sucesso parcial.
///
/// Retorna [UsersRecord?] (registro do Firestore do usuário) ou [null] se falhou
/// completamente.
///
/// Parâmetros principais:
/// - [email], [password], [confirmPassword]: credenciais
/// - [isSignUp]: se true = criar conta no Firebase, senão login
/// - [signSupabase]: se true, também faz signUp ou signIn no Supabase
/// - [displayName]: se [isSignUp], salva no Firestore e manda para o Supabase
/// - [redirectAutomatic]: se true, chama goNamedAuth(InitializeWidget.routeName)
///
/// [onShowError] é callback para mostrar mensagens de erro.
Future<UsersRecord?> createAccountBothSystems(
    BuildContext context,
    String email,
    String password,
    String? confirmPassword,
    bool isSignUp,
    bool signSupabase,
    bool redirectAutomatic,
    String? displayName,
    Future Function(String? mensagem)? onShowError) async {
  try {
    // 1) Garante que o GoRouter está pronto (padrão FlutterFlow).
    GoRouter.of(context).prepareAuthEvent();

    // 2) Se for signUp e tivermos confirmPassword, checar se coincidem.
    if (isSignUp && confirmPassword != null && password != confirmPassword) {
      await onShowError?.call('As senhas não coincidem!');
      return null;
    }

    // --------------------------------------
    // 3) Criar ou logar no Firebase
    // --------------------------------------
    UserCredential userCredential;
    if (isSignUp) {
      // Cria conta no Firebase
      userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
    } else {
      // Login no Firebase
      userCredential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);
    }

    final user = userCredential.user;
    if (user == null) {
      await onShowError?.call('Não foi possível obter o User do Firebase.');
      return null;
    }

    // Se for signUp, cria doc no Firestore se não existir + salva displayName
    if (isSignUp) {
      // Cria o documento no Firestore (caso não exista)
      await maybeCreateUser(user);

      // Se houver displayName, salva no Firestore
      if (displayName != null && displayName.isNotEmpty) {
        await UsersRecord.collection.doc(user.uid).update({
          'displayName': displayName,
        });
      }
    }

    // Lê o registro do Firestore, para retornar no final
    var userRecord = await UsersRecord.collection.doc(user.uid).get().then(
          (s) => s.exists ? UsersRecord.fromSnapshot(s) : null,
        );

    // -------------------------------------------------------------------
    // 4) Se signSupabase == true, faz a mesma operação no Supabase
    // -------------------------------------------------------------------
    if (signSupabase) {
      final supabaseClient = Supabase.instance.client;
      try {
        if (isSignUp) {
          // SignUp no Supabase
          final signUpResponse = await supabaseClient.auth.signUp(
            email: email,
            // Se quiser a mesma senha do Firebase, substitua generateMd5(...) por "password".
            password: generateMd5(email, 'ricardo'),
            data: {
              // Envia UID do Firebase e displayName para o Supabase
              'uid': user.uid,
              'display_name': displayName ?? '',
            },
          );

          if (signUpResponse.user == null) {
            // Falha no Supabase
            await onShowError?.call(
              'Usuário não criado no Supabase (user == null). Verifique configurações.',
            );
            return null; // Falha total? Ou parcial? Aqui escolhemos falha total.
          }

          // Se deu certo, salva no Firestore o user.id do Supabase
          await UsersRecord.collection.doc(user.uid).update({
            'usuario_id': signUpResponse.user!.id,
          });

          // Se session == null, pode indicar email não confirmado
          if (signUpResponse.session == null) {
            await onShowError?.call(
              'Conta criada no Supabase, mas session retornou nula (confirme o e-mail?).',
            );
            // Não retornamos nulo; consideramos sucesso parcial
          }
        } else {
          // Login no Supabase
          final signInResponse = await supabaseClient.auth.signInWithPassword(
            email: email,
            // Novamente, se quiser a mesma senha do Firebase, use password
            password: generateMd5(email, 'ricardo'),
          );

          if (signInResponse.user == null) {
            // Falha no Supabase (usuário não existe ou senha incorreta)
            await onShowError?.call(
              'Falha ao logar no Supabase (user == null). Verifique se o usuário existe.',
            );
            // Se o Firebase está logado, retornamos o userRecord (sucesso parcial)
            return userRecord;
          }

          // Se deu certo, session deve estar != null
          if (signInResponse.session == null) {
            await onShowError?.call(
              'Logou no Supabase, mas session é nula (verifique configuração).',
            );
          } else {
            final prefs = await SharedPreferences.getInstance();
            await prefs.setString(
                'refresh_token', signInResponse.session!.refreshToken ?? "");
            print("Usuário logado! Refresh Token salvo.");
          }

          try {
            final refreshedSession =
                await Supabase.instance.client.auth.refreshSession();
            print("Novo token: ${refreshedSession.session?.accessToken}");
          } catch (e) {
            print("Erro ao atualizar sessão: $e");
          }

          // Podem querer salvar uid_supabase caso não exista.
          // Precisamos do signInResponse.user!.id. Se quiser atualizar Firestore:
          await UsersRecord.collection.doc(user.uid).update({
            'uid_supabase': signInResponse.user!.id,
          });
        }
      } on AuthException catch (e) {
        // Erro “esperado” do Supabase (ex.: email já usado, user não encontrado, etc.)
        // Se o Firebase já criou/logou, é sucesso parcial
        if (FirebaseAuth.instance.currentUser != null) {
          await onShowError?.call(
            isSignUp
                ? 'Criou conta no Firebase, mas falhou criar no Supabase: ${e.message}'
                : 'Logou no Firebase, mas falhou logar no Supabase: ${e.message}',
          );
          return userRecord;
        } else {
          // Falhou em tudo
          await onShowError?.call('Erro no Supabase: ${e.message}');
          return null;
        }
      } catch (e) {
        // Erro inesperado
        if (FirebaseAuth.instance.currentUser != null) {
          await onShowError?.call(
            isSignUp
                ? 'Erro inesperado no SignUp do Supabase: $e'
                : 'Erro inesperado no Login do Supabase: $e',
          );
          return userRecord; // parcial
        } else {
          await onShowError?.call('Erro inesperado: $e');
          return null;
        }
      }
    }

    // ---------------------------------------
    // 5) Redirecionar se for o caso
    // ---------------------------------------
    if (redirectAutomatic && context.mounted) {
      context.goNamedAuth(InitializeWidget.routeName, context.mounted);
    }

    // 6) Retorna o UserRecord do Firestore
    return userRecord;
  } on FirebaseAuthException catch (e) {
    // Erros do Firebase
    final errorMsg = switch (e.code) {
      'email-already-in-use' => 'O e-mail já está em uso por outra conta.',
      'invalid-email' => 'O e-mail fornecido é inválido.',
      'weak-password' => 'A senha fornecida é muito fraca.',
      'wrong-password' => 'A senha está incorreta. Tente novamente.',
      'user-not-found' => 'Nenhum usuário encontrado com este e-mail.',
      'user-disabled' => 'A conta do usuário foi desativada.',
      'too-many-requests' => 'Muitas tentativas de login. Tente mais tarde.',
      'operation-not-allowed' =>
        'O login com e-mail e senha está desativado no Firebase.',
      'invalid-credential' => 'As credenciais fornecidas são inválidas.',
      'account-exists-with-different-credential' =>
        'Conta já existe com credenciais diferentes para este e-mail.',
      'invalid-verification-code' => 'O código de verificação é inválido.',
      'invalid-verification-id' => 'O ID de verificação é inválido.',
      _ => 'Erro do Firebase: ${e.message}',
    };

    await onShowError?.call(errorMsg);
    return null;
  } catch (e) {
    // Erro inesperado
    await onShowError?.call('Erro inesperado: $e');
    return null;
  }
}
