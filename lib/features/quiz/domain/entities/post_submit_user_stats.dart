import 'package:equatable/equatable.dart';

/// User totals returned by `POST /quiz/submit` and `POST /quiz/score`.
class PostSubmitUserStats extends Equatable {
  const PostSubmitUserStats({
    required this.newTotalScore,
    required this.currentStreak,
  });

  final int newTotalScore;
  final int currentStreak;

  static PostSubmitUserStats fromJson(Map<String, dynamic> json) {
    return PostSubmitUserStats(
      newTotalScore: (json['newTotalScore'] as num?)?.toInt() ?? 0,
      currentStreak: (json['currentStreak'] as num?)?.toInt() ?? 0,
    );
  }

  @override
  List<Object?> get props => <Object?>[newTotalScore, currentStreak];
}
