import 'package:flutter/material.dart';
import '../main.dart';
import '../models/alumno.dart';
import '../widgets/common_widgets.dart';

class ListarAlumnosScreen extends StatefulWidget {
  const ListarAlumnosScreen({super.key});
  @override
  State<ListarAlumnosScreen> createState() => _ListarAlumnosScreenState();
}

class _ListarAlumnosScreenState extends State<ListarAlumnosScreen> {
  String _busqueda = '';

  List<Alumno> get _filtrados {
    if (_busqueda.isEmpty) return AlumnosDB.lista;
    final q = _busqueda.toLowerCase();
    return AlumnosDB.lista.where((a) => a.nombres.toLowerCase().contains(q) || a.apellidos.toLowerCase().contains(q)).toList();
  }

  void _eliminar(Alumno alumno) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Eliminar Alumno', style: TextStyle(fontFamily: 'Georgia')),
        content: Text('¿Deseas eliminar a ${alumno.nombreCompleto}?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancelar')),
          ElevatedButton(
            onPressed: () {
              setState(() => AlumnosDB.lista.remove(alumno));
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Alumno eliminado'), backgroundColor: AppTheme.error));
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.error),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colores = [AppTheme.primary, const Color(0xFF2D7D52), AppTheme.accent, const Color(0xFF6B4FA0)];

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('Listado de Alumnos'),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_rounded), onPressed: () => Navigator.pop(context)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Center(child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: AppTheme.accent, borderRadius: BorderRadius.circular(12)),
              child: Text('${AlumnosDB.lista.length}',
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
            )),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async { await Navigator.pushNamed(context, '/registrar'); setState(() {}); },
        backgroundColor: AppTheme.primary,
        child: const Icon(Icons.add_rounded, color: Colors.white),
      ),
      body: Column(children: [
        const AppHeader(titulo: 'Estudiantes Registrados', subtitulo: 'Consulta y gestiona los alumnos', icono: Icons.people_rounded),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
          child: TextField(
            onChanged: (v) => setState(() => _busqueda = v),
            decoration: InputDecoration(
              hintText: 'Buscar alumno...',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: _busqueda.isNotEmpty
                ? IconButton(icon: const Icon(Icons.close_rounded), onPressed: () => setState(() => _busqueda = ''))
                : null,
            ),
          ),
        ),
        Expanded(
          child: _filtrados.isEmpty
            ? Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                Icon(Icons.people_outline_rounded, size: 64, color: AppTheme.textLight.withOpacity(0.4)),
                const SizedBox(height: 16),
                const Text('No hay alumnos registrados',
                  style: TextStyle(fontSize: 16, color: AppTheme.textMedium, fontFamily: 'Georgia')),
              ]))
            : ListView.builder(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 80),
                itemCount: _filtrados.length,
                itemBuilder: (context, index) {
                  final alumno = _filtrados[index];
                  final color = colores[index % colores.length];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [BoxShadow(color: color.withOpacity(0.08), blurRadius: 12, offset: const Offset(0, 4))],
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      leading: Container(
                        width: 46, height: 46,
                        decoration: BoxDecoration(color: color.withOpacity(0.12), shape: BoxShape.circle),
                        child: Center(child: Text(alumno.iniciales,
                          style: TextStyle(color: color, fontSize: 16, fontWeight: FontWeight.bold, fontFamily: 'Georgia'))),
                      ),
                      title: Text(alumno.nombreCompleto,
                        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15, color: AppTheme.textDark)),
                      subtitle: Row(children: [
                        const Icon(Icons.cake_outlined, size: 13, color: AppTheme.textLight),
                        const SizedBox(width: 4),
                        Text(alumno.fechaNacimiento, style: const TextStyle(color: AppTheme.textLight, fontSize: 12)),
                      ]),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline_rounded, color: AppTheme.error),
                        onPressed: () => _eliminar(alumno),
                      ),
                    ),
                  );
                },
              ),
        ),
      ]),
    );
  }
}
