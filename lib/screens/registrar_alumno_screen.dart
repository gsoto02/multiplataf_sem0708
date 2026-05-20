import 'package:flutter/material.dart';
import '../main.dart';
import '../models/alumno.dart';
import '../widgets/common_widgets.dart';

class RegistrarAlumnoScreen extends StatefulWidget {
  const RegistrarAlumnoScreen({super.key});
  @override
  State<RegistrarAlumnoScreen> createState() => _RegistrarAlumnoScreenState();
}

class _RegistrarAlumnoScreenState extends State<RegistrarAlumnoScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombresCtrl = TextEditingController();
  final _apellidosCtrl = TextEditingController();
  String? _fecha;
  bool _guardando = false;

  Future<void> _seleccionarFecha() async {
    final f = await showDatePicker(
      context: context,
      initialDate: DateTime(2005, 1, 1),
      firstDate: DateTime(1990),
      lastDate: DateTime.now(),
      builder: (context, child) => Theme(
        data: ThemeData.light().copyWith(colorScheme: const ColorScheme.light(primary: AppTheme.primary)),
        child: child!,
      ),
    );
    if (f != null) setState(() => _fecha = '${f.day.toString().padLeft(2,'0')}/${f.month.toString().padLeft(2,'0')}/${f.year}');
  }

  void _guardar() async {
    if (!_formKey.currentState!.validate()) return;
    if (_fecha == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Selecciona la fecha de nacimiento'), backgroundColor: AppTheme.error));
      return;
    }
    setState(() => _guardando = true);
    await Future.delayed(const Duration(milliseconds: 600));
    AlumnosDB.lista.add(Alumno(nombres: _nombresCtrl.text.trim(), apellidos: _apellidosCtrl.text.trim(), fechaNacimiento: _fecha!));
    setState(() => _guardando = false);
    if (mounted) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          content: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(width: 60, height: 60,
              decoration: const BoxDecoration(color: AppTheme.success, shape: BoxShape.circle),
              child: const Icon(Icons.check_rounded, color: Colors.white, size: 32)),
            const SizedBox(height: 16),
            const Text('¡Alumno Registrado!',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, fontFamily: 'Georgia', color: AppTheme.primary)),
            const SizedBox(height: 8),
            const Text('El alumno fue añadido exitosamente.', textAlign: TextAlign.center),
          ]),
          actions: [
            SizedBox(width: double.infinity, child: ElevatedButton(
              onPressed: () { Navigator.pop(ctx); _limpiar(); },
              child: const Text('Registrar otro'))),
            SizedBox(width: double.infinity, child: TextButton(
              onPressed: () { Navigator.pop(ctx); Navigator.pushReplacementNamed(context, '/listar'); },
              child: const Text('Ver listado'))),
          ],
        ),
      );
    }
  }

  void _limpiar() { _nombresCtrl.clear(); _apellidosCtrl.clear(); setState(() => _fecha = null); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('Registrar Alumno'),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_rounded), onPressed: () => Navigator.pop(context)),
      ),
      body: SingleChildScrollView(
        child: Column(children: [
          const AppHeader(titulo: 'Nuevo Estudiante', subtitulo: 'Completa los datos del alumno', icono: Icons.person_add_rounded),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(children: [
                const SectionDivider(label: 'DATOS PERSONALES'),
                const SizedBox(height: 20),
                TextFormField(
                  controller: _nombresCtrl,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(labelText: 'Nombres *', prefixIcon: Icon(Icons.badge_outlined)),
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Campo requerido' : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _apellidosCtrl,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(labelText: 'Apellidos *', prefixIcon: Icon(Icons.person_outline_rounded)),
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Campo requerido' : null,
                ),
                const SizedBox(height: 16),
                GestureDetector(
                  onTap: _seleccionarFecha,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFDDD5C8))),
                    child: Row(children: [
                      const Icon(Icons.calendar_today_rounded, color: AppTheme.primaryLight, size: 22),
                      const SizedBox(width: 12),
                      Expanded(child: Text(_fecha ?? 'Fecha de nacimiento *',
                        style: TextStyle(color: _fecha != null ? AppTheme.textDark : AppTheme.textLight, fontSize: 14))),
                      const Icon(Icons.arrow_drop_down_rounded, color: AppTheme.textLight),
                    ]),
                  ),
                ),
                const SizedBox(height: 36),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _guardando ? null : _guardar,
                    icon: _guardando
                      ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                      : const Icon(Icons.save_rounded),
                    label: Text(_guardando ? 'Guardando...' : 'Guardar'),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(width: double.infinity,
                  child: TextButton.icon(onPressed: _limpiar, icon: const Icon(Icons.refresh_rounded), label: const Text('Limpiar'))),
                const SizedBox(height: 20),
              ]),
            ),
          ),
        ]),
      ),
    );
  }
}
