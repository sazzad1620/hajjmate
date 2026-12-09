# HajjMate

HajjMate helps a Hajj group leader keep track of the Hajjis in the group. Hajjis share their location, the leader sees them on a map, and everyone gets alerts when someone enters or leaves a zone or sends an SOS.

Built with Flutter, using OOP concepts, SOLID principles, Clean Architecture and BLoC.

## Features

**Leader**
- Create a group and share its join code or QR code
- See every sharing Hajji live on the map
- Draw zones (hotel, Haram, Mina, Arafat) with a name and radius
- Get an alert when a Hajji enters or leaves a zone, or sends SOS
- Create daily tasks for the group and see who has done them
- Remove a member

**Hajji**
- Join a group with a code or by scanning the leader's QR code
- Share location in the background
- See the zones and your own position on the map
- Get zone alerts on the phone
- Send an SOS with one tap
- Check off the group's tasks
- Leave the group

**Both**
- Search for a place on the map (Nominatim, results near the map first)
- English and Bangla, switch from the top of the screen
- Works with a poor connection: retry on load failures

## OOP concepts in this project

The app is built around the four OOP pillars and the SOLID principles. Each row names the classes where it shows.

| Concept | Where it shows |
|---|---|
| **Abstraction** | Interfaces hide Firebase and plugins: `AuthRepository`, `ZoneRepository`, `LocationRepository`, `AlertRepository`, `TaskRepository`, `DeviceLocationProvider`, `GeofenceRegistry`, `Notifier`, `PlaceRepository` |
| **Inheritance** | `User` → `Leader`, `Hajji`; `Failure` → `NetworkFailure`, `AuthFailure`, `PermissionFailure`, `ValidationFailure`, `ServerFailure`, `UnknownFailure` |
| **Polymorphism** | Code works with a `User` or a `Failure` without checking the exact subclass; a `Notifier` or a repository can be swapped, for example for a fake in tests |
| **Encapsulation** | `Zone` keeps its centre and radius private, checks the radius (minimum 100 m) in its constructor and exposes `contains()`; `Task` keeps who has done it private; `Group` owns the member limit |
| **Composition** | `Zone` has a `Coordinates`; `Group` has members; BLoCs have use cases |
| **Single Responsibility** | One use case per action; a model only converts data |
| **Open/Closed** | A new `Notifier` (for example push) is added without editing existing code |
| **Liskov Substitution** | Any `ZoneRepository` implementation can replace another |
| **Interface Segregation** | Small repositories instead of one large data class |
| **Dependency Inversion** | BLoCs and use cases depend on interfaces; `get_it` connects the real classes in one file |

**Design patterns:** Repository (`ZoneRepository` and the others), Factory (`UserFactory.fromRole()`), Strategy (`Notifier`), Observer (Firestore and Realtime Database streams, BLoC states), Dependency Injection (`get_it`).

**Source locations**

| Path | Contents |
|---|---|
| `lib/src/features/auth/domain/entities/` | The `User` class hierarchy (`Leader`, `Hajji`) and `UserFactory` |
| `lib/src/features/zones/domain/` | `Zone`, which encapsulates its centre and radius, and the `ZoneRepository` interface |
| `lib/src/features/checklist/domain/entities/task.dart` | `Task`, which keeps the list of members who completed it private |
| `lib/src/core/errors/` | The `Failure` class hierarchy |
| `lib/src/config/di/` | Dependency injection, where implementations are bound to interfaces |
| `test/` | Unit tests that substitute fake implementations for the interfaces |

## Tech stack

| Area | Choice |
|---|---|
| Framework | Flutter, Dart |
| State management | `flutter_bloc`, `equatable` |
| Error handling | `dartz` (`Either<Failure, T>`) |
| Dependency injection | `get_it` |
| Routing | `go_router` |
| Backend | Firebase Auth, Cloud Firestore, Realtime Database |
| Map | `flutter_map` with OpenStreetMap, `latlong2` |
| Location and zones | `geolocator`, `native_geofence`, `flutter_foreground_task` |
| Place search | `http` with Nominatim |
| Languages | `flutter gen-l10n` (English, Bangla) |
| Tests | `flutter_test`, `mocktail` |

## Architecture

Each feature has three layers:

```
presentation (screens, BLoC)  →  domain (entities, repository interfaces, use cases)  ←  data (Firebase, HTTP)
```

The domain layer knows nothing about Flutter or Firebase. Use cases are small classes behind a common `UseCase` interface. Repositories are interfaces in the domain and are implemented in the data layer.

```
lib/src/
  config/      routes, dependency injection
  core/        failures, errors, constants, interfaces
  features/    auth, group, tracking, zones, alerts, sos, checklist,
               map, place_search, language, profile
  l10n/        English and Bangla text
  shared/      theme, shared widgets, Coordinates
```

More in [docs/TRD.md](docs/TRD.md) (architecture, OOP and SOLID mapping), [docs/PRD.md](docs/PRD.md) (scope), [docs/DESIGN.md](docs/DESIGN.md) (screens) and [docs/VIVA.md](docs/VIVA.md) (viva notes).

## Getting started

Requirements: Flutter (Dart `^3.12.2`), an Android device or emulator (iOS needs a Mac with Xcode), and a Firebase project.

```bash
flutter pub get
flutter gen-l10n
flutter run
```

### Firebase

1. Create a Firebase project and add the Android (`com.sazzad.hajjmate`) and iOS apps.
2. Enable Email/Password sign-in.
3. Create Cloud Firestore and Realtime Database.
4. Put `google-services.json` in `android/app/`.
5. Publish `firestore.rules` and `database.rules.json` from the project root.

### Release build

```bash
flutter build apk --release
```

The release build is signed with the debug key for now. Add your own signing config before publishing to a store.

## Tests

```bash
flutter analyze
flutter test
```

## Known limits

- Map tiles and place search use the public OpenStreetMap and Nominatim services, which are intended for light use.
- Background zone alerts depend on the phone's battery settings, and some phones restrict background apps by default.
