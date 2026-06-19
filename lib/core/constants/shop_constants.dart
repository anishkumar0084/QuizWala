/// Shop item ids — must match backend `shop.service.ts`.
abstract class ShopItemIds {
  ShopItemIds._();

  static const String livesRefill = 'lives_refill';
  static const String fiftyFifty = 'fifty_fifty';
  static const String timeFreeze = 'time_freeze';
  static const String xpBooster = 'xp_booster';
  static const String streakShield = 'streak_shield';
}

abstract class ShopGemCosts {
  ShopGemCosts._();

  static const int livesRefill = 20;
  static const int fiftyFifty = 15;
  static const int timeFreeze = 10;
  static const int xpBooster = 30;
  static const int streakShield = 25;
}

/// Extra seconds added when time-freeze power-up is used.
const int kTimeFreezeBonusSeconds = 15;
