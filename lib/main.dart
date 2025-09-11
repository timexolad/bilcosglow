import 'package:bilcosglow/core/theme/theme.dart';

import 'package:bilcosglow/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:bilcosglow/features/auth/presentation/pages/login_page.dart';
import 'package:bilcosglow/features/services/presentation/pages/services_page.dart';
import 'package:bilcosglow/init_dependencies.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDependencies();
  runApp(
    MultiBlocProvider(
      providers: [BlocProvider(create: (_) => serviceLocator<AuthBloc>())],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BilcosGlow',
      theme: AppTheme.darkThemeMode,
      home: const ServicesPage(),
    );
  }
}
