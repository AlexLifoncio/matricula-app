import 'package:flutter/material.dart';
import '../services/api_service.dart';
class AlumnoFormScreen extends StatefulWidget {
  final Map<String, dynamic>? alumno;
  const AlumnoFormScreen({super.key, this.alumno});
  @override
  State<AlumnoFormScreen> createState() => _AlumnoFormScreenState();
}
class _AlumnoFormScreenState extends State<AlumnoFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nombres;
  late TextEditingController _apellidos;
  late TextEditingController _documento;
  late TextEditingController _email;
  late TextEditingController _telefono;
  bool _guardando = false;
  bool get esEdicion => widget.alumno != null;
  @override
  void initState() {
    super.initState();
    final a = widget.alumno;
    _nombres = TextEditingController(text: a?['nombres'] ?? '');
    _apellidos = TextEditingController(text: a?['apellidos'] ?? '');
    _documento = TextEditingController(text: a?['documento']?.toString() ?? '');
    _email = TextEditingController(text: a?['email'] ?? '');
    _telefono = TextEditingController(text: a?['telefono']?.toString() ?? '');
  }
  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _guardando = true);
    final datos = {
      'nombres': _nombres.text.trim(),
      'apellidos': _apellidos.text.trim(),
      'documento': int.tryParse(_documento.text.trim()) ?? 0,
      'email': _email.text.trim(),
      'telefono': int.tryParse(_telefono.text.trim()) ?? 0,
      'estado': 1,
    };
    try {
      if (esEdicion) {
        await ApiService.updateAlumno(widget.alumno!['idalumno'], datos);
      } else {
        await ApiService.createAlumno(datos);
      }
      if (!mounted) return;
      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error:$e')));
    } finally {
      if (mounted) setState(() => _guardando = false);
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(esEdicion ? 'Editar Alumno' : 'Nuevo Alumno')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(controller: _nombres, decoration: const 
InputDecoration(labelText: 'Nombres'), validator: (v) => v!.isEmpty ? 'Requerido' : 
null),
              TextFormField(controller: _apellidos, decoration: const 
InputDecoration(labelText: 'Apellidos'), validator: (v) => v!.isEmpty ? 'Requerido' 
: null),
              TextFormField(controller: _documento, decoration: const 
InputDecoration(labelText: 'Documento'), validator: (v) => v!.isEmpty ? 'Requerido' 
: null),
              TextFormField(controller: _email, decoration: const 
InputDecoration(labelText: 'Email')),
              TextFormField(controller: _telefono, decoration: const 
InputDecoration(labelText: 'Teléfono')),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _guardando ? null : _guardar,
                child: Text(_guardando ? 'Guardando...' : 'Guardar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}