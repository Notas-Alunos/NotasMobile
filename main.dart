import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Notas API Teste',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String resultado = "Clique no botão para buscar as notas";

  Future<void> buscarNotas() async {
    try {
      var dio = Dio();
      // rota de exemplo (ajuste conforme as rotas do swagger da sua API)
      var response = await dio.get("https://notas-api-qvzz.onrender.com/notas");

      setState(() {
        resultado = response.data.toString();
      });
    } catch (e) {
      setState(() {
        resultado = "Erro: $e";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Notas API")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(resultado),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: buscarNotas,
                child: const Text("Buscar Notas"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
