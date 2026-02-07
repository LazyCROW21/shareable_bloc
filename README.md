This repository demonstrates how to implement reusable, mini BLoC (Cubit)
components that can be developed and tested independently and then merged
into a larger application's main BLoC hierarchy.

Key points:

- Reusable components: The `lib/car_garage` and `lib/bike_garage` folders
	contain small, focused Cubits (`CarGarageViewModel`,
	`BikeGarageViewModel`) and their corresponding state classes. These are
	intentionally lightweight so they can be composed into a larger app.
- Composition: Each mini BLoC exposes a clear API (methods and state) so
	the host app's main BLoC or UI can integrate them without tight coupling.
- Testability: Keep logic inside the Cubits and state objects so they are
	trivial to unit test in isolation.

Getting started:

1. Inspect the example mini BLoCs in `lib/car_garage` and
	 `lib/bike_garage`.
2. Run the tests:

```bash
dart test
```

3. To reuse a mini BLoC in your app, create an instance of the Cubit and
	 provide it where needed (for example via `BlocProvider` in Flutter), or
	 forward events/state into your main BLoC.

This project is intentionally small — its purpose is to show a pattern for
building and composing reusable BLoC units that scale into larger
applications.
