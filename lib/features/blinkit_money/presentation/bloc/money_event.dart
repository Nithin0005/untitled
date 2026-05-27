part of 'money_bloc.dart';

abstract class MoneyEvent {
  const MoneyEvent();
}

class MoneyStarted extends MoneyEvent {
  const MoneyStarted();
}

class MoneyAddTapped extends MoneyEvent {
  const MoneyAddTapped();
}

class MoneyCelebrationDone extends MoneyEvent {
  const MoneyCelebrationDone();
}
