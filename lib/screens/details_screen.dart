import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc_app_solucion/bloc/date_bloc.dart';
import 'package:bloc_app_solucion/widgets/snack_bar_widget.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<DateBloc, DateState>(
      listener: (context, state) {
        if (state is DateLoadSuccess) {
          showSnackBar(state.date, context);
        } else if (state is DateLoadFailure) {
          showSnackBar('Error loading date', context);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Details Page',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.grey[500],
          elevation: 1,
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Center(child: Text('Welcome to our DI tutorial')),
            OutlinedButton(
              style: ButtonStyle(
                foregroundColor: WidgetStateProperty.all<Color>(Colors.black),
              ),
              onPressed: () {
                context.read<DateBloc>().add(DateRequested());
              },
              child: const Text('Get Date'),
            ),
          ],
        ),
      ),
    );
  }
}
