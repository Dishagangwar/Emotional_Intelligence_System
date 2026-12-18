# Emostate (Flutter app)

The app for the Emotional Intelligence System: write a short reflection, add a
few context signals, and get a reading with a suggested next step.

## Run

```bash
flutter pub get
flutter run
```

It works offline by default. For accounts and saved history, see the Supabase
steps in the [project README](../README.md).

## Layout

| Path | Contents |
| --- | --- |
| `lib/screens/` | Check-in, Practice and Insights tabs, plus the account sheet |
| `lib/services/` | On-device engine, CSV loading and Supabase access |
| `lib/models/` | Input, result and saved check-in types |
| `lib/theme/` | Colour, type, spacing and motion tokens |
| `lib/widgets/ui/` | Shared components, including the animations in `motion.dart` |
| `supabase/schema.sql` | Database table and row-level security policies |

## Engine

How a reading is produced is described in [docs/engine.md](docs/engine.md).

## Test

```bash
flutter analyze
flutter test
```

## Motion

Entrances use `Reveal`, tab switches use `TabTransition`, and sheets and dialogs
use `emoModalStyle`. All of them, and the navigation bar, honour the system
"reduce motion" setting.
