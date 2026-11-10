import 'package:flutter/material.dart';
import 'package:flutter_auth/feature/home/view/home_page.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    // ProfileCubit is provided at the root level, together with LoginCubit.
    return const HomePage();
  }
}
