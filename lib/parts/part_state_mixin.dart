// 1. The Interface
// Any state that wants 'Parts' functionality must implement this.
abstract class HasPartsState<T> {
  late List<String> parts; // The data
}