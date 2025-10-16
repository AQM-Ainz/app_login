// lib/src/features/auth/presentation/screens/login_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../application/login_cubit.dart';
import '../../application/login_state.dart';

/// La pantalla principal que proporciona el LoginCubit al árbol de widgets.
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Login'),
          actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert))],
        ),
        body: const SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: LoginForm(),
        ),
      ),
    );
  }
}

/// El widget del formulario, que gestiona su propio estado interno.
class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  
  // Controladores y nodos de foco para gestionar los campos de texto.
  final _emailController = TextEditingController(text: 'test@javerage.com');
  final _passwordController = TextEditingController(text: 'Secret0');
  final _passwordFocusNode = FocusNode();

  // Estado local para la visibilidad de la contraseña.
  bool _isPasswordObscured = true;

  // Es crucial limpiar los controladores y nodos de foco para evitar fugas de memoria.
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // BlocListener es perfecto para manejar "efectos secundarios" que no
    // reconstruyen la UI, como mostrar SnackBars o navegar a otra pantalla.
    return BlocListener<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state.status == LoginStatus.success) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              const SnackBar(
                content: Text('Login Successful!'),
                backgroundColor: Colors.green,
              ),
            );
        } else if (state.status == LoginStatus.error) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(state.errorMessage ?? 'An unknown error occurred'),
                backgroundColor: Theme.of(context).colorScheme.error,
              ),
            );
        }
      },
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              SizedBox(
                height: 150,
                child: Image.asset('assets/images/privado.png'),
              ),
              const SizedBox(height: 48),

              // --- Componentes de la UI ---
              _EmailInputField(
                controller: _emailController,
                onFieldSubmitted: (_) => FocusScope.of(context).requestFocus(_passwordFocusNode),
              ),
              const SizedBox(height: 24),
              _PasswordInputField(
                controller: _passwordController,
                focusNode: _passwordFocusNode,
                isObscured: _isPasswordObscured,
                onToggleVisibility: () => setState(() => _isPasswordObscured = !_isPasswordObscured),
              ),
              const SizedBox(height: 16),
              const _RememberMeCheckbox(),
              const SizedBox(height: 24),
              _LoginButton(
                formKey: _formKey,
                emailController: _emailController,
                passwordController: _passwordController,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- WIDGETS COMPONENTIZADOS PARA MAYOR LEGIBILIDAD ---

class _EmailInputField extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onFieldSubmitted;

  const _EmailInputField({required this.controller, required this.onFieldSubmitted});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: const InputDecoration(labelText: 'Email Address'),
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.next,
      onFieldSubmitted: onFieldSubmitted,
      validator: (value) {
        final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
        if (value == null || !emailRegex.hasMatch(value)) {
          return 'Please enter a valid email address';
        }
        return null;
      },
    );
  }
}

class _PasswordInputField extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final bool isObscured;
  final VoidCallback onToggleVisibility;

  const _PasswordInputField({
    required this.controller,
    required this.focusNode,
    required this.isObscured,
    required this.onToggleVisibility,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      focusNode: focusNode,
      obscureText: isObscured,
      decoration: InputDecoration(
        labelText: 'Password',
        suffixIcon: IconButton(
          icon: Icon(isObscured ? Icons.visibility_off_outlined : Icons.visibility_outlined),
          onPressed: onToggleVisibility,
        ),
      ),
      validator: (value) {
        if (value == null || value.length < 6) return 'Password must be at least 6 characters';
        if (!value.contains(RegExp(r'[A-Z]'))) return 'Must contain an uppercase letter';
        if (!value.contains(RegExp(r'[0-9]'))) return 'Must contain a number';
        return null;
      },
    );
  }
}

class _RememberMeCheckbox extends StatelessWidget {
  const _RememberMeCheckbox();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginCubit, LoginState>(
      buildWhen: (prev, curr) => prev.isRememberMeChecked != curr.isRememberMeChecked,
      builder: (context, state) {
        return Row(
          children: [
            Checkbox(
              value: state.isRememberMeChecked,
              onChanged: (newValue) => context.read<LoginCubit>().toggleRememberMe(newValue ?? false),
            ),
            const Text('Remember Me'),
          ],
        );
      },
    );
  }
}

class _LoginButton extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final TextEditingController passwordController;

  const _LoginButton({
    required this.formKey,
    required this.emailController,
    required this.passwordController,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginCubit, LoginState>(
      buildWhen: (prev, curr) => prev.status != curr.status,
      builder: (context, state) {
        final isLoading = state.status == LoginStatus.loading;
        return ElevatedButton(
          onPressed: isLoading
              ? null
              : () {
                  if (formKey.currentState?.validate() ?? false) {
                    context.read<LoginCubit>().login(
                          emailController.text,
                          passwordController.text,
                        );
                  }
                },
          child: isLoading
              ? const SizedBox.square(dimension: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 3))
              : const Text('Login'),
        );
      },
    );
  }
}