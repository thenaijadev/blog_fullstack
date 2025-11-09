import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import '../../bloc/auth/auth_bloc.dart';
import '../../bloc/auth/auth_event.dart';
import '../../bloc/auth/auth_state.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/auth_header.dart';
import '../../widgets/form_spacer.dart';

class EmailVerificationPage extends HookWidget {
  final String email;

  const EmailVerificationPage({
    super.key,
    required this.email,
  });

  @override
  Widget build(BuildContext context) {
    final codeController = useTextEditingController();
    final formKey = useMemoized(() => GlobalKey<FormState>());

    return Scaffold(
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
                behavior: SnackBarBehavior.floating,
              ),
            );
          } else if (state is Authenticated) {
            // Navigation will be handled by main.dart BlocBuilder
          }
        },
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 500),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AuthHeader(
                      title: 'Verify Your Email',
                      subtitle: 'Enter the 6-digit code sent to\n$email',
                      icon: Icons.email_outlined,
                    ),
                    BlocBuilder<AuthBloc, AuthState>(
                      builder: (context, state) {
                        final isLoading = state is AuthLoading;

                        void submit() {
                          if (formKey.currentState!.validate()) {
                            context.read<AuthBloc>().add(
                                  VerifyEmailRequested(
                                    code: codeController.text.trim(),
                                    email: email,
                                  ),
                                );
                          }
                        }

                        return Form(
                          key: formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              CustomTextField(
                                labelText: 'Verification Code',
                                hintText: 'Enter 6-digit code',
                                type: TextFieldType.text,
                                controller: codeController,
                                enabled: !isLoading,
                                textInputAction: TextInputAction.done,
                                onSubmitted: submit,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter verification code';
                                  }
                                  if (value.length != 6) {
                                    return 'Code must be 6 digits';
                                  }
                                  return null;
                                },
                              ),
                              const FormSpacer(height: 32),
                              CustomButton(
                                text: 'Verify Email',
                                onPressed: submit,
                                isLoading: isLoading,
                              ),
                              const FormSpacer(height: 16),
                              TextButton(
                                onPressed: isLoading
                                    ? null
                                    : () {
                                        context.read<AuthBloc>().add(
                                              ResendVerificationRequested(
                                                email: email,
                                              ),
                                            );
                                      },
                                child: const Text('Resend Code'),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

