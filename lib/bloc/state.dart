class CounterState{
  final int counterValue;

  CounterState(this.counterValue);

  bool isFive() => counterValue == 5;
  bool isEven() => counterValue % 2 == 0;

  @override
  String toString() {
    return 'CounterState(counterValue: $counterValue, isEven: ${isEven()})';
  }
}