class Employee {
  final String? id; // ID del documento Firestore
  final String nombre;
  final String apellido;
  final String puesto; // Ej: Albañil, Ingeniero, etc.
  final String telefono;
  final String email;
  final DateTime? fechaContratacion;

  Employee({
    this.id,
    required this.nombre,
    required this.apellido,
    required this.puesto,
    required this.telefono,
    required this.email,
    this.fechaContratacion,
  });

  // Para Firestore
  Map<String, dynamic> toMap() {
    return {
      'nombre': nombre,
      'apellido': apellido,
      'puesto': puesto,
      'telefono': telefono,
      'email': email,
      'fechaContratacion': fechaContratacion?.toIso8601String(),
    };
  }

  factory Employee.fromMap(String id, Map<String, dynamic> map) {
    return Employee(
      id: id,
      nombre: map['nombre'] ?? '',
      apellido: map['apellido'] ?? '',
      puesto: map['puesto'] ?? '',
      telefono: map['telefono'] ?? '',
      email: map['email'] ?? '',
      fechaContratacion: map['fechaContratacion'] != null
          ? DateTime.tryParse(map['fechaContratacion'])
          : null,
    );
  }
}
