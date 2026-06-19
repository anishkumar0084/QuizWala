import 'package:equatable/equatable.dart';

class ProfileInventory extends Equatable {
  const ProfileInventory({
    this.fiftyFifty = 0,
    this.timeFreeze = 0,
    this.xpBooster = 0,
    this.streakShield = 0,
  });

  static const ProfileInventory empty = ProfileInventory();

  final int fiftyFifty;
  final int timeFreeze;
  final int xpBooster;
  final int streakShield;

  factory ProfileInventory.fromJson(Object? json) {
    if (json is! Map<String, dynamic>) {
      return ProfileInventory.empty;
    }
    return ProfileInventory(
      fiftyFifty: (json['fiftyFifty'] as num?)?.toInt() ?? 0,
      timeFreeze: (json['timeFreeze'] as num?)?.toInt() ?? 0,
      xpBooster: (json['xpBooster'] as num?)?.toInt() ?? 0,
      streakShield: (json['streakShield'] as num?)?.toInt() ?? 0,
    );
  }

  ProfileInventory copyWith({
    int? fiftyFifty,
    int? timeFreeze,
    int? xpBooster,
    int? streakShield,
  }) {
    return ProfileInventory(
      fiftyFifty: fiftyFifty ?? this.fiftyFifty,
      timeFreeze: timeFreeze ?? this.timeFreeze,
      xpBooster: xpBooster ?? this.xpBooster,
      streakShield: streakShield ?? this.streakShield,
    );
  }

  @override
  List<Object?> get props => <Object?>[fiftyFifty, timeFreeze, xpBooster, streakShield];
}
