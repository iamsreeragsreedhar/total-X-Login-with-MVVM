import 'package:flutter/material.dart';
import 'package:flutter_application_1/feature/login/viewmodel/auth_bloc/auth/auth_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: 72,
            left: 16,
            width: 251,
            height: 22,
            child: Text(
              'Login or create an Account',
              style: const TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(0xFF333333),
                height: 1.0,
              ),
            ),
          ),
          Positioned(
            top: 178,
            left: 116,
            width: 128,
            height: 74,
            child: Column(
              children: [
                Text(
                  "Welcome",
                  style: TextStyle(
                    fontSize: 26,
                    color: Color(0xFF05609A),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                // SizedBox(height: 8),
                Text(
                  "TOTAL-X",
                  style: TextStyle(
                    fontSize: 26,
                    color: Color(0xFF05609A),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            width: 298,
            height: 234.4,
            top: 282.8,
            left: 31,
            child: Image.asset("assets/logo/logo.png"),
          ),

          BlocConsumer<AuthBloc, AuthState>(
            listener: (context, state) {
              if (state.loadingStatus == AuthLoadingStatus.success) {
                context.go('/home');
              } else if (state.loadingStatus == AuthLoadingStatus.error) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.msg)));
              }
            },
            builder: (context, state) {
              return Positioned(
                width: 328,
                height: 48,
                top: 580,
                left: 16,
                child: Material(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {
                      context.read<AuthBloc>().add(const AuthEvent.googleSignIn());
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0x66000000), width: 1),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset("assets/logo/googlelogo.png", height: 24, width: 24),
                          const SizedBox(width: 8),
                          const Text(
                            "Continue With Google",
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFF000000),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
          Positioned(
            width: 328,
            height: 26,
            top: 642,
            left: 16,
            child: Text.rich(
              TextSpan(
                style: const TextStyle(
                  fontSize: 11,
                  color: Color.fromARGB(255, 16, 14, 14),
                  fontFamily: 'Montserrat',
                ),
                children: [
                  const TextSpan(text: 'By Continuing, I agree to TotalX\'s '),
                  TextSpan(
                    text: 'Terms and conditions',
                    style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.w600),
                  ),
                  const TextSpan(text: ' & '),
                  TextSpan(
                    text: 'Privacy Policy',
                    style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
