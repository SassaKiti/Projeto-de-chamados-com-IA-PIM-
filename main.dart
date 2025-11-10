import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/home_screenU.dart';
import 'screens/create_screen.dart';
import 'screens/my_tickets_screen.dart';
import 'models/chamado.dart';
import 'screens/ticket_detail_screen.dart';
import 'screens/tickets_by_status_screen.dart';
import 'screens/ticket_user_detail_screen.dart';

//ok
void main() {
  runApp(const ChamadosApp());
}

class ChamadosApp extends StatelessWidget {
  const ChamadosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sistema de Chamados',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.transparent,
        primaryColor: const Color(0xFF00A3E0),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF00A3E0),
          secondary: Color(0xFF005F8A),
          surface: Color(0xFF001F3F),
          onPrimary: Colors.white,
          onSecondary: Colors.white,
        ),
      ),

      initialRoute: '/login',

      routes: {
        '/login': (context) => const LoginScreen(),
        '/home': (context) => HomeScreen(),
        '/homeU': (context) => HomeScreenU(),
        '/create': (context) => const CreateScreen(),
        '/mytickets': (context) => const MyTicketsScreen(),

        // usuário vê os chamados por status
        '/tickets_status': (context) {
          final status = ModalRoute.of(context)!.settings.arguments as String;
          return TicketsByStatusScreen(status: status);
        },

        // usuário vê o chamado
        '/ticket_user': (context) {
          final chamado = ModalRoute.of(context)!.settings.arguments as Chamado;
          return TicketUserDetailScreen(chamado: chamado);
        },

        // tela ticket do tecnico
        '/ticket': (context) {
          final chamado = ModalRoute.of(context)!.settings.arguments as Chamado;
          return TicketDetailScreen(chamado: chamado);
        },
      },
    );
  }
}
