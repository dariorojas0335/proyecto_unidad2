import 'package:flutter/material.dart';
import 'package:construccion_admin/models/employee.dart';
import 'package:construccion_admin/services/firestore_service.dart';
import 'package:construccion_admin/widgets/custom_button.dart';
import 'package:construccion_admin/widgets/custom_text_field.dart';
import 'package:fluttertoast/fluttertoast.dart';

class EmployeeFormScreen extends StatefulWidget {
  const EmployeeFormScreen({super.key});

  @override
  State<EmployeeFormScreen> createState() => _EmployeeFormScreenState();
}

class _EmployeeFormScreenState extends State<EmployeeFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombreController = TextEditingController();
  final _apellidoController = TextEditingController();
  final _puestoController = TextEditingController();
  final _telefonoController = TextEditingController();
  final _emailController = TextEditingController();
  final FirestoreService _firestore = FirestoreService();
  Employee? _editingEmployee;
  bool _isLoading = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Recibir argumentos si se edita
    if (_editingEmployee == null &&
        ModalRoute.of(context)?.settings.arguments != null) {
      final emp = ModalRoute.of(context)!.settings.arguments as Employee;
      _editingEmployee = emp;
      _nombreController.text = emp.nombre;
      _apellidoController.text = emp.apellido;
      _puestoController.text = emp.puesto;
      _telefonoController.text = emp.telefono;
      _emailController.text = emp.email;
    }
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _apellidoController.dispose();
    _puestoController.dispose();
    _telefonoController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);
    final employee = Employee(
      nombre: _nombreController.text.trim(),
      apellido: _apellidoController.text.trim(),
      puesto: _puestoController.text.trim(),
      telefono: _telefonoController.text.trim(),
      email: _emailController.text.trim(),
      fechaContratacion: DateTime.now(),
    );
    try {
      if (_editingEmployee == null) {
        // Crear
        await _firestore.addEmployee(employee);
      } else {
        // Actualizar
        await _firestore.updateEmployee(_editingEmployee!.id!, employee);
      }
      if (mounted) Navigator.pop(context, 'success');
    } catch (e) {
      Fluttertoast.showToast(msg: 'Error: $e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = _editingEmployee != null;
    return Scaffold(
      appBar:
          AppBar(title: Text(isEditing ? 'Editar empleado' : 'Nuevo empleado')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              CustomTextField(
                controller: _nombreController,
                label: 'Nombre',
                prefixIcon: Icons.person,
                validator: (v) => v!.isEmpty ? 'Requerido' : null,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _apellidoController,
                label: 'Apellido',
                prefixIcon: Icons.person_outline,
                validator: (v) => v!.isEmpty ? 'Requerido' : null,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _puestoController,
                label: 'Puesto (ej. Albañil, Ingeniero)',
                prefixIcon: Icons.work,
                validator: (v) => v!.isEmpty ? 'Requerido' : null,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _telefonoController,
                label: 'Teléfono',
                prefixIcon: Icons.phone,
                keyboardType: TextInputType.phone,
                validator: (v) => v!.isEmpty ? 'Requerido' : null,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _emailController,
                label: 'Email',
                prefixIcon: Icons.email,
                keyboardType: TextInputType.emailAddress,
                validator: (v) => v!.isEmpty ? 'Requerido' : null,
              ),
              const SizedBox(height: 32),
              CustomButton(
                onPressed: _isLoading ? null : _submit,
                text: isEditing ? 'Actualizar empleado' : 'Guardar empleado',
                isLoading: _isLoading,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
