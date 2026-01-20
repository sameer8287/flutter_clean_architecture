
part of 'counter_bloc.dart';

abstract class CounterEvents {}

class CounterIncrement extends CounterEvents {}

class CounterDecrement extends CounterEvents {}