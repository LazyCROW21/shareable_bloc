import 'package:bloc/bloc.dart';
import 'package:sharable_bloc_logic/parts/part_state_mixin.dart';

// 2. The Mixin (The "Micro Bloc")
// S = The specific State class (e.g., HomeState)
mixin PartsMixin<S extends HasPartsState<S>> on Cubit<S> {
  // This looks and acts just like a normal Cubit method!
  void loadParts() {
    // 1. Access state freely
    if (state.parts.isNotEmpty) return;

    // 2. Perform logic
    final newParts = ['Engine', 'Wheel', 'Seat'];

    // 3. Update state
    // We use the interface method to create the new state safely
    state.parts = newParts;
    emit(state);
  }
}
