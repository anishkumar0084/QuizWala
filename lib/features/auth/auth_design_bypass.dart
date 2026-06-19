/// When `true`, [AuthNotifier.login] / [register] skip the API and sign in a
/// demo user so HTML-style flows can be clicked through without credentials.
///
/// Other features (e.g. leaderboard, profile) should **not** call the backend
/// while this is true — there is no real token, so APIs return 401 and break UI.
///
/// Set to `false` when wiring real auth + server again.
const bool kAuthDesignBypass = false;
