import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';
import '../../../core/services/service_locator.dart';
import '../../../core/theme/app_theme.dart';
import '../../controllers/auth_controller.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/custom_button.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> with SingleTickerProviderStateMixin {
  final _authController = getIt<AuthController>();
  late TabController _tabController;

  // Login
  final _loginEmailController = TextEditingController();
  final _loginSenhaController = TextEditingController();

  // Register
  final _nomeController = TextEditingController();
  final _sobrenomeController = TextEditingController();
  final _regEmailController = TextEditingController();
  final _whatsappController = TextEditingController();
  final _cpfController = TextEditingController();
  final _regSenhaController = TextEditingController();
  final _regSenha2Controller = TextEditingController();
  bool _termsAccepted = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _loginEmailController.dispose();
    _loginSenhaController.dispose();
    _nomeController.dispose();
    _sobrenomeController.dispose();
    _regEmailController.dispose();
    _whatsappController.dispose();
    _cpfController.dispose();
    _regSenhaController.dispose();
    _regSenha2Controller.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    await _authController.login(
      _loginEmailController.text,
      _loginSenhaController.text,
    );

    if (_authController.isAuthenticated) {
      Modular.to.navigate('/home/');
    }
  }

  Future<void> _handleRegister() async {
    if (_regSenhaController.text != _regSenha2Controller.text) {
      _showError('As senhas não conferem.');
      return;
    }

    if (!_termsAccepted) {
      _showError('Aceite os termos para continuar.');
      return;
    }

    await _authController.register(
      nome: _nomeController.text,
      sobrenome: _sobrenomeController.text,
      email: _regEmailController.text,
      senha: _regSenhaController.text,
      confirmarSenha: _regSenha2Controller.text,
      whatsapp: _whatsappController.text.isEmpty ? null : _whatsappController.text,
      cpf: _cpfController.text.isEmpty ? null : _cpfController.text,
    );

    if (_authController.isAuthenticated) {
      Modular.to.navigate('/home/');
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgPage,
      body: Stack(
        children: [
          // Background com glows
          Positioned(
            top: -200,
            right: -200,
            child: Container(
              width: 600,
              height: 600,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppTheme.silverLight.withOpacity(0.08),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -200,
            left: -200,
            child: Container(
              width: 500,
              height: 500,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppTheme.silverDark.withOpacity(0.08),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // Content
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: Column(
                  children: [
                    // Logo
                    _buildLogo(),
                    const SizedBox(height: 28),

                    // Card
                    Container(
                      decoration: BoxDecoration(
                        color: AppTheme.bgSurface,
                        border: Border.all(color: AppTheme.borderBright),
                        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
                        boxShadow: AppTheme.shadowLg,
                      ),
                      child: Column(
                        children: [
                          // Tabs
                          Container(
                            decoration: const BoxDecoration(
                              border: Border(
                                bottom: BorderSide(color: AppTheme.border),
                              ),
                            ),
                            child: TabBar(
                              controller: _tabController,
                              indicatorColor: AppTheme.silverLight,
                              indicatorWeight: 2,
                              labelColor: AppTheme.silverLight,
                              unselectedLabelColor: AppTheme.textSecondary,
                              labelStyle: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.5,
                              ),
                              tabs: const [
                                Tab(text: 'ENTRAR'),
                                Tab(text: 'CRIAR CONTA'),
                              ],
                            ),
                          ),

                          // Tab Views
                          SizedBox(
                            height: 500,
                            child: TabBarView(
                              controller: _tabController,
                              children: [
                                _buildLoginTab(),
                                _buildRegisterTab(),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLogo() {
    return Column(
      children: [
        // Hexagon SVG (simplificado)
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            border: Border.all(color: AppTheme.silverLight.withOpacity(0.6), width: 2),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Icon(
              Icons.alarm,
              size: 32,
              color: AppTheme.silverLight.withOpacity(0.7),
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'WAKE UP NOW',
          style: TextStyle(
            color: AppTheme.silverLight,
            fontSize: 26,
            fontWeight: FontWeight.w700,
            letterSpacing: 3,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'PLATAFORMA DE VÍDEOS',
          style: TextStyle(
            color: AppTheme.silverDark,
            fontSize: 11,
            fontWeight: FontWeight.w500,
            letterSpacing: 5,
          ),
        ),
      ],
    );
  }

  Widget _buildLoginTab() {
    return ListenableBuilder(
      listenable: _authController,
      builder: (context, _) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomTextField(
              label: 'E-mail',
              hint: 'seu@email.com',
              controller: _loginEmailController,
              keyboardType: TextInputType.emailAddress,
              prefixIcon: const Icon(Icons.email_outlined, size: 20),
            ),
            const SizedBox(height: 20),
            CustomTextField(
              label: 'Senha',
              hint: '••••••••',
              controller: _loginSenhaController,
              isPassword: true,
              prefixIcon: const Icon(Icons.lock_outline, size: 20),
            ),
            const SizedBox(height: 24),
            if (_authController.errorMessage != null) ...[
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  border: Border.all(color: Colors.red.withOpacity(0.3)),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.error_outline, color: Colors.red, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        _authController.errorMessage!,
                        style: const TextStyle(color: Colors.red, fontSize: 13),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],
            CustomButton(
              text: 'Entrar',
              onPressed: _handleLogin,
              isLoading: _authController.isLoading,
              isLarge: true,
              icon: Icons.arrow_forward,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRegisterTab() {
    return ListenableBuilder(
      listenable: _authController,
      builder: (context, _) => Padding(
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      label: 'Nome',
                      hint: 'Nome',
                      controller: _nomeController,
                      prefixIcon: const Icon(Icons.person_outline, size: 20),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: CustomTextField(
                      label: 'Sobrenome',
                      hint: 'Sobrenome',
                      controller: _sobrenomeController,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              CustomTextField(
                label: 'E-mail',
                hint: 'seu@email.com',
                controller: _regEmailController,
                keyboardType: TextInputType.emailAddress,
                prefixIcon: const Icon(Icons.email_outlined, size: 20),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      label: 'WhatsApp (opcional)',
                      hint: '(00) 00000-0000',
                      controller: _whatsappController,
                      keyboardType: TextInputType.phone,
                      prefixIcon: const Icon(Icons.phone_outlined, size: 20),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: CustomTextField(
                      label: 'CPF (opcional)',
                      hint: '000.000.000-00',
                      controller: _cpfController,
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              CustomTextField(
                label: 'Senha',
                hint: '••••••••',
                controller: _regSenhaController,
                isPassword: true,
                prefixIcon: const Icon(Icons.lock_outline, size: 20),
              ),
              const SizedBox(height: 20),
              CustomTextField(
                label: 'Confirmar Senha',
                hint: '••••••••',
                controller: _regSenha2Controller,
                isPassword: true,
                prefixIcon: const Icon(Icons.lock_outline, size: 20),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Checkbox(
                    value: _termsAccepted,
                    onChanged: (value) {
                      setState(() {
                        _termsAccepted = value ?? false;
                      });
                    },
                    activeColor: AppTheme.silverLight,
                    checkColor: AppTheme.bgPage,
                  ),
                  const Expanded(
                    child: Text(
                      'Aceito os termos de uso e política de privacidade',
                      style: TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              if (_authController.errorMessage != null) ...[
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.1),
                    border: Border.all(color: Colors.red.withOpacity(0.3)),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.error_outline, color: Colors.red, size: 20),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          _authController.errorMessage!,
                          style: const TextStyle(color: Colors.red, fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
              ],
              CustomButton(
                text: 'Criar Conta',
                onPressed: _handleRegister,
                isLoading: _authController.isLoading,
                isLarge: true,
                icon: Icons.person_add,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
