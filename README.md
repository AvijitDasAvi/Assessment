# Notice 101

A single-screen notice board for students. Unread notices stand out, tapping a notice expands it in place and marks it read straight away, and a failed save rolls back with a Retry snackbar.

## How to run

The project is pinned to Flutter **3.47.4** (Dart 3.13) with [fvm](https://fvm.app). If you don't use fvm, drop the `fvm` prefix and use any Flutter 3.47.x.

```bash
fvm install
fvm flutter pub get
fvm dart run build_runner build
fvm flutter run
```

Checks:

```bash
fvm flutter analyze
fvm dart format --set-exit-if-changed lib test
fvm flutter test
```

If you change `assets/translations/*.json`, regenerate the keys:

```bash
fvm dart run easy_localization:generate -S assets/translations -f keys -o locale_keys.g.dart -O lib/core/localization
```

## Checking each state

The settings button (top right) has the language switch and the **Mock API** switches.

| State | How to see it |
| --- | --- |
| Loading | Every load waits 5 seconds (`AppConfig.loadDelay`), so the skeleton stays on screen. |
| Empty | Comment out `...visible,` in `MockNoticeServer._getNotices` (`lib/core/mock_api/mock_notice_server.dart`), or turn on **Return no notices** and pull to refresh. |
| Error | Turn off the internet and restart (the mock adapter checks connectivity), or turn on **Fail next load**. Retry works once you're back online. |
| Rollback | Turn on **Fail next save**, then open an unread notice. It goes back to unread and a snackbar offers Retry. |
| Caught up | Pick the **Unread** chip after reading everything. |

Each failure switch fires once and then turns itself off.

## Structure

```
lib/
├── main.dart                  bootstrap, ProviderScope overrides
├── app/                       MaterialApp + go_router
├── core/
│   ├── config/                delays, asset paths
│   ├── errors/                AppException
│   ├── extensions/            theme and snackbar helpers on BuildContext
│   ├── layout/                breakpoints and responsive padding
│   ├── localization/          locales + generated LocaleKeys
│   ├── mock_api/              fake server, Dio adapter, debug switches
│   ├── network/               Dio provider, endpoints
│   ├── storage/               SharedPreferences provider
│   ├── theme/                 colours, spacing (ThemeExtension), light/dark themes
│   ├── utils/                 relative time, url opener
│   └── widgets/               shared widgets (StatusView, CountBadge, skeletons)
└── features/
    ├── notices/
    │   ├── data/              models, remote + local data sources, repository impl
    │   ├── domain/            entities, filter, repository contract
    │   └── presentation/      controller, state, screen, widgets
    └── settings/
        └── presentation/      settings sheet (language, mock API switches)
```

Screens never import the `data` layer. The domain layer declares `noticeRepositoryProvider`, and `main.dart` overrides it with the data implementation.

## Key decisions

- **Mock API as a Dio `HttpClientAdapter`.** The repository and data sources use a real `Dio` client and real endpoints (`GET /notices`, `GET /notices?filter=unread`, `POST /notices/{id}/read`, `POST /notices/read-all`). Only the transport is fake, so swapping in a real backend means removing one line in `dio_provider.dart`. I added `POST /notices/{id}/unread` for swipe-to-unread.
- **Read state in two places.** The fake server keeps flags in memory, so the next GET reflects a save. After every successful save, the repository also writes the flags to `SharedPreferences`, and those win when a feed is loaded. That's how read state survives a restart even though the fake server resets.
- **An explicit state class instead of `AsyncValue`.** The list has to keep its data through refreshes and saves and know which ids have saves in flight. A freezed `NoticesState` with a `status` enum keeps that explicit. Riverpod's automatic retry is turned off so the error state shows exactly when the load fails.
- **Optimistic updates with rollback.** The flag flips immediately, the id goes into `pendingIds`, and the request is sent. On failure, only those ids are reverted. Taps on a notice with a save in flight are ignored, and Mark all read is disabled while it runs. That's the double-tap protection.
- **Unread without relying on colour.** Unread items have a bold title and a "New" text label. Read items use a normal weight and fade back. The card also exposes read/unread and expanded state to screen readers.
- **The Unread filter keeps the open notice visible.** Otherwise the card would vanish as soon as you opened it.
- **Relative times use the server clock.** Labels are computed against `server_time` from the response, not the device clock.
- **Responsive.** Content is capped at 640 px and centred. Side padding grows on medium and expanded widths.

## Notes on the brief

- The brief asks for 12 notices but the sample has 5. I kept those 5 as given and added 7, including the titles shown in the wireframes (Exam routine published, New live class added, Fee reminder).
- The sample `published_at` is a time only (`"09:45:00"`), which can't produce labels like "Yesterday" or "Mon" from the wireframe. The JSON uses full ISO timestamps instead, keeping the sample's clock times. The fake server shifts them relative to now on first load, so the data always looks fresh.
- The brief says both "5 seconds" and "about half a second" for the delay. Loads use 5 seconds, as the States section asks. Saves use 800 ms so the optimistic update and rollback are easy to see.
- The wireframe shows Exams and Classes chips. I added General so every category in the data can be filtered.

## What I cut

- Widget and golden tests. The controller logic and the mock server have unit tests, but there are no UI-level tests.
- A theme toggle. The app follows the system light/dark setting.
- Offline caching of the notices themselves. Only read flags are stored.

## With more time

- Widget tests for the expand/rollback flow, plus golden tests for both themes and languages.
- Sync read changes made offline once the connection comes back.
- Paging, and real-time updates for new notices.
- Bundle a Bangla font (e.g. Hind Siliguri) so it renders the same on every device.

## Screenshots and recording

See [`docs/screenshots/`](docs/screenshots/) and [`docs/recording/`](docs/recording/).

## AI usage log

Every prompt, in order: [`docs/AI_PROMPTS.md`](docs/AI_PROMPTS.md).
