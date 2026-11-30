import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/auth/auth_bloc.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _email = TextEditingController();
  final _password = TextEditingController();

  void _submit({required bool signUp}) => context
      .read<AuthBloc>()
      .add(AuthSubmitted(_email.text.trim(), _password.text, signUp: signUp));

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AuthBloc>().state;
    return Scaffold(
      body: Center(
        child: SizedBox(
          width: 320,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(labelText: 'Email'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _password,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Password'),
              ),
              if (state case Unauthenticated(:final error?))
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(error, style: TextStyle(color: Theme.of(context).colorScheme.error)),
                ),
              const SizedBox(height: 16),
              if (state is AuthLoading)
                const CircularProgressIndicator()
              else
                Row(children: [
                  Expanded(child: FilledButton(onPressed: () => _submit(signUp: false), child: const Text('Login'))),
                  const SizedBox(width: 12),
                  Expanded(child: OutlinedButton(onPressed: () => _submit(signUp: true), child: const Text('Sign up'))),
                ]),
            ],
          ),
        ),
      ),
    );
  }
}