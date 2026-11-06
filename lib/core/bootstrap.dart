import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';

Future<void> bootstrap(Future<Widget> Function() builder) async {
  runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();
      // return runApp(MultiBlocProvider(providers: AppProvider.providers(), child: await builder()));
      return runApp(await builder());
    },
    (error, st) {
      log('Bootstrap error: $error', error: error, stackTrace: st);
    },
  );
}
