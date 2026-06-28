import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:bolsa_app/theme/grid_colors.dart';
import 'package:bolsa_app/screens/login_screen.dart';
import 'package:bolsa_app/screens/dashboard_screen.dart';
import 'package:bolsa_app/screens/grid_carteira_screen.dart';
import 'package:bolsa_app/screens/detalhe_ativo_screen.dart';
import 'package:bolsa_app/screens/form_compra_venda_screen.dart';
import 'package:bolsa_app/screens/sugestoes_screen.dart';

void main() async {
  await dotenv.load(fileName: '.env');
  runApp(const BolsaApp());
}

class BolsaApp extends StatelessWidget {
  const BolsaApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: dotenv.env['APP_TITLE'] ?? 'Bolsa App',
      theme: GridColors.buildTheme(),
      home: const LoginScreen(),
      routes: {
        '/dashboard': (context) => const DashboardScreen(),
        '/grid-carteira': (context) => const GridCarteiraScreen(),
        '/form-compra': (context) {
          final ticker = ModalRoute.of(context)?.settings.arguments as String?;
          return FormCompraVendaScreen(
            ehCompra: true,
            tickerInicial: ticker,
          );
        },
        '/form-venda': (context) {
          final ticker = ModalRoute.of(context)?.settings.arguments as String?;
          return FormCompraVendaScreen(
            ehCompra: false,
            tickerInicial: ticker,
          );
        },
        '/detalhe-ativo': (context) {
          final ticker = ModalRoute.of(context)?.settings.arguments as String? ?? 'PETR4';
          return DetalheAtivoScreen(ticker: ticker);
        },
        '/sugestoes': (context) => const SugestoesScreen(),
      },
    );
  }
}
