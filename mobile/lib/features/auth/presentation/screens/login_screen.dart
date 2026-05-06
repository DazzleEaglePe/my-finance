import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/design_tokens.dart';
import '../../../../shared/widgets/app_text_field.dart';
import '../../../../shared/widgets/app_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;
  bool _rememberMe = false;
  late AnimationController _animController;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(vsync: this, duration: const Duration(milliseconds: 600));
    _fadeAnim = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: _animController, curve: Curves.easeOut));
    _slideAnim = Tween<Offset>(begin: const Offset(0, 0.06), end: Offset.zero).animate(CurvedAnimation(parent: _animController, curve: Curves.easeOut));
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 2));
    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundScreen,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnim,
          child: SlideTransition(
            position: _slideAnim,
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl, vertical: AppSpacing.xl),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: AppSpacing.xl),

                  // Logo
                  Center(child: _buildBrand()),
                  const SizedBox(height: AppSpacing.xxl),
                  const SizedBox(height: AppSpacing.sm),

                  Text('Bienvenido de nuevo 👋', style: AppTextStyles.h1),
                  const SizedBox(height: AppSpacing.xs),
                  Text('Inicia sesión para continuar.', style: AppTextStyles.body.copyWith(color: AppColors.textSecondary)),

                  const SizedBox(height: AppSpacing.xl),

                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        AppTextField(
                          label: 'Correo electrónico',
                          hint: 'laura@email.com',
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          prefixIcon: const Icon(Icons.mail_outline_rounded, color: AppColors.textTertiary, size: 20),
                          validator: (v) {
                            if (v == null || v.isEmpty) return 'Ingresa tu correo';
                            if (!v.contains('@')) return 'Correo inválido';
                            return null;
                          },
                        ),
                        const SizedBox(height: AppSpacing.base),
                        AppTextField(
                          label: 'Contraseña',
                          hint: 'Ingresa tu contraseña',
                          controller: _passwordController,
                          obscureText: true,
                          prefixIcon: const Icon(Icons.lock_outline_rounded, color: AppColors.textTertiary, size: 20),
                          validator: (v) {
                            if (v == null || v.isEmpty) return 'Ingresa tu contraseña';
                            if (v.length < 6) return 'Mínimo 6 caracteres';
                            return null;
                          },
                        ),
                        const SizedBox(height: AppSpacing.md),

                        // Recordarme + Olvidé contraseña
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: Checkbox(
                                    value: _rememberMe,
                                    onChanged: (v) => setState(() => _rememberMe = v ?? false),
                                    activeColor: AppColors.primary,
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.sm),
                                Text('Recordarme', style: AppTextStyles.caption),
                              ],
                            ),
                            GestureDetector(
                              onTap: () => context.push('/forgot-password'),
                              child: Text('¿Olvidaste tu contraseña?', style: AppTextStyles.captionMedium.copyWith(color: AppColors.primary)),
                            ),
                          ],
                        ),

                        const SizedBox(height: AppSpacing.xl),
                        AppButton(label: 'Iniciar sesión', isLoading: _isLoading, onPressed: _handleLogin),
                        const SizedBox(height: AppSpacing.xl),

                        // Divisor
                        _buildDivider('o continúa con'),
                        const SizedBox(height: AppSpacing.base),

                        // Social buttons
                        Row(
                          children: [
                            Expanded(child: _buildSocialButton(Icons.g_mobiledata_rounded, 'Google', Colors.red)),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(child: _buildSocialButton(Icons.apple_rounded, 'Apple', Colors.black)),
                          ],
                        ),

                        const SizedBox(height: AppSpacing.xl),

                        // Ir a Registro
                        Center(
                          child: RichText(
                            text: TextSpan(
                              style: AppTextStyles.body.copyWith(color: AppColors.textSecondary),
                              children: [
                                const TextSpan(text: '¿No tienes cuenta? '),
                                WidgetSpan(
                                  child: GestureDetector(
                                    onTap: () => context.push('/register'),
                                    child: Text('Regístrate', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.primary)),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xl),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBrand() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [AppColors.primary, AppColors.primaryLight], begin: Alignment.topLeft, end: Alignment.bottomRight),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(Icons.bar_chart_rounded, color: Colors.white, size: 20),
        ),
        const SizedBox(width: 8),
        RichText(
          text: const TextSpan(children: [
            TextSpan(text: 'Mis', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400, color: AppColors.textPrimary)),
            TextSpan(text: 'Finanzas', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.primary)),
          ]),
        ),
      ],
    );
  }

  Widget _buildDivider(String text) {
    return Row(
      children: [
        const Expanded(child: Divider(color: AppColors.border)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: Text(text, style: AppTextStyles.caption),
        ),
        const Expanded(child: Divider(color: AppColors.border)),
      ],
    );
  }

  Widget _buildSocialButton(IconData icon, String label, Color iconColor) {
    return OutlinedButton.icon(
      onPressed: () {},
      icon: Icon(icon, color: iconColor, size: 20),
      label: Text(label, style: AppTextStyles.bodyMedium),
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.textPrimary,
        side: const BorderSide(color: AppColors.border),
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.button)),
        backgroundColor: AppColors.backgroundSurface,
      ),
    );
  }
}
