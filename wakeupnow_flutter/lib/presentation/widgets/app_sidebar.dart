import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';
import '../../core/theme/app_theme.dart';
import '../../core/services/service_locator.dart';
import '../controllers/auth_controller.dart';

class AppSidebar extends StatelessWidget {
  const AppSidebar({super.key});

  @override
  Widget build(BuildContext context) {
    final currentRoute = Modular.to.path;
    final authController = getIt<AuthController>();

    return Container(
      width: 260,
      color: AppTheme.bgSurface,
      child: Column(
        children: [
          // Logo
          Container(
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: AppTheme.border),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    border: Border.all(color: AppTheme.silverLight.withOpacity(0.6), width: 2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.alarm,
                    size: 20,
                    color: AppTheme.silverLight.withOpacity(0.7),
                  ),
                ),
                const SizedBox(width: 12),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'WAKE UP',
                      style: TextStyle(
                        color: AppTheme.silverLight,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.5,
                      ),
                    ),
                    Text(
                      'NOW',
                      style: TextStyle(
                        color: AppTheme.silverDark,
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 2,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Menu Items
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 16),
              children: [
                _buildMenuItem(
                  icon: Icons.home_outlined,
                  label: 'Início',
                  route: '/home/',
                  isActive: currentRoute == '/home/',
                ),
                _buildMenuItem(
                  icon: Icons.video_library_outlined,
                  label: 'Vídeos',
                  route: '/home/videos',
                  isActive: currentRoute == '/home/videos',
                ),
                _buildMenuItem(
                  icon: Icons.upload_outlined,
                  label: 'Upload',
                  route: '/home/upload',
                  isActive: currentRoute == '/home/upload',
                ),
                _buildMenuItem(
                  icon: Icons.payment_outlined,
                  label: 'Pagamento',
                  route: '/home/payment',
                  isActive: currentRoute == '/home/payment',
                ),
              ],
            ),
          ),

          // Logout
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(color: AppTheme.border),
              ),
            ),
            child: ListTile(
              leading: const Icon(
                Icons.logout,
                color: AppTheme.textSecondary,
                size: 20,
              ),
              title: const Text(
                'Sair',
                style: TextStyle(
                  color: AppTheme.textSecondary,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              onTap: () async {
                await authController.logout();
                Modular.to.navigate('/');
              },
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              ),
              hoverColor: AppTheme.border,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String label,
    required String route,
    required bool isActive,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: ListTile(
        leading: Icon(
          icon,
          color: isActive ? AppTheme.silverLight : AppTheme.textSecondary,
          size: 20,
        ),
        title: Text(
          label,
          style: TextStyle(
            color: isActive ? AppTheme.silverLight : AppTheme.textSecondary,
            fontSize: 14,
            fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
        selected: isActive,
        selectedTileColor: AppTheme.silverLight.withOpacity(0.1),
        onTap: () => Modular.to.navigate(route),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        ),
        hoverColor: AppTheme.border,
      ),
    );
  }
}
