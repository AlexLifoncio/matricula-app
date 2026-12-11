import 'package:flutter/material.dart';
import '../services/api_service.dart';
class MatriculaListScreen extends StatefulWidget {
  const MatriculaListScreen({super.key});
  @override
  State<MatriculaListScreen> createState() => _MatriculaListScreenState();
}
class _MatriculaListScreenState extends State<MatriculaListScreen> {
  late Future<List<dynamic>> _futureMatriculas;
  @override
  void initState() {
    super.initState();
    _futureMatriculas = ApiService.getMatriculas();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Matrículas')),
      body: FutureBuilder<List<dynamic>>(
        future: _futureMatriculas,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final lista = snapshot.data ?? [];
          if (lista.isEmpty) {
            return const Center(child: Text('No hay matrículas registradas'));
          }
          return ListView.builder(
            itemCount: lista.length,
            itemBuilder: (context, index) {
              final m = lista[index] as Map<String, dynamic>;
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  leading: const Icon(Icons.assignment_turned_in, color: 
Colors.green),
                  title: Text('Matrícula #${m['idmatricula']} - Ciclo ${m['ciclo']}'),
                  subtitle: Text(
                    'Alumno ID: ${m['idalumno']} | Curso ID: ${m['idcurso']}\n'
                    'Fecha: ${m['fecha_matricula']} | ${m['observaciones'] ?? ''}',
                  ),
                ),
              );
},
);
},
),
);
}
}
