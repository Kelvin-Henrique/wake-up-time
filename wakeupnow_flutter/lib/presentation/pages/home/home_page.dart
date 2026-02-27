import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';
import '../../../core/services/service_locator.dart';
import '../../../core/theme/app_theme.dart';
import '../../controllers/home_controller.dart';
import '../../widgets/app_sidebar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _homeController = getIt<HomeController>();

  @override
  void initState() {
    super.initState();
    _homeController.loadUserData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgPage,
      body: Row(
        children: [
          const AppSidebar(),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _buildHero(),
                  _buildFeatures(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHero() {
    return ListenableBuilder(
      listenable: _homeController,
      builder: (context, _) {
        final userName = _homeController.currentUser?.nome ?? 'Usuário';
        
        return Container(
          padding: const EdgeInsets.all(AppTheme.spacing2xl),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppTheme.bgSurface,
                AppTheme.bgPage,
              ],
            ),
          ),
          child: Column(
            children: [
              // Tag
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: AppTheme.silverLight.withOpacity(0.1),
                  border: Border.all(color: AppTheme.silverLight.withOpacity(0.3)),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '🎬 Plataforma de Vídeos',
                      style: TextStyle(
                        color: AppTheme.silverLight,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Headline
              Column(
                children: [
                  const Text(
                    'WAKE UP NOW',
                    style: TextStyle(
                      color: AppTheme.silverLight,
                      fontSize: 48,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 2,
                      height: 1.1,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Olá, $userName! Desperte o seu potencial.',
                    style: const TextStyle(
                      color: AppTheme.textSecondary,
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Description
              const SizedBox(
                width: 600,
                child: Text(
                  'Acesse conteúdo exclusivo organizado por temas e módulos. '
                  'Aprenda no seu ritmo, com qualidade profissional e suporte dedicado.',
                  style: TextStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 16,
                    height: 1.6,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 32),

              // CTA Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton.icon(
                    onPressed: () => Modular.to.navigate('/home/videos'),
                    icon: const Icon(Icons.play_arrow, size: 20),
                    label: const Text('Ver Conteúdos'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.silverLight,
                      foregroundColor: AppTheme.bgPage,
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
                      textStyle: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  OutlinedButton.icon(
                    onPressed: () => Modular.to.navigate('/home/upload'),
                    icon: const Icon(Icons.upload, size: 20),
                    label: const Text('Fazer Upload'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppTheme.silverLight,
                      side: const BorderSide(color: AppTheme.silverLight, width: 1.5),
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
                      textStyle: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 48),

              // Stats
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildStat('120+', 'Vídeos'),
                  Container(
                    width: 1,
                    height: 40,
                    margin: const EdgeInsets.symmetric(horizontal: 24),
                    color: AppTheme.border,
                  ),
                  _buildStat('8', 'Módulos'),
                  Container(
                    width: 1,
                    height: 40,
                    margin: const EdgeInsets.symmetric(horizontal: 24),
                    color: AppTheme.border,
                  ),
                  _buildStat('3.400+', 'Alunos'),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStat(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: AppTheme.silverLight,
            fontSize: 28,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            color: AppTheme.textSecondary,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Widget _buildFeatures() {
    return Container(
      padding: const EdgeInsets.all(AppTheme.spacing2xl),
      child: Column(
        children: [
          // Section Heading
          const Column(
            children: [
              Text(
                'Por que escolher a plataforma?',
                style: TextStyle(
                  color: AppTheme.textPrimary,
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 12),
              Text(
                'Tudo que você precisa para evoluir, em um só lugar.',
                style: TextStyle(
                  color: AppTheme.textSecondary,
                  fontSize: 16,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
          const SizedBox(height: 48),

          // Features Grid
          LayoutBuilder(
            builder: (context, constraints) {
              return Wrap(
                spacing: 24,
                runSpacing: 24,
                alignment: WrapAlignment.center,
                children: [
                  _buildFeatureCard(
                    icon: '🎯',
                    title: 'Conteúdo por Módulos',
                    description: 'Vídeos organizados por tema e módulo para uma jornada de aprendizado estruturada e progressiva.',
                  ),
                  _buildFeatureCard(
                    icon: '🔒',
                    title: 'Acesso Seguro',
                    description: 'Plataforma com autenticação JWT protegida. Apenas alunos cadastrados têm acesso.',
                  ),
                  _buildFeatureCard(
                    icon: '📱',
                    title: 'Multi-dispositivo',
                    description: 'Assista de onde quiser — desktop, tablet ou celular.',
                  ),
                  _buildFeatureCard(
                    icon: '⚡',
                    title: 'Alta Performance',
                    description: 'Vídeos otimizados para streaming rápido em qualquer conexão.',
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCard({
    required String icon,
    required String title,
    required String description,
  }) {
    return Container(
      width: 280,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.bgSurface,
        border: Border.all(color: AppTheme.border),
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            icon,
            style: const TextStyle(fontSize: 40),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(
              color: AppTheme.textSecondary,
              fontSize: 14,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
