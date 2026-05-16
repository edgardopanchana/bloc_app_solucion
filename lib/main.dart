import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc_app_solucion/bloc/date_bloc.dart';
import 'package:bloc_app_solucion/screens/home_screen.dart';
import 'package:bloc_app_solucion/services/app_service.dart';

void main() {
  runApp(
    BlocProvider(create: (_) => DateBloc(AppService()), child: const MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
