import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// --- WIDGET PRINCIPAL DE LA APP ---
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(),
    );
  }
}

// --- WIDGET PRINCIPAL DE LA PANTALLA ---
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

// --- ESTADO DE LA PANTALLA ---
class _MyHomePageState extends State<MyHomePage> {
  String _mensaje = "";       // Texto que se muestra en pantalla
  bool _corriendo = false;    // Bandera para saber si el contador está activo

  // --- FUNCIÓN PARA INICIAR EL CONTADOR ASÍNCRONO ---
  Future<void> _iniciarConteo() async {
    if (_corriendo) return;   // Evita iniciar múltiples veces

    setState(() {
      _corriendo = true;
      _mensaje = "Esperando 5 segundos...";
    });

    // Espera 5 segundos sin bloquear la UI
    await Future.delayed(const Duration(seconds: 5));

    // Contador de 10 a 0
    for (int i = 10; i >= 0; i--) {
      if (!mounted) return; // Evita errores si la pantalla se cerró
      setState(() {
        _mensaje = "$i";
      });

      if (i > 0) {
        await Future.delayed(const Duration(seconds: 1));
      }
    }

    // Al finalizar
    if (!mounted) return;
    setState(() {
      _mensaje = "¡Listo!";
      _corriendo = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Interfaz Sencilla"),
      ),
      body: Center(
        // Center asegura que la columna esté centrada vertical y horizontalmente
        child: Column(
          mainAxisSize: MainAxisSize.min,          // La columna ocupa solo el espacio necesario
          crossAxisAlignment: CrossAxisAlignment.center, // Centrar horizontalmente
          children: [
            Text(
              _mensaje,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30), // Espacio entre el texto y el botón
            ElevatedButton(
              onPressed: _corriendo ? null : _iniciarConteo, // Deshabilitado mientras corre
              child: const Text("Iniciar Thread"),
            ),
          ],
        ),
      ),
    );
  }
}
