import 'package:flutter/material.dart';
import 'package:flutter_auth/core/config/app_routes.dart';
import 'package:flutter_auth/feature/login/viewmodel/cubit/login_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkSession());
  }

  Future<void> _checkSession() async {
    final hasSession = await context.read<LoginCubit>().restoreSession();

    // Small delay so the splash is visible while the storage is read.
    await Future<void>.delayed(const Duration(milliseconds: 600));
    if (!mounted) return;

    context.goNamed(hasSession ? AppRoutes.home : AppRoutes.login);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.key, size: 64, color: Colors.blue),
              SizedBox(height: 24),
              Text(
                'Flutter Auth',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),

              SizedBox(height: 48),
              CircularProgressIndicator(),
            ],
          ),
        ),
      ),
    );
  }
}
