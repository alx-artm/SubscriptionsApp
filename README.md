# SubscriptionsApp

An iOS app for tracking subscriptions and other recurring payments. It shows what is due this month and how much should already be set aside for the bigger bills, such as yearly ones.

> **Status:** work in progress, not released yet.

| Current month | Future |
|:---:|:---:|
| <img src="docs/screenshots/current-month.png" width="280" alt="Subscription list with monthly totals"> | <img src="docs/screenshots/future.png" width="280" alt="Forecast for a selected date"> |

## Features

- **Subscriptions by category:** title, price, next payment date and a billing period from 1 to 12 months
- **Monthly overview:** total due this month, amount to keep for later and the monthly average
- **Gradual saving:** each payment is split evenly over its billing period, so every row shows *set aside / full price*
- **Forecast:** pick a future date to see the payments and savings expected for that month
- **Automatic renewal dates:** past payment dates move forward to the next billing cycle

### How the saving works

A $180 yearly payment means $15 a month. Four months before the due date, 8 of the 12 parts should already be saved: `120 / 180`.

## Tech stack

- Swift, SwiftUI
- SwiftData for local storage (`@Model`, `@Query`, `@Bindable`)
- Observation (`@Observable`)
- No third-party dependencies

## Project structure

```
Y/
├── Models/           SwiftData models and savings calculation
├── Views/            List, editing and forecast screens
├── Utility/          Date helpers built on Calendar
└── Preview Content/  In-memory sample data for Xcode previews
```

## Getting started

Requires Xcode 16.2 or later and iOS 18.2 or later.

1. Clone the repository and open `Y.xcodeproj`
2. Choose a simulator and run the `Y` scheme

To run on a device, select your own team in **Signing & Capabilities**.

## Roadmap

- [ ] Unit tests for the savings calculation
- [ ] One shared calculation for the current month and the forecast
- [ ] Spending charts
- [ ] Payment reminders
- [ ] Search
