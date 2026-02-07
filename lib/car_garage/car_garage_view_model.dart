import 'dart:developer';

import 'package:sharable_bloc_logic/car_garage/car_garage_state.dart';
import 'package:bloc/bloc.dart';
import 'package:sharable_bloc_logic/parts/part_view_model_mixin.dart';

class CarGarageViewModel extends Cubit<CarGarageState> with PartsMixin<CarGarageState> {
  CarGarageViewModel() : super(CarGarageState());

  void canReplaceBrakes() {
    bool canRepair = state.parts
        .where((p) => p.toLowerCase() == 'brake pads')
        .isNotEmpty;
    if (canRepair) {
      log('Can replace car brake pads');
    } else {
      log('Cannot replace car brake pads');
    }
  }

  void addCarToGarage() {
    if ((state.currentNoOfCars + 1) > state.maxCarCapacity) {
      log('Garage maxed out');
      return;
    }
    state.currentNoOfCars++;
    emit(state);
  }

  void returnCar() {
    if (state.currentNoOfCars == 0) {
      log('Garage already empty');
      return;
    }
    state.currentNoOfCars--;
    emit(state);
  }
}
