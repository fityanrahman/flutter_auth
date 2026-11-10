import 'package:flutter/material.dart';
import 'package:flutter_auth/core/config/app_routes.dart';
import 'package:flutter_auth/feature/home/model/profile_model.dart';
import 'package:flutter_auth/feature/home/viewmodel/cubit/profile_cubit.dart';
import 'package:flutter_auth/feature/login/viewmodel/cubit/login_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.profile});

  final ProfileModel profile;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Auth'),
        actions: [
          IconButton(
            tooltip: 'Reload profile',
            icon: const Icon(Icons.refresh),
            onPressed: () => context.read<ProfileCubit>().getProfile(),
          ),
          IconButton(
            tooltip: 'Logout',
            icon: const Icon(Icons.logout),
            onPressed: () async {
              final loginCubit = context.read<LoginCubit>();
              final profileCubit = context.read<ProfileCubit>();

              await loginCubit.logout();
              profileCubit.reset();

              if (context.mounted) context.goNamed(AppRoutes.login);
            },
          ),
        ],
      ),
      body: Center(child: Text("Welcome back, ${profile.firstName}")),
    );
  }
}
