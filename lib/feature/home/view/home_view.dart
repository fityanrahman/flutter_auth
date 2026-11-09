import 'package:flutter/material.dart';
import 'package:flutter_auth/feature/home/model/api/profile_api.dart';
import 'package:flutter_auth/feature/home/view/home_page.dart';
import 'package:flutter_auth/feature/home/viewmodel/cubit/profile_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ProfileCubit(api: ProfileApi()),
      child: HomePage(),
    );
  }
}
