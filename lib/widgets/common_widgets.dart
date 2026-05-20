import 'package:flutter/material.dart';
import '../main.dart';

class AppHeader extends StatelessWidget {
  final String titulo;
  final String? subtitulo;
  final IconData icono;

  const AppHeader({super.key, required this.titulo, this.subtitulo, required this.icono});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 24),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppTheme.primary, AppTheme.primaryLight],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: Column(
        children: [
          Icon(icono, color: AppTheme.accent, size: 40),
          const SizedBox(height: 8),
          Text(titulo, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold, fontFamily: 'Georgia')),
          if (subtitulo != null) ...[
            const SizedBox(height: 4),
            Text(subtitulo!, style: TextStyle(color: Colors.white.withOpacity(0.75), fontSize: 13)),
          ],
        ],
      ),
    );
  }
}

class SectionDivider extends StatelessWidget {
  final String label;
  const SectionDivider({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Divider(color: AppTheme.primary.withOpacity(0.2))),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(label, style: const TextStyle(color: AppTheme.textLight, fontSize: 12, fontWeight: FontWeight.w600, letterSpacing: 1.2)),
        ),
        Expanded(child: Divider(color: AppTheme.primary.withOpacity(0.2))),
      ],
    );
  }
}
