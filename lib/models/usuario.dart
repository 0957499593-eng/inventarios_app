class Usuario {
  final int id;
  final String email;
  final String nombre;
  final String rol;
  final bool activo;

  const Usuario({
    required this.id,
    required this.email,
    required this.nombre,
    required this.rol,
    this.activo = true,
  });

  bool get isAdmin => rol == 'ADMIN';
  bool get isBodeguero => rol == 'BODEGUERO';

  factory Usuario.fromJson(Map<String, dynamic> json) {
    return Usuario(
      id: json['id'] as int,
      email: json['email'] as String,
      nombre: json['nombre'] as String,
      rol: json['rol'] as String,
      activo: (json['activo'] as bool?) ?? true,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'email': email,
        'nombre': nombre,
        'rol': rol,
        'activo': activo,
      };
}
