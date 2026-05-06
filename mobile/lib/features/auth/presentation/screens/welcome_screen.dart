import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/design_tokens.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundScreen,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl, vertical: AppSpacing.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppSpacing.xl),

              // Ilustración
              Center(
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: 160,
                      height: 160,
                      decoration: const BoxDecoration(color: AppColors.primarySoft, shape: BoxShape.circle),
                    ),
                    const Icon(Icons.celebration_rounded, size: 72, color: AppColors.primary),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.xl),

              RichText(
                text: const TextSpan(
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600, color: AppColors.textPrimary, height: 1.3),
                  children: [
                    TextSpan(text: '¡Bienvenida, Laura! 👋\n'),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'Tu cuenta está lista para ayudarte a alcanzar tus metas financieras.',
                style: AppTextStyles.body.copyWith(color: AppColors.textSecondary),
              ),

              const SizedBox(height: AppSpacing.xxl),

              Text('¿Qué quieres hacer primero?', style: AppTextStyles.h3),
              const SizedBox(height: AppSpacing.base),

              _buildActionCard(
                context,
                icon: Icons.add_circle_outline_rounded,
                title: 'Crear mi primer pago',
                subtitle: 'Registra un pago recurrente o único.',
                onTap: () => context.go('/home'),
              ),
              const SizedBox(height: AppSpacing.md),
              _buildActionCard(
                context,
                icon: Icons.swap_horiz_rounded,
                title: 'Registrar un movimiento',
                subtitle: 'Agrega un ingreso o gasto.',
                onTap: () => context.go('/home'),
              ),

              const Spacer(),

              Center(
                child: GestureDetector(
                  onTap: () => context.go('/home'),
                  child: Text(
                    'Ir al dashboard →',
                    style: AppTextStyles.bodyMedium.copyWith(color: AppColors.primary),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.base),
        decoration: BoxDecoration(
          color: AppColors.backgroundSurface,
          borderRadius: BorderRadius.circular(AppRadius.card),
          border: Border.all(color: AppColors.border),
          boxShadow: const [AppShadows.card],
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.primarySoft,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: AppColors.primary, size: 22),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTextStyles.bodyMedium),
                  Text(subtitle, style: AppTextStyles.caption),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded, color: AppColors.textTertiary),
          ],
        ),
      ),
    );
  }
}
