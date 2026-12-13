# Phase 1 MVP implementation plan

Goal: a working income/expense tracker that shows a monthly surplus or deficit,
in the Deep Emerald & Ivory design, Arabic first. Each milestone is one small
PR that passes `dart format`, `flutter analyze` and `flutter test` locally.

Design source of truth: `EmeraldApp` and `EmeraldStyle` on the
"Emerald & ivory (chosen)" page of the design canvas. Colour rules: emerald is
structure, gold at most one surface per screen, crisp emerald is progress,
terracotta is over budget.

| # | Milestone | What ships | Done when |
|---|-----------|-----------|-----------|
| 1 | Design system + startup intro | Colour, type (Alexandria), radius and motion tokens; restyled nav, hero card, buttons, inputs; ~2s skippable intro with reduced-motion shortcut | App opens with the intro, then the restyled shell; tests cover skip and reduced motion |
| 2 | Accounts & categories | Supabase repositories for `accounts` and `categories`, default Egyptian categories with a colour + icon tile each, first-run account setup | A new user can create a cash or bank account and sees the category list |
| 3 | Manual entry + recurring items | Add screen: amount keypad, income/expense toggle, category chips, account, date, note; recurring items (salary, rent, subscriptions) that post on schedule | An entry saves to `transactions` and shows up on Home; a recurring item creates its monthly entry |
| 4 | Home summary | Surplus/deficit hero with 6-month sparkline, accounts strip, spending split by category, recent transactions, from the `monthly_summary` view | Home numbers match the stored transactions for the month |
| 5 | Budget | Monthly caps per category, progress bars, terracotta when over | Over-budget categories are flagged on Budget and Home |
| 6 | SMS import (Android) | Read bank SMS with permission, parse with `packages/sms_parser`, confirm list on Home, dedupe by `source_hash` | A sample CIB/NBE SMS becomes a pending entry the user confirms |

Later (not Phase 1): iOS Shortcuts and email import, voice entry, goals with
the three savings plans (paid tier), the Plan screen.
