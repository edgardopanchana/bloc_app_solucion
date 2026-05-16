import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc_app_solucion/bloc/date_bloc.dart';
import 'package:bloc_app_solucion/widgets/snack_bar_widget.dart';
import 'package:bloc_app_solucion/screens/details_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<DateBloc, DateState>(
      listener: (context, state) {
        final route = ModalRoute.of(context);
        if (route != null && !route.isCurrent) {
          return;
        }
        if (state is DateLoadSuccess) {
          showSnackBar(state.date, context);
        } else if (state is DateLoadFailure) {
          showSnackBar('Error loading date', context);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text('FLUTTER BLOC APP', style: TextStyle(fontSize: 14)),
          backgroundColor: Colors.lightGreenAccent,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              OutlinedButton(
                style: ButtonStyle(
                  foregroundColor: WidgetStateProperty.all<Color>(Colors.black),
                ),
                onPressed: () {
                  context.read<DateBloc>().add(DateRequested());
                },
                child: const Text('Get Date'),
              ),
              const SizedBox(height: 10),
              OutlinedButton(
                style: ButtonStyle(
                  foregroundColor: WidgetStateProperty.all<Color>(Colors.black),
                ),
                onPressed: () async {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const DetailsScreen(),
                    ),
                  );
                },
                child: const Text('Details page'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
