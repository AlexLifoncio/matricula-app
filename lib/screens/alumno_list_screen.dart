import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'alumno_form_screen.dart';
class AlumnoListScreen extends StatefulWidget {
  const AlumnoListScreen({super.key});
  @override
  State<AlumnoListScreen> createState() => _AlumnoListScreenState();
}
class _AlumnoListScreenState extends State<AlumnoListScreen> {
  late Future<List<dynamic>> _futureAlumnos;
  @override
  void initState() {
    super.initState();
    _cargar();
  }
  void _cargar() {
    _futureAlumnos = ApiService.getAlumnos();
  }
  Future<void> _refrescar() async {
    setState(_cargar);
  }
  Future<void> _eliminar(int id) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Confirmar'),
        content: const Text('¿Desea eliminar este alumno?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const 
Text('No')),
          TextButton(onPressed: () => Navigator.pop(context, true), child: const 
Text('Sí')),
        ],
      ),
    );
    if (confirmar == true) {
      await ApiService.deleteAlumno(id);
      _refrescar();
    }
  }
  Future<void> _abrirFormulario({Map<String, dynamic>? alumno}) async {
    final resultado = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => AlumnoFormScreen(alumno: alumno)),
    );
    if (resultado == true) _refrescar();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Alumnos')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _abrirFormulario(),
        child: const Icon(Icons.add),
      ),
      body: FutureBuilder<List<dynamic>>(
        future: _futureAlumnos,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final alumnos = snapshot.data ?? [];
          if (alumnos.isEmpty) {
            return const Center(child: Text('No hay alumnos registrados'));
          }
          return RefreshIndicator(
            onRefresh: _refrescar,
            child: ListView.builder(
              itemCount: alumnos.length,
              itemBuilder: (context, index) {
                final a = alumnos[index] as Map<String, dynamic>;
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    title: Text('${a['nombres']} ${a['apellidos']}'),
                    subtitle: Text('Doc: ${a['documento']} | ${a['email'] ?? ''}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.orange),
                          onPressed: () => _abrirFormulario(alumno: a),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _eliminar(a['idalumno']),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
},
),
);
}
}