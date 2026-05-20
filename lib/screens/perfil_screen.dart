import 'package:flutter/material.dart';
import '../main.dart';
import '../widgets/common_widgets.dart';

class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('Mi Perfil'),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_rounded), onPressed: () => Navigator.pop(context)),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 24),
              decoration: const BoxDecoration(
                gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [AppTheme.primary, AppTheme.primaryLight]),
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(32), bottomRight: Radius.circular(32)),
              ),
              child: Column(children: [
                Container(
                  width: 90, height: 90,
                  decoration: BoxDecoration(color: AppTheme.accent, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 3)),
                  child: const Icon(Icons.person_rounded, color: Colors.white, size: 44),
                ),
                const SizedBox(height: 16),
                const Text('Administrador',
                  style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold, fontFamily: 'Georgia')),
                const SizedBox(height: 4),
                Text('admin@escuela.edu', style: TextStyle(color: Colors.white.withOpacity(0.75), fontSize: 13)),
              ]),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(children: [
                const SectionDivider(label: 'INFORMACIÓN PERSONAL'),
                const SizedBox(height: 16),
                _InfoField(icono: Icons.badge_outlined, label: 'Nombres', valor: 'Administrador'),
                const SizedBox(height: 12),
                _InfoField(icono: Icons.person_outline_rounded, label: 'Apellidos', valor: 'Del Sistema'),
                const SizedBox(height: 12),
                _InfoField(icono: Icons.photo_library_outlined, label: 'Foto', valor: 'Foto de perfil actual'),
                const SizedBox(height: 28),
                const SectionDivider(label: 'CUENTA'),
                const SizedBox(height: 16),
                _InfoField(icono: Icons.person_rounded, label: 'Usuario', valor: 'admin'),
                const SizedBox(height: 12),
                _InfoField(icono: Icons.school_rounded, label: 'Rol', valor: 'Administrador'),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Perfil actualizado'), backgroundColor: AppTheme.success)),
                    icon: const Icon(Icons.save_rounded),
                    label: const Text('Guardar Cambios'),
                  ),
                ),
                const SizedBox(height: 32),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoField extends StatelessWidget {
  final IconData icono;
  final String label, valor;
  const _InfoField({required this.icono, required this.label, required this.valor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFDDD5C8))),
      child: Row(children: [
        Icon(icono, color: AppTheme.primaryLight, size: 20),
        const SizedBox(width: 12),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: const TextStyle(color: AppTheme.textLight, fontSize: 11)),
          const SizedBox(height: 2),
          Text(valor, style: const TextStyle(color: AppTheme.textDark, fontSize: 15, fontWeight: FontWeight.w500)),
        ]),
      ]),
    );
  }
}
