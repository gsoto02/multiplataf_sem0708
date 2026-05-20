import 'package:flutter/material.dart';
import '../main.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final opciones = [
      _MenuItem(icono: Icons.person_rounded, titulo: 'Mi Perfil', descripcion: 'Ver tu información', ruta: '/perfil', color: const Color(0xFF1B3A5C)),
      _MenuItem(icono: Icons.person_add_rounded, titulo: 'Registrar Alumno', descripcion: 'Añadir estudiante', ruta: '/registrar', color: const Color(0xFF2D7D52)),
      _MenuItem(icono: Icons.people_rounded, titulo: 'Listar Alumnos', descripcion: 'Ver estudiantes', ruta: '/listar', color: const Color(0xFFC9993A)),
      _MenuItem(icono: Icons.help_outline_rounded, titulo: 'Preguntas Frecuentes', descripcion: 'Ayuda y soporte', ruta: '/faq', color: const Color(0xFF6B4FA0)),
    ];

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('Menú Principal'),
        actions: [IconButton(icon: const Icon(Icons.logout_rounded), onPressed: () => _cerrarSesion(context))],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(24, 28, 24, 28),
            decoration: const BoxDecoration(
              gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [AppTheme.primary, AppTheme.primaryLight]),
              borderRadius: BorderRadius.only(bottomLeft: Radius.circular(28), bottomRight: Radius.circular(28)),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('¡Bienvenido, Admin!',
                style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold, fontFamily: 'Georgia')),
              const SizedBox(height: 4),
              Text('¿Qué deseas hacer hoy?', style: TextStyle(color: Colors.white.withOpacity(0.75), fontSize: 14)),
            ]),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, crossAxisSpacing: 16, mainAxisSpacing: 16, childAspectRatio: 1.05),
                itemCount: opciones.length,
                itemBuilder: (context, index) => _MenuCard(item: opciones[index]),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => _cerrarSesion(context),
                icon: const Icon(Icons.logout_rounded, color: AppTheme.error),
                label: const Text('Cerrar Sesión', style: TextStyle(color: AppTheme.error, fontWeight: FontWeight.w600)),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppTheme.error, width: 1.5),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _cerrarSesion(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Cerrar Sesión', style: TextStyle(fontFamily: 'Georgia')),
        content: const Text('¿Estás segura que deseas salir?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancelar')),
          ElevatedButton(
            onPressed: () { Navigator.pop(ctx); Navigator.pushReplacementNamed(context, '/login'); },
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.error),
            child: const Text('Salir'),
          ),
        ],
      ),
    );
  }
}

class _MenuItem {
  final IconData icono;
  final String titulo, descripcion, ruta;
  final Color color;
  _MenuItem({required this.icono, required this.titulo, required this.descripcion, required this.ruta, required this.color});
}

class _MenuCard extends StatelessWidget {
  final _MenuItem item;
  const _MenuCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, item.ruta),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [BoxShadow(color: item.color.withOpacity(0.12), blurRadius: 16, offset: const Offset(0, 6))],
        ),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 52, height: 52,
                decoration: BoxDecoration(color: item.color.withOpacity(0.1), borderRadius: BorderRadius.circular(14)),
                child: Icon(item.icono, color: item.color, size: 28),
              ),
              const SizedBox(height: 12),
              Text(item.titulo, textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: item.color, fontFamily: 'Georgia')),
              const SizedBox(height: 4),
              Text(item.descripcion, textAlign: TextAlign.center, style: const TextStyle(fontSize: 11, color: AppTheme.textLight)),
            ],
          ),
        ),
      ),
    );
  }
}
