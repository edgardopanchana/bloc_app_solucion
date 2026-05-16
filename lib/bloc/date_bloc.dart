import 'package:bloc/bloc.dart';
import 'package:bloc_app_solucion/services/app_service.dart';

abstract class DateEvent {}

class DateRequested extends DateEvent {}

abstract class DateState {}

class DateInitial extends DateState {}

class DateLoadInProgress extends DateState {}

class DateLoadSuccess extends DateState {
  final String date;

  DateLoadSuccess(this.date);
}

class DateLoadFailure extends DateState {}

class DateBloc extends Bloc<DateEvent, DateState> {
  final AppService appService;

  DateBloc(this.appService) : super(DateInitial()) {
    on<DateRequested>(_onDateRequested);
  }

  void _onDateRequested(DateRequested event, Emitter<DateState> emit) {
    emit(DateLoadInProgress());
    try {
      final currentDate = appService.execute();
      emit(DateLoadSuccess(currentDate));
    } catch (_) {
      emit(DateLoadFailure());
    }
  }
}
