import 'package:flutter/material.dart';
import 'package:construccion_admin/services/firestore_service.dart';
import 'package:construccion_admin/models/employee.dart';
import 'package:fluttertoast/fluttertoast.dart';

class EmployeeListScreen extends StatelessWidget {
  const EmployeeListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firestore = FirestoreService();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Empleados'),
      ),
      body: StreamBuilder<List<Employee>>(
        stream: firestore.getEmployees(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final employees = snapshot.data ?? [];
          if (employees.isEmpty) {
            return const Center(child: Text('No hay empleados registrados'));
          }
          return ListView.builder(
            itemCount: employees.length,
            itemBuilder: (context, index) {
              final emp = employees[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor:
                        Theme.of(context).colorScheme.primaryContainer,
                    child: Text(
                      '${emp.nombre[0]}${emp.apellido[0]}',
                      style: TextStyle(
                          color:
                              Theme.of(context).colorScheme.onPrimaryContainer),
                    ),
                  ),
                  title: Text('${emp.nombre} ${emp.apellido}'),
                  subtitle: Text(emp.puesto),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.blue),
                        onPressed: () async {
                          final result = await Navigator.pushNamed(
                              context, '/employee-form',
                              arguments: emp);
                          if (result != null) {
                            Fluttertoast.showToast(msg: 'Empleado actualizado');
                          }
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () =>
                            _confirmDelete(context, firestore, emp.id!),
                      ),
                    ],
                  ),
                  onTap: () {
                    // Opcional: ver detalle
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final result = await Navigator.pushNamed(context, '/employee-form');
          if (result != null) {
            Fluttertoast.showToast(msg: 'Empleado agregado');
          }
        },
        icon: const Icon(Icons.add),
        label: const Text('Nuevo empleado'),
      ),
    );
  }

  void _confirmDelete(
      BuildContext context, FirestoreService firestore, String id) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Eliminar empleado'),
        content: const Text('¿Estás seguro de eliminar este empleado?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancelar')),
          TextButton(
            onPressed: () async {
              await firestore.deleteEmployee(id);
              if (!ctx.mounted) return;
              Navigator.pop(ctx);
              Fluttertoast.showToast(msg: 'Empleado eliminado');
            },
            child: const Text('Eliminar', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
