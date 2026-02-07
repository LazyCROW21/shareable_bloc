import 'package:sharable_bloc_logic/car_garage/car_garage_view_model.dart';

void main(List<String> arguments) {
  CarGarageViewModel carGarageViewModel = CarGarageViewModel();
  carGarageViewModel.canReplaceBrakes();
  carGarageViewModel.loadParts();
  carGarageViewModel.canReplaceBrakes();
}
