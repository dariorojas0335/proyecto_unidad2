import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:construccion_admin/models/employee.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final String collection = 'empleados';

  // Obtener todos los empleados (stream)
  Stream<List<Employee>> getEmployees() {
    return _db.collection(collection).orderBy('apellido').snapshots().map(
          (snapshot) => snapshot.docs
              .map((doc) => Employee.fromMap(doc.id, doc.data()))
              .toList(),
        );
  }

  // Agregar empleado
  Future<void> addEmployee(Employee employee) async {
    await _db.collection(collection).add(employee.toMap());
  }

  // Actualizar empleado
  Future<void> updateEmployee(String id, Employee employee) async {
    await _db.collection(collection).doc(id).update(employee.toMap());
  }

  // Eliminar empleado
  Future<void> deleteEmployee(String id) async {
    await _db.collection(collection).doc(id).delete();
  }

  // Obtener un empleado por ID (para editar)
  Future<Employee> getEmployeeById(String id) async {
    DocumentSnapshot doc = await _db.collection(collection).doc(id).get();
    if (doc.exists && doc.data() != null) {
      return Employee.fromMap(doc.id, doc.data() as Map<String, dynamic>);
    } else {
      throw Exception('Empleado no encontrado');
    }
  }
}
