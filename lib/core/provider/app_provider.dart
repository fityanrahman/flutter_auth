import 'package:flutter_bloc/flutter_bloc.dart';

class AppProvider {
  AppProvider._();

  static List<BlocProvider> providers() => [
    // BlocProvider<SomethingBloc>(create: (context) => SomethingBloc()),
  ];
}
