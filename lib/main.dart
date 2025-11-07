import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';
import 'core/env/env.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env', isOptional: true);
  final env = EnvConfig.fromDotEnv(dotenv);

  runApp(
    ProviderScope(
      overrides: [envProvider.overrideWithValue(env)],
      child: const NeuroBuddyApp(),
    ),
  );
}
