# QuizWala — AdMob placements (policy-aligned)

Reference: [AdMob program policies](https://support.google.com/admob/answer/6128543).

## Unit types

| Type | When | Where in app |
|------|------|----------------|
| **Banner** | Passive; bottom of scroll on main tabs | Home feed, Leaderboard, Quests, Profile, Shop |
| **Interstitial** | Natural break after quiz | Result screen → **Back to home** (every 3 completions, `AppConstants.interstitialEveryNQuizzes`) |
| **Rewarded** | User taps; gems via API | Quiz result, Gem shop |

## Never show ads

- Splash, onboarding, login, register, forgot password
- During active quiz questions or live battle rounds
- Before user-initiated navigation (no interstitial on cold start)

## Configuration

1. Admin: **Settings → Mobile ads** (`GET /v1/config/mobile`) — master switch + unit IDs.
2. Build: `--dart-define=ADMOB_BANNER_ID=…` (and rewarded / interstitial) — see `.env.example`.
3. Test devices: use Google test unit IDs in debug builds.

## Code map

- Policy labels: `lib/core/ads/ad_placement_policy.dart`
- Banner widget: `lib/core/widgets/ads/ad_banner_slot.dart`
- Interstitial: `lib/core/widgets/ads/interstitial_ad_service.dart` + `result_screen.dart`
- Rewarded + gems: `lib/core/widgets/ads/rewarded_ad_flow.dart` → `POST /profile/me/rewarded-ad-bonus`

## Premium subscription

Hidden via `FeatureFlags.premiumSubscriptionEnabled` until the next app version (ads-only monetization for now).
