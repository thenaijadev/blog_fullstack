import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import '../../bloc/auth/auth_bloc.dart';
import '../../bloc/auth/auth_event.dart';
import '../../bloc/auth/auth_state.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/form_spacer.dart';

class LoginForm extends HookWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    final formKey = useMemoized(() => GlobalKey<FormState>());
    final emailController = useTextEditingController();
    final passwordController = useTextEditingController();

    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        final isLoading = state is AuthLoading;

        void submit() {
          if (formKey.currentState!.validate()) {
            context.read<AuthBloc>().add(
                  SignInRequested(
                    email: emailController.text.trim(),
                    password: passwordController.text,
                  ),
                );
          }
        }

        return Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Email Field
              CustomTextField(
                labelText: 'Email',
                hintText: 'Enter your email',
                type: TextFieldType.email,
                controller: emailController,
                enabled: !isLoading,
                showClearButton: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your email';
                  }
                  if (!value.contains('@')) {
                    return 'Please enter a valid email';
                  }
                  return null;
                },
              ),
              const FormSpacer(),
              // Password Field
              CustomTextField(
                labelText: 'Password',
                hintText: 'Enter your password',
                type: TextFieldType.password,
                controller: passwordController,
                enabled: !isLoading,
                textInputAction: TextInputAction.done,
                onSubmitted: submit,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your password';
                  }
                  if (value.length < 6) {
                    return 'Password must be at least 6 characters';
                  }
                  return null;
                },
              ),
              const FormSpacer(height: 32),
              // Submit Button
              CustomButton(
                text: 'Sign In',
                onPressed: submit,
                isLoading: isLoading,
              ),
            ],
          ),
        );
      },
    );
  }
}
