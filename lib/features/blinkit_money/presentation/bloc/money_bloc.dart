import 'package:flutter_bloc/flutter_bloc.dart';

part 'money_event.dart';
part 'money_state.dart';

class MoneyBloc extends Bloc<MoneyEvent, MoneyState> {
  MoneyBloc() : super(const MoneyLanding()) {
    on<MoneyStarted>(_onStarted);
    on<MoneyAddTapped>(_onAddTapped);
    on<MoneyCelebrationDone>(_onCelebrationDone);
  }

  void _onStarted(MoneyStarted event, Emitter<MoneyState> emit) {
    emit(const MoneyLanding());
  }

  void _onAddTapped(MoneyAddTapped event, Emitter<MoneyState> emit) {
    emit(const MoneyCelebrating());
  }

  void _onCelebrationDone(MoneyCelebrationDone event, Emitter<MoneyState> emit) {
    emit(const MoneyAddFlow());
  }
}
