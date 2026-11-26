import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  final String email;
  final String password;

  // Recibimos los datos del login mediante el constructor.
  const HomePage({
    super.key,
    required this.email,
    required this.password,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEEF0FA),
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(30),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.account_circle,
                  size: 100,
                  color: Colors.indigo,
                ),
                const SizedBox(height: 25),
                const Text(
                  'Datos introducidos',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 35),
                const Text('Tu email es:'),
                const SizedBox(height: 10),
                Text(
                  email,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 25),
                const Text('Tu contraseña es:'),
                const SizedBox(height: 10),
                // Se muestra únicamente para cumplir el ejercicio.
                Text(
                  password,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 40),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      // Cerramos HomePage y volvemos al login.
                      Navigator.pop(context);
                    },
                    child: const Text('Volver al Login'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
