// lib/main.dart
//
// Projeto: projeto4_testes
// Flutter >= 3.0.0 (funcionará em versões recentes; ajuste se necessário)
// Arquivo principal da aplicação — inicializa o app e registra rotas.

import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // Configura o tema e as rotas básicas do app.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Projeto 4 - Testes Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true, // se preferir Material 2 remova esta linha
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      // Rota inicial: LoginScreen (usada também pelos testes de integração)
      home: const LoginScreen(),
      // Exemplo de rotas nomeadas (pode ser expandido conforme o app cresce)
      routes: {
        '/login': (context) => const LoginScreen(),
        // '/home': (context) => const HomeScreen(), // adicionar quando necessário
      },
    );
  }
}
