import 'package:flutter/material.dart';
import '../main.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _usuarioCtrl = TextEditingController();
  final _contrasenaCtrl = TextEditingController();
  bool _verContrasena = false;
  bool _cargando = false;
  String? _error;

  void _entrar() async {
    setState(() { _error = null; _cargando = true; });
    await Future.delayed(const Duration(milliseconds: 800));
    if (_usuarioCtrl.text == 'admin' && _contrasenaCtrl.text == '1234') {
      if (mounted) Navigator.pushReplacementNamed(context, '/menu');
    } else {
      setState(() { _error = 'Usuario o contraseña incorrectos.'; _cargando = false; });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            children: [
              const SizedBox(height: 60),
              Container(
                width: 90, height: 90,
                decoration: BoxDecoration(
                  color: AppTheme.primary,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [BoxShadow(color: AppTheme.primary.withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 8))],
                ),
                child: const Icon(Icons.school_rounded, color: AppTheme.accent, size: 46),
              ),
              const SizedBox(height: 20),
              const Text('Gestión Educativa',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: AppTheme.primary, fontFamily: 'Georgia')),
              const SizedBox(height: 6),
              const Text('Bienvenido de vuelta', style: TextStyle(fontSize: 14, color: AppTheme.textLight)),
              const SizedBox(height: 48),
              Container(
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(color: AppTheme.primary.withOpacity(0.08), blurRadius: 24, offset: const Offset(0, 8))],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Iniciar Sesión',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.primary, fontFamily: 'Georgia')),
                    const SizedBox(height: 24),
                    TextFormField(
                      controller: _usuarioCtrl,
                      decoration: const InputDecoration(labelText: 'Usuario', hintText: 'admin', prefixIcon: Icon(Icons.person_outline_rounded)),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _contrasenaCtrl,
                      obscureText: !_verContrasena,
                      decoration: InputDecoration(
                        labelText: 'Contraseña', hintText: '••••••',
                        prefixIcon: const Icon(Icons.lock_outline_rounded),
                        suffixIcon: IconButton(
                          icon: Icon(_verContrasena ? Icons.visibility_off_outlined : Icons.visibility_outlined, color: AppTheme.textLight),
                          onPressed: () => setState(() => _verContrasena = !_verContrasena),
                        ),
                      ),
                    ),
                    if (_error != null) ...[
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: AppTheme.error.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppTheme.error.withOpacity(0.3)),
                        ),
                        child: Row(children: [
                          const Icon(Icons.warning_amber_rounded, color: AppTheme.error, size: 16),
                          const SizedBox(width: 8),
                          Text(_error!, style: const TextStyle(color: AppTheme.error, fontSize: 13)),
                        ]),
                      ),
                    ],
                    const SizedBox(height: 28),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _cargando ? null : _entrar,
                        child: _cargando
                          ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                          : const Text('Entrar'),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Text('Usuario: admin  •  Contraseña: 1234', style: TextStyle(color: AppTheme.textLight, fontSize: 12)),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
