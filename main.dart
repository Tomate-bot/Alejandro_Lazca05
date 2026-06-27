import 'package:flutter/material.dart';
import 'package:proyecto9ids1/login_page.dart';
import 'package:proyecto9ids1/notification_service.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await NotificationService.init();

  final FlutterLocalNotificationsPlugin plugin =
  FlutterLocalNotificationsPlugin();

  await plugin
      .resolvePlatformSpecificImplementation<
      AndroidFlutterLocalNotificationsPlugin>()
      ?.requestNotificationsPermission();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const LoginPage(),
    );
  }
}

