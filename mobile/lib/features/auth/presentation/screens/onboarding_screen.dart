import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/design_tokens.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<_OnboardingPage> _pages = const [
    _OnboardingPage(
      icon: Icons.visibility_rounded,
      iconBg: AppColors.primary,
      title: 'Toma el control\nde tus finanzas',
      subtitle: 'Todo lo que necesitas para organizar,\nplanificar y alcanzar tus metas.',
      feature1Icon: Icons.bar_chart_rounded,
      feature1: 'Visión clara',
      feature1Desc: 'Entiende tu dinero en un solo lugar.',
      feature2Icon: Icons.lightbulb_outline_rounded,
      feature2: 'Decisiones inteligentes',
      feature2Desc: 'Planifica y mejora tus hábitos financieros.',
      feature3Icon: Icons.self_improvement_rounded,
      feature3: 'Tranquilidad financiera',
      feature3Desc: 'Alcanza tus metas con confianza.',
    ),
    _OnboardingPage(
      icon: Icons.calendar_month_rounded,
      iconBg: AppColors.info,
      title: 'Nunca olvides\nun pago',
      subtitle: 'Tu calendario de pagos siempre\nactualizado y a la mano.',
      feature1Icon: Icons.notifications_outlined,
      feature1: 'Recordatorios',
      feature1Desc: 'Alertas antes de cada vencimiento.',
      feature2Icon: Icons.check_circle_outline_rounded,
      feature2: 'Seguimiento',
      feature2Desc: 'Marca pagos y lleva un historial claro.',
      feature3Icon: Icons.trending_down_rounded,
      feature3: 'Sin recargos',
      feature3Desc: 'Evita mora y cargos innecesarios.',
    ),
    _OnboardingPage(
      icon: Icons.group_rounded,
      iconBg: AppColors.workspace,
      title: 'Organiza gastos\ncompartidos',
      subtitle: 'Crea espacios de trabajo para parejas,\namigos o familia.',
      feature1Icon: Icons.link_rounded,
      feature1: 'Invita fácil',
      feature1Desc: 'Comparte con un enlace en segundos.',
      feature2Icon: Icons.call_split_rounded,
      feature2: 'División equitativa',
      feature2Desc: 'Divide gastos en partes iguales.',
      feature3Icon: Icons.lock_outline_rounded,
      feature3: 'Privacidad',
      feature3Desc: 'Tus finanzas personales, separadas.',
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundScreen,
      body: SafeArea(
        child: Column(
          children: [
            // Skip button
            Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl, vertical: AppSpacing.base),
                child: GestureDetector(
                  onTap: () => context.go('/login'),
                  child: Text(
                    'Saltar',
                    style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textTertiary),
                  ),
                ),
              ),
            ),

            // Pages
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (i) => setState(() => _currentPage = i),
                itemCount: _pages.length,
                itemBuilder: (context, index) => _buildPage(_pages[index]),
              ),
            ),

            // Dots + Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl, vertical: AppSpacing.xl),
              child: Column(
                children: [
                  // Dots
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(_pages.length, (i) => _buildDot(i)),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  // Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_currentPage < _pages.length - 1) {
                          _pageController.nextPage(
                            duration: const Duration(milliseconds: 350),
                            curve: Curves.easeInOut,
                          );
                        } else {
                          context.go('/login');
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppRadius.button),
                        ),
                      ),
                      child: Text(
                        _currentPage < _pages.length - 1 ? 'Siguiente' : 'Comenzar',
                        style: AppTextStyles.button,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPage(_OnboardingPage page) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Ilustración
          Center(
            child: Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                color: AppColors.primarySoft,
                shape: BoxShape.circle,
              ),
              child: Icon(page.icon, size: 72, color: page.iconBg),
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),

          // Título
          Text(page.title, style: AppTextStyles.h1),
          const SizedBox(height: AppSpacing.sm),
          Text(page.subtitle, style: AppTextStyles.body.copyWith(color: AppColors.textSecondary)),

          const SizedBox(height: AppSpacing.xxl),

          // Features
          _buildFeatureRow(page.feature1Icon, page.feature1, page.feature1Desc),
          const SizedBox(height: AppSpacing.base),
          _buildFeatureRow(page.feature2Icon, page.feature2, page.feature2Desc),
          const SizedBox(height: AppSpacing.base),
          _buildFeatureRow(page.feature3Icon, page.feature3, page.feature3Desc),
        ],
      ),
    );
  }

  Widget _buildFeatureRow(IconData icon, String title, String desc) {
    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: AppColors.primarySoft,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: AppColors.primary, size: 18),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppTextStyles.bodyMedium),
              Text(desc, style: AppTextStyles.caption),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDot(int index) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: _currentPage == index ? 24 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: _currentPage == index ? AppColors.primary : AppColors.border,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}

class _OnboardingPage {
  final IconData icon;
  final Color iconBg;
  final String title;
  final String subtitle;
  final IconData feature1Icon;
  final String feature1;
  final String feature1Desc;
  final IconData feature2Icon;
  final String feature2;
  final String feature2Desc;
  final IconData feature3Icon;
  final String feature3;
  final String feature3Desc;

  const _OnboardingPage({
    required this.icon,
    required this.iconBg,
    required this.title,
    required this.subtitle,
    required this.feature1Icon,
    required this.feature1,
    required this.feature1Desc,
    required this.feature2Icon,
    required this.feature2,
    required this.feature2Desc,
    required this.feature3Icon,
    required this.feature3,
    required this.feature3Desc,
  });
}
