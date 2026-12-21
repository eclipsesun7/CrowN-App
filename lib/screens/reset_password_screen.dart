
import 'package:flutter/material.dart';
import '../app_colors.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() =>
      _ResetPasswordScreenState();
}

class _ResetPasswordScreenState
    extends State<ResetPasswordScreen> {
  final emailController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: crownLilac,
      appBar: AppBar(
        title: const Text('Şifremi Unuttum'),
        backgroundColor: crownLilac,
        foregroundColor: crownPurple,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Icon(
                Icons.lock_reset,
                size: 80,
                color: crownPurple,
              ),
              const SizedBox(height: 20),
              const Text(
                'Şifreni yenile',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: crownPurple,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'E-posta adresini girerek şifre yenileme '
                    'işlemine başlayabilirsin.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: 'E-posta adresin',
                  prefixIcon: const Icon(Icons.email_outlined),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: crownPurple,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    final email = emailController.text.trim();

                    if (!email.contains('@') ||
                        !email.contains('.')) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Lütfen geçerli bir e-posta gir.',
                          ),
                        ),
                      );
                      return;
                    }

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'E-posta kontrol edildi. Şifre yenileme '
                              'servisi henüz bağlanmadı.',
                        ),
                      ),
                    );
                  },
                  child: const Text(
                    'YENİLEME İSTEĞİ GÖNDER',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
