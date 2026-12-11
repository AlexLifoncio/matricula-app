import 'package:flutter/material.dart';

import 'alumno_list_screen.dart';
import 'matricula_list_screen.dart';

class HomeScreen extends StatelessWidget {
  final String nombreUsuario;
  const HomeScreen({super.key, required this.nombreUsuario});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Menú Principal')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Bienvenido, $nombreUsuario',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Card(
              child: ListTile(
                leading: const Icon(Icons.people, color: Colors.blue),
                title: const Text('Alumnos'),
                subtitle: const Text('Gestionar alumnos'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AlumnoListScreen()),
                ),
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.assignment, color: Colors.green),
                title: const Text('Matrículas'),
                subtitle: const Text('Consultar matrículas'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const MatriculaListScreen(),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
