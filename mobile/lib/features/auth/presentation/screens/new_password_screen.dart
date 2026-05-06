import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/design_tokens.dart';
import '../../../../shared/widgets/app_text_field.dart';
import '../../../../shared/widgets/app_button.dart';

class NewPasswordScreen extends StatefulWidget {
  const NewPasswordScreen({super.key});

  @override
  State<NewPasswordScreen> createState() => _NewPasswordScreenState();
}

class _NewPasswordScreenState extends State<NewPasswordScreen> {
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  bool get _has6Chars => _passwordController.text.length >= 6;
  bool get _hasNumber => _passwordController.text.contains(RegExp(r'[0-9]'));
  bool get _hasSymbol => _passwordController.text.contains(RegExp(r'[!@#\$%^&*]'));

  @override
  void initState() {
    super.initState();
    _passwordController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundScreen,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundScreen,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => context.pop(),
          child: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.backgroundSurface,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.border),
            ),
            child: const Icon(Icons.arrow_back_rounded, color: AppColors.textPrimary, size: 20),
          ),
        ),
        title: const Text('Nueva contraseña', style: AppTextStyles.h3),
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: AppSpacing.xl),

            Container(
              width: 120,
              height: 120,
              decoration: const BoxDecoration(color: AppColors.primarySoft, shape: BoxShape.circle),
              child: const Icon(Icons.lock_open_rounded, size: 56, color: AppColors.primary),
            ),

            const SizedBox(height: AppSpacing.xl),

            Text('Crea tu nueva contraseña', style: AppTextStyles.h2, textAlign: TextAlign.center),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Elige una contraseña segura para proteger tu cuenta.',
              style: AppTextStyles.body.copyWith(color: AppColors.textSecondary),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: AppSpacing.xxl),

            AppTextField(
              label: 'Nueva contraseña',
              hint: '••••••••',
              controller: _passwordController,
              obscureText: true,
              prefixIcon: const Icon(Icons.lock_outline_rounded, color: AppColors.textTertiary, size: 20),
            ),

            const SizedBox(height: AppSpacing.base),

            // Indicadores de validación
            _buildValidationRow(_has6Chars, 'Al menos 6 caracteres'),
            const SizedBox(height: AppSpacing.xs),
            _buildValidationRow(_hasNumber, 'Incluye número o símbolo'),
            const SizedBox(height: AppSpacing.xs),
            _buildValidationRow(false, 'No puede ser igual a la anterior'),

            const SizedBox(height: AppSpacing.xxl),

            AppButton(
              label: 'Actualizar contraseña',
              isLoading: _isLoading,
              onPressed: () {
                setState(() => _isLoading = true);
                Future.delayed(const Duration(seconds: 1), () {
                  setState(() => _isLoading = false);
                  context.go('/login');
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildValidationRow(bool valid, String text) {
    return Row(
      children: [
        Icon(
          valid ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
          size: 16,
          color: valid ? AppColors.primary : AppColors.neutral,
        ),
        const SizedBox(width: AppSpacing.sm),
        Text(text, style: AppTextStyles.caption.copyWith(color: valid ? AppColors.primary : AppColors.textTertiary)),
      ],
    );
  }
}
