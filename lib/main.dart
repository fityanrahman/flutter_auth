import 'package:flutter/foundation.dart';
import 'package:flutter_auth/core/app.dart';
import 'package:flutter_auth/core/bootstrap.dart';

void main() {
  BindingBase.debugZoneErrorsAreFatal = true;
  bootstrap(() async {
    return const App();
  });
}
