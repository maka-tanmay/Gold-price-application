import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/home_screen.dart';
import 'services/data_service.dart';
import 'utils/constants.dart';

import 'package:firebase_core/firebase_core.dart'; // import firebase_core
import 'firebase_options.dart'; // import firebase_options
import 'services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await NotificationService().initialize();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<DataService>(
          create: (_) => DataService(),
        ),
      ],
      child: MaterialApp(
        title: 'Tammewar Jewellers',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          primaryColor: AppColors.primaryGold,
          scaffoldBackgroundColor: AppColors.background,
          useMaterial3: true,
          colorScheme: ColorScheme.dark(
            primary: AppColors.primaryGold,
            secondary: AppColors.primarySilver,
            surface: AppColors.surface,
          ),
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
