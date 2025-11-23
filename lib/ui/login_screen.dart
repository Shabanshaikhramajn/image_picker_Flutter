import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_ipker/bloc/login/login_bloc.dart';
import 'package:image_ipker/bloc/login/login_event.dart';
import 'package:image_ipker/bloc/login/login_state.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late LoginBloc loginBloc;

  @override
  void initState() {
    loginBloc = LoginBloc();
    super.initState();
  }

  @override
  void dispose() {
    loginBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => loginBloc,
      child: Scaffold(
        appBar: AppBar(title: const Text('Login')),
        body: BlocBuilder<LoginBloc, LoginState>(
          builder: (context, state) {
            if (state.loginStatus == LoginStatus.loading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state.loginStatus == LoginStatus.failure) {
              return const Center(child: Text("Login failed. Try again."));
            }

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextField(
                    onChanged: (value) => context
                        .read<LoginBloc>()
                        .add(EmailFetch(email: value)),
                    decoration: const InputDecoration(labelText: 'Email'),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    onChanged: (value) => context
                        .read<LoginBloc>()
                        .add(PassFetch(password: value)),
                    obscureText: true,
                    decoration: const InputDecoration(labelText: 'Password'),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      final email = state.email ?? '';
                      final password = state.password ?? '';
                      context.read<LoginBloc>().add(
                            LoginHit(email: email, password: password),
                          );
                    },
                    child: const Text('Login'),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
