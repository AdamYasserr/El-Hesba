# Al Hesba (الحسبة)

Personal finance and financial health app for Egypt. Flutter (Android, iOS, web)
with a Supabase backend.

Arabic (right to left) is the default language, with English as a toggle.
Numbers always use Western digits.

## Stack

| Concern | Choice |
| --- | --- |
| UI | Flutter 3.50 (`material_ui`), Material 3 themed to the Al Hesba design |
| State | Riverpod 3 |
| Routing | go_router (`StatefulShellRoute` for the five tabs) |
| Backend | Supabase: Auth, Postgres with row level security |
| Localization | `flutter gen-l10n` from ARB files in `lib/l10n/` |
| Fonts | IBM Plex Sans Arabic (body), Readex Pro (headings, numbers) via `google_fonts` |
| SMS parsing | `packages/sms_parser`, pure Dart, no Flutter dependency |

## Project layout

```
lib/
  main.dart                 Supabase init, ProviderScope
  app.dart                  MaterialApp.router, theme, locale
  core/
    config/env.dart         Build-time config (dart-define)
    supabase/               Supabase client provider
    router/app_router.dart  Routes and the auth redirect
    theme/                  Colors, spacing, breakpoints, ThemeData, money format
    l10n/                   Locale provider (Arabic default)
    widgets/                Shared widgets (PageScaffold, HeroCard, EmptyState)
  shell/app_shell.dart      Responsive frame: bottom bar / rail / sidebar
  features/<feature>/
    data/                   Repositories (talk to Supabase)
    presentation/           Screens and widgets
  l10n/                     app_ar.arb (template), app_en.arb; gen/ is generated
packages/sms_parser/        Bank SMS/notification parser + tests
supabase/migrations/        SQL migrations
```

Feature folders: `auth`, `home`, `add_entry`, `budget`, `goals`, `plan`.

## Getting started

1. Install Flutter 3.50.x (stable).
2. Install dependencies. This also generates the localization code:
   ```sh
   flutter pub get
   ```
3. Configure Supabase. Copy the example file and fill in your project URL and
   publishable key (Supabase dashboard, Project Settings, API Keys):
   ```sh
   cp env.example.json env.json
   ```
   `env.json` is git-ignored. Never commit keys.
4. Run:
   ```sh
   flutter run --dart-define-from-file=env.json            # phone or emulator
   flutter run -d chrome --dart-define-from-file=env.json  # web
   ```

Without `env.json` the app still runs, skipping login, so UI work can happen
without a backend. The login screen then shows a "not configured" notice.

## Database

Migrations live in `supabase/migrations/`. With the
[Supabase CLI](https://supabase.com/docs/guides/cli):

```sh
supabase link --project-ref YOUR-PROJECT-REF
supabase db push
```

Or for local development: `supabase start` then `supabase db reset`.

Schema summary:

- `profiles`: one row per user, created automatically on sign up.
- `accounts`: cash, bank, card, wallet, savings. `institution` and `mask` are
  used to match parsed SMS to an account.
- `categories`: built-in rows (`user_id` null, Arabic and English names) plus
  the user's own. `is_essential` feeds the spending-cut plans.
- `recurring_items`: salary, rent, subscriptions.
- `transactions`: `kind` (income, expense, transfer), `source` (manual, voice,
  sms, notification, email, statement, recurring), `source_raw` and
  `source_hash` for auto-logged items (the hash prevents logging the same SMS
  twice), `is_confirmed` for items waiting for the user.
- `goals`: target, saved amount, plan (easy, balanced, intensive).
- `monthly_summary` view: income, spending and surplus per month in Cairo time.

Money is stored as `bigint` minor units (piastres) in `*_minor` columns. Every
table has row level security so users only see their own rows.

## SMS parser

`packages/sms_parser` turns bank and wallet message text into a
`ParsedTransaction`. The same package will be used for Android SMS and
notification reading, iOS Shortcuts automations, forwarded emails and statement
uploads. Add one `BankSmsRule` per bank, with tests using real (anonymized)
sample messages.

```sh
cd packages/sms_parser
dart test
```

## Checks

```sh
dart format lib test packages
flutter analyze
flutter test
```

CI (`.github/workflows/ci.yml`) runs format check, analyze and tests for the
app and the `sms_parser` package on every pull request.

## Design

Swiss-minimal. Tokens are in `lib/core/theme/`:

| Token | Hex | Use |
| --- | --- | --- |
| paper | `#F4F3EE` | App background |
| nile | `#0B5D4B` | Primary, surplus |
| night | `#0F2A24` | Hero cards |
| mint | `#7FD9B9` | Highlights on dark, selected nav |
| attention | `#D98A1C` | Warnings |
| deficit | `#B42318` | Over budget, deficit, errors |

Layout breakpoints: bottom navigation under 600 px, navigation rail from 600 px,
extended sidebar from 900 px.
