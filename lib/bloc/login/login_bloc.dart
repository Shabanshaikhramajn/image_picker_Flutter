import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'login_event.dart';
import 'login_state.dart';
import 'dart:convert';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(const LoginState()) {
    on<EmailFetch>(_onEmailFetch);
    on<PassFetch>(_onPassFetch);
    on<LoginHit>(_onLoginHit);
  }

  void _onEmailFetch(EmailFetch event, Emitter<LoginState> emit) {
    emit(state.copyWith(email: event.email));
  }

  void _onPassFetch(PassFetch event, Emitter<LoginState> emit) {
    emit(state.copyWith(password: event.password));
  }

  void _onLoginHit(LoginHit event, Emitter<LoginState> emit) async {
    emit(state.copyWith(loginStatus: LoginStatus.loading));

    final data = {
      "email": event.email,
      "password": event.password,
    };

    try {
      final response = await http.post(
        Uri.parse('https://reqres.in/api/login'),
        body: data,
      );

      if (response.statusCode == 200) {
        final result = jsonDecode(response.body);
        print('✅ Login Success: ${result['token']}');

        emit(state.copyWith(loginStatus: LoginStatus.success));
      } else {
        print('❌ Login Failed: ${response.body}');
        emit(state.copyWith(loginStatus: LoginStatus.failure));
      }
    } catch (e) {
      print('⚠️ Exception: $e');
      emit(state.copyWith(loginStatus: LoginStatus.failure));
    }
  }
}
