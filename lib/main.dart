import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_faysal_game/core/utils/helpers.dart';
import 'package:flutter_faysal_game/presentation/providers/auth_provider.dart';
import 'package:flutter_faysal_game/presentation/screens/auth/sign_in_screen.dart';
import 'package:provider/provider.dart';
import 'core/di/injection_container.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await configureDependencies(); // GetIt + Injectable setup
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844), // iPhone 12 size (example)
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_) => getIt<AuthProvider>()),
          ],
          child: MaterialApp(
            navigatorKey: Helpers.navigatorKey,
            title: 'Flame Game Auth',
            theme: ThemeData.dark(),
            home: child,
          ),
        );
      },
      child: const LoginScreen(),
    );
  }
}
