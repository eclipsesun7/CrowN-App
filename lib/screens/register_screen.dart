
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../app_colors.dart';
import '../widgets/crow_logo.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final formKey = GlobalKey<FormState>();

  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool hidePassword = true;
  bool hideConfirmPassword = true;
  bool isLoading = false;

  // Android emülatöründen bilgisayardaki XAMPP sunucusuna erişim adresi.
  final Uri registerUrl =
  Uri.parse('http://10.0.2.2/crown_api/register.php');

  @override
  void dispose() {
    usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  void showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> registerUser() async {
    if (!formKey.currentState!.validate()) return;

    setState(() {
      isLoading = true;
    });

    try {
      final response = await http
          .post(
        registerUrl,
        headers: {
          'Content-Type': 'application/json; charset=UTF-8',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'username': usernameController.text.trim(),
          'email': emailController.text.trim(),
          'password': passwordController.text,
        }),
      )
          .timeout(const Duration(seconds: 15));

      final dynamic decoded = jsonDecode(response.body);

      if (!mounted) return;

      if (response.statusCode >= 200 &&
          response.statusCode < 300 &&
          decoded is Map<String, dynamic> &&
          decoded['success'] == true) {
        showMessage('Hesabın başarıyla oluşturuldu!');

        Navigator.pop(context);
      } else {
        final message = decoded is Map<String, dynamic>
            ? decoded['message']?.toString()
            : null;

        showMessage(
          message ?? 'Kayıt başarısız. Lütfen tekrar dene.',
        );
      }
    } catch (e) {
      showMessage(
        'Sunucuya bağlanılamadı. Apache ve MySQL durumunu '
            'kontrol et. Ayrıntı: $e',
      );
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: crownLilac,
      appBar: AppBar(
        title: const Text('Kayıt Ol'),
        backgroundColor: crownLilac,
        foregroundColor: crownPurple,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                const CrowLogo(pixelSize: 9),
                const SizedBox(height: 24),

                const Text(
                  'CROWN APP',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 3,
                    color: crownPurple,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Yeni hesabını oluştur.',
                  style: TextStyle(color: crownPurple),
                ),

                const SizedBox(height: 28),

                buildField(
                  controller: usernameController,
                  label: 'Kullanıcı adı',
                  icon: Icons.person_outline,
                ),

                const SizedBox(height: 16),

                buildField(
                  controller: emailController,
                  label: 'E-posta',
                  icon: Icons.email_outlined,
                  email: true,
                ),

                const SizedBox(height: 16),

                buildField(
                  controller: passwordController,
                  label: 'Şifre',
                  icon: Icons.lock_outline,
                  password: true,
                ),

                const SizedBox(height: 16),

                buildField(
                  controller: confirmPasswordController,
                  label: 'Şifreyi tekrar gir',
                  icon: Icons.lock_reset,
                  confirmPassword: true,
                ),

                const SizedBox(height: 24),

                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: crownPurple,
                      foregroundColor: Colors.white,
                      disabledBackgroundColor:
                      crownPurple.withValues(alpha: 0.6),
                    ),
                    onPressed: isLoading ? null : registerUser,
                    child: isLoading
                        ? const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                        : const Text('HESAP OLUŞTUR'),
                  ),
                ),

                const SizedBox(height: 16),

                TextButton(
                  onPressed: isLoading
                      ? null
                      : () => Navigator.pop(context),
                  child: const Text('Giriş ekranına dön'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool email = false,
    bool password = false,
    bool confirmPassword = false,
  }) {
    final bool hidden = password
        ? hidePassword
        : confirmPassword
        ? hideConfirmPassword
        : false;

    return TextFormField(
      controller: controller,
      obscureText: password || confirmPassword ? hidden : false,
      keyboardType: email
          ? TextInputType.emailAddress
          : TextInputType.text,
      autocorrect: !email && !password && !confirmPassword,
      enableSuggestions: !password && !confirmPassword,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        suffixIcon: password || confirmPassword
            ? IconButton(
          icon: Icon(
            hidden ? Icons.visibility : Icons.visibility_off,
          ),
          onPressed: () {
            setState(() {
              if (password) {
                hidePassword = !hidePassword;
              } else {
                hideConfirmPassword = !hideConfirmPassword;
              }
            });
          },
        )
            : null,
      ),
      validator: (value) {
        final text = value?.trim() ?? '';

        if (text.isEmpty) {
          return 'Bu alan boş bırakılamaz.';
        }

        if (email && text.length > 255) {
          return 'E-posta adresi çok uzun.';
        }

        if (email &&
            (!text.contains('@') ||
                !text.contains('.') ||
                text.startsWith('@'))) {
          return 'Geçerli bir e-posta gir.';
        }

        if (!email && !password && !confirmPassword &&
            text.length > 50) {
          return 'Kullanıcı adı en fazla 50 karakter olabilir.';
        }

        if ((password || confirmPassword) &&
            (value ?? '').length < 8) {
          return 'Şifre en az 8 karakter olmalı.';
        }

        if (confirmPassword &&
            value != passwordController.text) {
          return 'Şifreler birbiriyle aynı değil.';
        }

        return null;
      },
    );
  }
}
