import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/app_theme.dart';
import 'data/repositories/photo_repository.dart';
import 'data/services/api_service.dart';
import 'presentation/bloc/auth/auth_bloc.dart';
import 'presentation/bloc/home/home_bloc.dart';
import 'presentation/screens/login/login_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(
          create: (context) => PhotoRepository(
            apiService: ApiService(),
          ),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => AuthBloc(),
          ),
          BlocProvider(
            create: (context) => HomeBloc(
              photoRepository: context.read<PhotoRepository>(),
            ),
          ),
        ],
        child: MaterialApp(
          title: 'Flutter Assignment',
          theme: AppTheme.lightTheme,
          home: const LoginScreen(),
          debugShowCheckedModeBanner: false,
        ),
      ),
    );
  }
}
