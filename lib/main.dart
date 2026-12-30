import 'package:flutter/material.dart';

import 'constants/custom_theme.dart';
import 'helpers/di.dart';
import 'helpers/routes.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setupLocator();
  runApp(const StarterApp());
}

class StarterApp extends StatelessWidget {
  const StarterApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Coding Starter',
    debugShowCheckedModeBanner: false,
    theme: CustomTheme.light,
    darkTheme: CustomTheme.dark,
    initialRoute: Routes.home,
    onGenerateRoute: Routes.onGenerateRoute,
  );
}
