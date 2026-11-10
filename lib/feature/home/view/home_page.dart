import 'package:flutter/material.dart';
import 'package:flutter_auth/feature/home/view/home_screen.dart';
import 'package:flutter_auth/feature/home/viewmodel/cubit/profile_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  @override
  void initState() {
    super.initState();
    context.read<ProfileCubit>().getProfile();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<ProfileCubit, ProfileState>(
          builder: (context, state) {
            final status = state.status;
            switch (status) {
              case ProfileStatus.initial:
              case ProfileStatus.loading:
                return const Center(
                  child: CircularProgressIndicator(),
                );

              case ProfileStatus.success:
                return  HomeScreen(profile: state.profile!); 

              case ProfileStatus.failure:
                return Center(
                  child: Text(state.errorMessage ?? 'Failed to load profile'),
                );
            }
          },
        ),
      ),
    );
  }
}
