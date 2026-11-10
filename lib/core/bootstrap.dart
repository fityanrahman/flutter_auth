import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_auth/core/provider/app_provider.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Future<void> bootstrap(Future<Widget> Function() builder) async {
  runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();
      return runApp(
        MultiBlocProvider(
          providers: AppProvider.providers(),
          child: await builder(),
        ),
      );
    },
    (error, st) {
      log('Bootstrap error: $error', error: error, stackTrace: st);
    },
  );
}
