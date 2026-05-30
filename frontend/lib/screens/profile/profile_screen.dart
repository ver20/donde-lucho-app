import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_theme.dart';
import '../../services/auth_service.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthService>().user;
    return Scaffold(
      appBar: AppBar(title: const Text('Mi Perfil')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          // Avatar
          Center(child: CircleAvatar(radius: 48, backgroundColor: AppTheme.primary, child: Text(user?.name.substring(0, 1).toUpperCase() ?? 'U', style: const TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold)))),
          const SizedBox(height: 16),
          Center(child: Text(user?.name ?? '', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
          Center(child: Text(user?.email ?? '', style: const TextStyle(color: AppTheme.textSecondary))),
          const SizedBox(height: 32),
          _MenuItem(icon: Icons.person_outline, label: 'Mis datos', onTap: () {}),
          _MenuItem(icon: Icons.location_on_outlined, label: 'Mis direcciones', onTap: () {}),
          _MenuItem(icon: Icons.payment_outlined, label: 'Métodos de pago', onTap: () {}),
          _MenuItem(icon: Icons.notifications_outlined, label: 'Notificaciones', onTap: () {}),
          _MenuItem(icon: Icons.help_outline, label: 'Ayuda', onTap: () {}),
          const Divider(),
          _MenuItem(icon: Icons.logout, label: 'Cerrar sesión', color: AppTheme.error,
            onTap: () => context.read<AuthService>().logout()),
        ],
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? color;
  const _MenuItem({required this.icon, required this.label, required this.onTap, this.color});
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: color ?? AppTheme.primary),
      title: Text(label, style: TextStyle(color: color ?? AppTheme.textPrimary)),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
