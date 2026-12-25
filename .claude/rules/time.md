# Time Handling Rules

Still Me measures time. Time bugs corrupt the product's core data, so these rules apply to every file.

## 1. Storage

- Store instants in UTC: `DateTime.toUtc()` or milliseconds since epoch.
- Never store local `DateTime` values or formatted date strings.
- With each recorded event, also store the UTC offset at the moment the event occurred. This keeps history on the correct calendar day after the user changes time zone.

## 2. Calendar days

- A "day" is the user's local calendar day, not a 24-hour block from UTC midnight.
- Compute day boundaries with calendar arithmetic: `DateTime(y, m, d + 1)`. Never add `Duration(hours: 24)`. A DST day has 23 or 25 hours.
- Decide and document what happens to a session that crosses midnight (split it, or assign it to the start day).

## 3. Durations and timers

- For elapsed time inside a running session, use a monotonic source (`Stopwatch`). The wall clock can jump when the user or the network changes it.
- For a session that must survive process death, store its absolute UTC end time. On resume, compute the remaining time again.
- Detect and handle a wall-clock change during a session (for example, the end time is already in the past, or it moved far into the future).

## 4. The current time

- Production code does not call `DateTime.now()` directly.
- Read the time through `clock.now()` from `package:clock` (dart-lang). Add the package with the first time-dependent feature.
- Tests fix the time with `withClock(Clock.fixed(...))`. Use `fakeAsync` for timers.

## 5. Display

- Format dates and times with `intl` and the user's locale. Never build a date string by hand.
- Respect the device's 12- or 24-hour setting (`MediaQuery.alwaysUse24HourFormat`).

## 6. Tests that every time-dependent feature needs

- A DST start day and a DST end day.
- A session that crosses midnight.
- A time-zone change between two recorded events.
- A wall-clock change during a running session.
