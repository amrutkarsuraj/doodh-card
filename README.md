# DudhCard · दूधकार्ड

**New here? Read the user guide: how buyers and sellers use DudhCard, step by step: [English](docs/USER_GUIDE.md) · [मराठी](docs/USER_GUIDE.mr.md) · [हिंदी](docs/USER_GUIDE.hi.md)**

Offline-first Flutter app for daily milk accounts, built from
`Milk_Diary_Complete_PRD_and_Workflows_v2.md` (Phase 1).

One app with two separate workspaces:

- **Household (customer)**: Today · Calendar · Bills · Settings
- **Supplier**: Today checklist · Customers · Collections · More (reports, routes)

No login and no internet. All data is stored in local SQLite. Languages: Marathi, Hindi and English.

## Run

```bash
flutter pub get
dart run build_runner build      # Drift codegen (after schema changes)
flutter run
```

## Test

```bash
flutter test                                  # unit + database + UI flows
flutter test integration_test -d <simulator>  # seeded walkthrough of key screens
```

The UI flow tests run on a 360×780 phone in all three languages, so they catch
text overflow.

## Layout

```
lib/
  core/money.dart        paise/ml integer maths, input parsing (Devanagari digits)
  core/billing.dart      pure statement engine (opening/closing, dues vs credits)
  core/schedule.dart     rate/schedule versions, pauses, expected-slot derivation
  core/database/         Drift schema (workspace-scoped, PRD §8)
  data/repository.dart   all reads/writes, transactional and idempotent
  state/providers.dart   Riverpod providers that refresh on every DB commit
  features/…             screens (onboarding, today, calendar, bills, collections…)
  l10n/                  app_en/mr/hi.arb (generated from one table; native review pending)
```

## Rules enforced (from the PRD)

- Pending slots are derived and never billed; skipped is an explicit ₹0 record.
- Each line is rounded half-up to the paise. Rates are snapshotted, so a later rate change never reprices history.
- A unique index makes a double-tapped confirm save one record. Bulk confirm only fills missing slots and runs in a single transaction.
- Opening balance comes from the ledger. Dues and credits are never netted across people.
- Future deliveries and payments are rejected.

## Cloud sync and linking

- Firebase project `dudhcard-app` (Auth + Firestore, Mumbai). Optional: the app runs fully offline without it.
- Accounts use a 20-character recovery code (no phone OTP): `lib/sync/recovery_code.dart`, `account_service.dart`.
- Linking: seller's one-time invite code → buyer joins → read-only live copy of that customer's records
  (`lib/sync/link_service.dart`, `mirror.dart`). Security rules: `firestore.rules`.
- Rules tests (needs Java 21+): `cd rules_test && npm install && npm test`

## Not built yet (P0 items still open)

- Buyer dispute ("Not received"), payment confirmation, QR invites, cloud backup of the whole diary.
- PDF/CSV export (F09). Statements can be shared as text today.
- Local reminder notifications (F10).
- Payment reversal/refund UI (the table and engine support it), payment edit, and a change-history viewer.
- Fixed business time zone. It currently uses the device's local date.
- Native-speaker review of the Marathi and Hindi strings.
