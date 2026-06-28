import 'package:flutter/material.dart';
import 'package:bolsa_app/theme/grid_colors.dart';
import 'package:bolsa_app/services/auth_service.dart';

class LoginScreen extends StatefulWidget {
  final AuthService? authService;

  const LoginScreen({Key? key, this.authService}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _senhaController = TextEditingController();
  late AuthService _authService;
  bool _isCarregando = false;

  @override
  void initState() {
    super.initState();
    _authService = widget.authService ?? AuthService();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GridColors.sand,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Bolsa App',
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                      color: GridColors.sage,
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                'Gestão de Carteira de Investimentos',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: GridColors.textSecondary,
                    ),
              ),
              const SizedBox(height: 48),
              TextField(
                controller: _emailController,
                enabled: !_isCarregando,
                decoration: const InputDecoration(
                  hintText: 'Email',
                  prefixIcon: Icon(Icons.email),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _senhaController,
                enabled: !_isCarregando,
                obscureText: true,
                decoration: const InputDecoration(
                  hintText: 'Senha',
                  prefixIcon: Icon(Icons.lock),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isCarregando ? null : _login,
                  child: _isCarregando
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor:
                                AlwaysStoppedAnimation<Color>(GridColors.white),
                          ),
                        )
                      : const Text('Entrar'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _login() async {
    final email = _emailController.text.trim();
    final senha = _senhaController.text;

    // Validação simples
    if (email.isEmpty || senha.isEmpty) {
      _mostraSnackBar('Email e senha são obrigatórios');
      return;
    }

    setState(() {
      _isCarregando = true;
    });

    try {
      // Chama AuthService para fazer login
      final token = await _authService.login(email, senha);

      if (mounted) {
        // Login bem-sucedido — navega para dashboard
        Navigator.of(context).pushReplacementNamed('/dashboard');
      }
    } on AuthException catch (e) {
      if (mounted) {
        _mostraSnackBar(e.mensagem);
      }
    } catch (e) {
      if (mounted) {
        _mostraSnackBar('Erro: ${e.toString()}');
      }
    } finally {
      if (mounted) {
        setState(() {
          _isCarregando = false;
        });
      }
    }
  }

  void _mostraSnackBar(String mensagem) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensagem),
        backgroundColor: GridColors.errorRed,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _senhaController.dispose();
    super.dispose();
  }
}
