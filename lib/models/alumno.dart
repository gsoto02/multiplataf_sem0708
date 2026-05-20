class Alumno {
  final String nombres;
  final String apellidos;
  final String fechaNacimiento;

  Alumno({required this.nombres, required this.apellidos, required this.fechaNacimiento});

  String get nombreCompleto => '$nombres $apellidos';

  String get iniciales {
    final n = nombres.isNotEmpty ? nombres[0].toUpperCase() : '';
    final a = apellidos.isNotEmpty ? apellidos[0].toUpperCase() : '';
    return '$n$a';
  }
}

class AlumnosDB {
  static final List<Alumno> lista = [
    Alumno(nombres: 'María', apellidos: 'González', fechaNacimiento: '12/03/2005'),
    Alumno(nombres: 'Carlos', apellidos: 'Ríos', fechaNacimiento: '05/07/2004'),
    Alumno(nombres: 'Lucía', apellidos: 'Paredes', fechaNacimiento: '20/11/2005'),
  ];
}
