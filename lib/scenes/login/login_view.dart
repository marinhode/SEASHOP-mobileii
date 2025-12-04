import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/design_system/app_colors.dart';
import '../../core/design_system/app_text_styles.dart';
import '../../core/design_system/app_spacing.dart';
import 'login_viewmodel.dart';

class LoginView extends StatelessWidget {
  final VoidCallback onLoginSuccess;
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  LoginView({super.key, required this.onLoginSuccess});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => LoginViewModel(),
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Consumer<LoginViewModel>(
            builder: (context, viewModel, _) {
              if (viewModel.state == LoginState.success) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  onLoginSuccess();
                });
              }

              return Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.shopping_bag, 
                        size: 80, 
                        color: AppColors.primary
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Text('Sea Shop', style: AppTextStyles.h1),
                      const SizedBox(height: AppSpacing.xl),
                      
                      TextField(
                        controller: usernameController,
                        decoration: const InputDecoration(
                          labelText: 'Usuário',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      
                      TextField(
                        controller: passwordController,
                        obscureText: true,
                        decoration: const InputDecoration(
                          labelText: 'Senha',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      
                      if (viewModel.state == LoginState.loading)
                        const CircularProgressIndicator()
                      else
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                            ),
                            onPressed: () {
                              viewModel.login(
                                usernameController.text,
                                passwordController.text,
                              );
                            },
                            child: const Text('Entrar',
                              style: TextStyle(fontSize: 16, color: Colors.white)
                            ),
                          ),
                        ),
                      
                      if (viewModel.state == LoginState.error)
                        Padding(
                          padding: const EdgeInsets.only(top: AppSpacing.md),
                          child: Text(
                            viewModel.errorMessage ?? '',
                            style: const TextStyle(color: AppColors.error),
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}