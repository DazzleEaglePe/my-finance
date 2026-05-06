import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/design_tokens.dart';
import '../../../../shared/widgets/app_text_field.dart';
import '../../../../shared/widgets/app_button.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _isLoading = false;
  bool _acceptTerms = false;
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
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> _handleRegister() async {
    if (!_formKey.currentState!.validate()) return;
    if (!_acceptTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Debes aceptar los términos y condiciones')),
      );
      return;
    }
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
                  // Back + Logo
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => context.pop(),
                        child: Container(
                          padding: const EdgeInsets.all(AppSpacing.sm),
                          decoration: BoxDecoration(
                            color: AppColors.backgroundSurface,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: const Icon(Icons.arrow_back_rounded, color: AppColors.textPrimary, size: 20),
                        ),
                      ),
                      const Spacer(),
                      _buildBrand(),
                    ],
                  ),

                  const SizedBox(height: AppSpacing.xl),
                  Text('Crea tu cuenta', style: AppTextStyles.h1),
                  const SizedBox(height: AppSpacing.xs),
                  Text('Es rápido, seguro y gratis.', style: AppTextStyles.body.copyWith(color: AppColors.textSecondary)),

                  const SizedBox(height: AppSpacing.xl),

                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        AppTextField(
                          label: 'Nombre completo',
                          hint: 'Laura González',
                          controller: _nameController,
                          keyboardType: TextInputType.name,
                          prefixIcon: const Icon(Icons.person_outline_rounded, color: AppColors.textTertiary, size: 20),
                          validator: (v) {
                            if (v == null || v.isEmpty) return 'Ingresa tu nombre';
                            if (v.length < 2) return 'Nombre muy corto';
                            return null;
                          },
                        ),
                        const SizedBox(height: AppSpacing.base),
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
                          hint: '••••••••',
                          controller: _passwordController,
                          obscureText: true,
                          prefixIcon: const Icon(Icons.lock_outline_rounded, color: AppColors.textTertiary, size: 20),
                          validator: (v) {
                            if (v == null || v.isEmpty) return 'Ingresa una contraseña';
                            if (v.length < 6) return 'Mínimo 6 caracteres';
                            return null;
                          },
                        ),
                        const SizedBox(height: AppSpacing.base),
                        AppTextField(
                          label: 'Confirmar contraseña',
                          hint: '••••••••',
                          controller: _confirmController,
                          obscureText: true,
                          prefixIcon: const Icon(Icons.lock_outline_rounded, color: AppColors.textTertiary, size: 20),
                          validator: (v) {
                            if (v == null || v.isEmpty) return 'Confirma tu contraseña';
                            if (v != _passwordController.text) return 'Las contraseñas no coinciden';
                            return null;
                          },
                        ),

                        const SizedBox(height: AppSpacing.base),

                        // Checkbox Términos
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              height: 20,
                              width: 20,
                              child: Checkbox(
                                value: _acceptTerms,
                                onChanged: (v) => setState(() => _acceptTerms = v ?? false),
                                activeColor: AppColors.primary,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Expanded(
                              child: RichText(
                                text: TextSpan(
                                  style: AppTextStyles.caption,
                                  children: [
                                    const TextSpan(text: 'Acepto los '),
                                    TextSpan(text: 'Términos y Condiciones', style: AppTextStyles.captionMedium.copyWith(color: AppColors.primary)),
                                    const TextSpan(text: ' y la '),
                                    TextSpan(text: 'Política de Privacidad', style: AppTextStyles.captionMedium.copyWith(color: AppColors.primary)),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: AppSpacing.xl),
                        AppButton(label: 'Crear cuenta', isLoading: _isLoading, onPressed: _handleRegister),
                        const SizedBox(height: AppSpacing.xl),

                        Center(
                          child: RichText(
                            text: TextSpan(
                              style: AppTextStyles.body.copyWith(color: AppColors.textSecondary),
                              children: [
                                const TextSpan(text: '¿Ya tienes cuenta? '),
                                WidgetSpan(
                                  child: GestureDetector(
                                    onTap: () => context.pop(),
                                    child: Text('Inicia sesión', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.primary)),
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
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [AppColors.primary, AppColors.primaryLight], begin: Alignment.topLeft, end: Alignment.bottomRight),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(Icons.bar_chart_rounded, color: Colors.white, size: 18),
        ),
        const SizedBox(width: 6),
        RichText(
          text: const TextSpan(children: [
            TextSpan(text: 'Mis', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400, color: AppColors.textPrimary)),
            TextSpan(text: 'Finanzas', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.primary)),
          ]),
        ),
      ],
    );
  }
}
