import 'package:sharable_bloc_logic/parts/part_state_mixin.dart';

class CarGarageState implements HasPartsState<CarGarageState> {
  int maxCarCapacity;
  int currentNoOfCars;

  CarGarageState({
    this.currentNoOfCars = 0,
    this.maxCarCapacity = 10,
    this.parts = const []
  });
  
  @override
  List<String> parts;
}