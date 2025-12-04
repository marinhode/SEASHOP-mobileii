import 'package:flutter/material.dart';
import '../../core/design_system/app_colors.dart';
import '../../core/design_system/app_text_styles.dart';
import '../../core/design_system/app_spacing.dart';
import '../../core/widgets/settings_toggle_tile.dart';

class SettingsView extends StatefulWidget {
  final VoidCallback onLogout;

  const SettingsView({super.key, required this.onLogout});

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  bool _notificationsEnabled = true;
  bool _darkModeEnabled = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Configurações', style: TextStyle(color: AppColors.titleColor, fontWeight: FontWeight.w800, fontSize: 20)),
        backgroundColor: AppColors.surface,
        elevation: 1,
        iconTheme: const IconThemeData(color: AppColors.titleColor),
      ),
      body: ListView(
        children: [
          const SizedBox(height: AppSpacing.md),
          
          // Seção Conta
          _SectionHeader(title: 'Conta'),
          _SettingsTile(
            icon: Icons.person,
            title: 'Perfil',
            subtitle: 'Editar informações pessoais',
            onTap: () {},
          ),
          _SettingsTile(
            icon: Icons.lock,
            title: 'Alterar Senha',
            onTap: () {},
          ),
          
          const Divider(height: AppSpacing.lg),
          
          // Seção Preferências
          _SectionHeader(title: 'Preferências'),
          SettingsToggleTile(
            icon: Icons.notifications,
            title: 'Notificações',
            value: _notificationsEnabled,
            onChanged: (value) => setState(() => _notificationsEnabled = value),
          ),
          SettingsToggleTile(
            icon: Icons.dark_mode,
            title: 'Modo Escuro',
            value: _darkModeEnabled,
            onChanged: (value) => setState(() => _darkModeEnabled = value),
          ),
          _SettingsTile(
            icon: Icons.language,
            title: 'Idioma',
            subtitle: 'Português (Brasil)',
            onTap: () {},
          ),
          
          const Divider(height: AppSpacing.lg),
          
          // Seção Informações
          _SectionHeader(title: 'Informações'),
          _SettingsTile(
            icon: Icons.help,
            title: 'Ajuda e Suporte',
            onTap: () {},
          ),
          _SettingsTile(
            icon: Icons.privacy_tip,
            title: 'Política de Privacidade',
            onTap: () {},
          ),
          _SettingsTile(
            icon: Icons.description,
            title: 'Termos de Uso',
            onTap: () {},
          ),
          _SettingsTile(
            icon: Icons.info,
            title: 'Sobre',
            subtitle: 'Versão 1.0.0',
            onTap: () {},
          ),
          
          const Divider(height: AppSpacing.lg),
          
          // Logout
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: OutlinedButton.icon(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Sair'),
                    content: const Text('Deseja realmente sair da sua conta?'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Cancelar'),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                          widget.onLogout();
                        },
                        child: const Text(
                          'Sair',
                          style: TextStyle(color: AppColors.error),
                        ),
                      ),
                    ],
                  ),
                );
              },
              icon: const Icon(Icons.logout, color: AppColors.error),
              label: const Text(
                'Sair da Conta',
                style: TextStyle(color: AppColors.error),
              ),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.error),
                padding: const EdgeInsets.all(AppSpacing.md),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.md,
        AppSpacing.md,
        AppSpacing.sm,
      ),
      child: Text(
        title,
        style: AppTextStyles.body.copyWith(
          color: AppColors.primary,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback? onTap;

  const _SettingsTile({
    required this.icon,
    required this.title,
    this.subtitle,
    this.onTap,
    });
    @override
  Widget build(BuildContext context) {
  return ListTile(
    leading: Icon(icon, color: AppColors.primary),
    title: Text(title, style: AppTextStyles.body),
    subtitle: subtitle != null
    ? Text(subtitle!, style: AppTextStyles.caption): null,
    trailing: onTap != null ? const Icon(Icons.chevron_right) : null,
    onTap: onTap,
    );
  }
}