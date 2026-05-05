import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:construccion_admin/services/auth_service.dart';
import 'package:construccion_admin/widgets/custom_button.dart';
import 'package:construccion_admin/widgets/custom_text_field.dart';
import 'package:fluttertoast/fluttertoast.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);
    try {
      await context
          .read<AuthService>()
          .resetPassword(_emailController.text.trim());
      Fluttertoast.showToast(
          msg: 'Correo de restablecimiento enviado. Revisa tu bandeja.');
      if (mounted) Navigator.pop(context);
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Recuperar contraseña')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              CustomTextField(
                controller: _emailController,
                label: 'Correo electrónico registrado',
                prefixIcon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
                validator: (v) => v!.isEmpty ? 'Requerido' : null,
              ),
              const SizedBox(height: 24),
              CustomButton(
                onPressed: _isLoading ? null : _submit,
                text: 'Enviar correo',
                isLoading: _isLoading,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
