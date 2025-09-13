import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_auth_app/features/auth/data/firebase_auth_repo.dart';
import 'package:flutter_auth_app/features/auth/presentation/components/loading.dart';
import 'package:flutter_auth_app/features/auth/presentation/cubits/auth_cubit.dart';
import 'package:flutter_auth_app/features/auth/presentation/cubits/auth_states.dart';
import 'package:flutter_auth_app/features/auth/presentation/pages/auth_page.dart';
import 'package:flutter_auth_app/features/auth/presentation/pages/login_page.dart';
import 'package:flutter_auth_app/features/auth/presentation/pages/register_page.dart';
import 'package:flutter_auth_app/features/home/presentation/pages/home_page.dart';
import 'package:flutter_auth_app/firebase_options.dart';
import 'package:flutter_auth_app/themes/dark_mode.dart';
import 'package:flutter_auth_app/themes/light_mode.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  // firebase setup

  WidgetsFlutterBinding.ensureInitialized();
  print(DefaultFirebaseOptions.currentPlatform);
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final firebaseAuthRepoo = FirebaseAuthRepo();

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // auth cubit
        BlocProvider<AuthCubit>(
          create: (context) =>
              AuthCubit(authRepo: firebaseAuthRepoo)..checkAuth(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: lightMode,
        darkTheme: darkMode,

        // BLOC CONSUMER - Auth
        home: BlocConsumer<AuthCubit, AuthStates>(
          builder: (context, state) {
            print(state);
            // Unauthenticated -> auth page (login/register)
            if (state is Unauthenticated) {
              return const AuthPage();
            }

            // authenticated -> home page
            if (state is Authenticated) {
              return const HomePage();
            }
            // looading...
            else {
              return const LoadingScreen();
            }
          },
          listener: (context, state) {
            if (state is AuthErrors) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
        ),
      ),
    );
  }
}
