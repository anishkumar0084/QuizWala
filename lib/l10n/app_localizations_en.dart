// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'NebulaQuiz AI';

  @override
  String get splashTagline => 'Battle. Learn. Conquer.';

  @override
  String get loading => 'Loading…';

  @override
  String get claimNow => 'CLAIM NOW';

  @override
  String get livesLeftTitle => 'Lives left';

  @override
  String get livesAllReady => 'All hearts ready';

  @override
  String get livesRefillPending => 'Next heart refills while you rest';

  @override
  String get livesGuestHint => 'Sign in to use hearts & sync progress';

  @override
  String get homeLivesHonestNote =>
      'Heart refills aren’t synced yet — your streak and gems below are live.';

  @override
  String livesNextHeartInMinutes(int minutes) {
    return '~$minutes min until next heart';
  }

  @override
  String get profileStatGems => 'Gems';

  @override
  String dailyRewardClaimedSnack(int total) {
    return 'Daily reward claimed! You now have $total gems.';
  }

  @override
  String get dailyRewardAlreadyClaimed =>
      'You already claimed today’s reward. Come back tomorrow!';

  @override
  String get dailyRewardComeBackTomorrow => 'Come back tomorrow';

  @override
  String get dailyRewardLoginToClaim => 'Sign in to claim your daily gems';

  @override
  String get dailyRewardTitle => 'Daily reward';

  @override
  String get homeGalaxySkillProgress => 'Skill progress';

  @override
  String get homeGalaxyAchievements => 'Achievements';

  @override
  String get homeGalaxyBattles => 'Friends battling';

  @override
  String homeGalaxyStreakDays(int count) {
    return '$count days!';
  }

  @override
  String get errorGeneric => 'Something went wrong';

  @override
  String get retry => 'Retry';

  @override
  String get cancel => 'Cancel';

  @override
  String get ok => 'OK';

  @override
  String get next => 'Next';

  @override
  String get skip => 'Skip';

  @override
  String get getStarted => 'Get started';

  @override
  String get onboardingTitle1 => 'Learn fast';

  @override
  String get onboardingBody1 =>
      'Short quizzes built for steady daily practice—whatever exam you chase.';

  @override
  String get onboardingTitle2 => 'Track streaks';

  @override
  String get onboardingBody2 => 'Build a daily habit with streaks and rewards.';

  @override
  String get onboardingTitle3 => 'Compete fairly';

  @override
  String get onboardingBody3 => 'Climb the leaderboard and challenge friends.';

  @override
  String get loginTitle => 'Welcome back';

  @override
  String get loginSubtitle => 'Sign in to continue your streak';

  @override
  String get registerTitle => 'Create account';

  @override
  String get registerSubtitle => 'Join thousands of daily quiz players';

  @override
  String get emailLabel => 'Email';

  @override
  String get passwordLabel => 'Password';

  @override
  String get nameLabel => 'Name';

  @override
  String get loginButton => 'Sign in';

  @override
  String get registerButton => 'Sign up';

  @override
  String get noAccount => 'No account?';

  @override
  String get haveAccount => 'Already have an account?';

  @override
  String get onboardingContinue => 'Continue →';

  @override
  String get onboardingLetsGo => 'Let\'s Go! 🚀';

  @override
  String get onboardingHtml1Line1 => 'Learn Smarter,';

  @override
  String get onboardingHtml1Accent => 'Not Harder';

  @override
  String get onboardingHtml1Body =>
      'Personalized quizzes that adapt to your weak spots. Get better every single day with AI-powered learning paths.';

  @override
  String get onboardingHtml2Line1 => 'Battle Friends';

  @override
  String get onboardingHtml2Accent => 'in Real-Time';

  @override
  String get onboardingHtml2Body =>
      'Challenge friends or random opponents in live 1v1 quiz battles. Win XP, climb the leaderboard, become a legend.';

  @override
  String get onboardingHtml3Line1 => 'Earn Rewards,';

  @override
  String get onboardingHtml3Accent => 'Reach the Top';

  @override
  String get onboardingHtml3Body =>
      'Daily quests, streak bonuses, achievement badges. Every quiz brings you closer to glory. Are you ready?';

  @override
  String get studyGoalTitle => 'What are you preparing for?';

  @override
  String get studyGoalSubtitle =>
      'Choose the exam you’re preparing for—topics on Home, live battles, and the leaderboard stay matched to your goal. We’ll add more goals over time; switch anytime from Profile.';

  @override
  String get studyGoalContinue => 'Continue';

  @override
  String get registerHtmlTargetExam => 'Target exam';

  @override
  String get loginHtmlWelcomePrefix => 'Welcome to ';

  @override
  String get loginHtmlBrand => 'NebulaQuiz';

  @override
  String get loginHtmlSubtitle => 'Sign in to continue your journey';

  @override
  String get loginHtmlEmailHint => 'Email address';

  @override
  String get loginHtmlPasswordHint => 'Password';

  @override
  String get loginHtmlForgot => 'Forgot password?';

  @override
  String get loginHtmlSignIn => '🚀 SIGN IN';

  @override
  String get loginHtmlOrDivider => 'OR CONTINUE WITH';

  @override
  String get loginHtmlGoogle => '🌐 Continue with Google';

  @override
  String get loginHtmlApple => '🍎 Continue with Apple';

  @override
  String get loginHtmlSignupPrompt => 'Don\'t have an account? ';

  @override
  String get loginHtmlSignupLink => 'Sign up free';

  @override
  String get registerHtmlTopTitle => 'Create Account';

  @override
  String get registerHtmlJoinPrefix => 'Join ';

  @override
  String get registerHtmlBrand => 'NebulaQuiz';

  @override
  String get registerHtmlSub => 'Free forever. No credit card needed.';

  @override
  String get registerHtmlFirstName => 'First name';

  @override
  String get registerHtmlLastName => 'Last name';

  @override
  String get registerHtmlMobile => 'Mobile number';

  @override
  String get registerHtmlCreatePassword => 'Create password';

  @override
  String get registerHtmlConfirmPassword => 'Confirm password';

  @override
  String get registerHtmlCreateAccount => '🚀 CREATE ACCOUNT';

  @override
  String get registerHtmlOrDivider => 'OR SIGN UP WITH';

  @override
  String get registerHtmlGoogle => '🌐 Google';

  @override
  String get registerHtmlApple => '🍎 Apple';

  @override
  String get registerHtmlAlreadyPrefix => 'Already have an account? ';

  @override
  String get registerHtmlSignInLink => 'Sign in';

  @override
  String get termsAgreePrefix => 'I agree to the ';

  @override
  String get termsTos => '';

  @override
  String get termsMiddle => '';

  @override
  String get termsPrivacy => 'Privacy Policy';

  @override
  String get forgotHtmlTitle => 'Forgot Password';

  @override
  String get forgotHtmlStep1Title => 'Enter your email';

  @override
  String get forgotHtmlStep1Sub =>
      'We\'ll send a verification code to reset your password';

  @override
  String get forgotHtmlSendOtp => '📨 SEND OTP';

  @override
  String get forgotHtmlStep2Title => 'Enter OTP';

  @override
  String get forgotHtmlStep2Sub => 'We sent a 4-digit code to your email';

  @override
  String get forgotHtmlResendPrefix => 'Didn\'t receive? ';

  @override
  String get forgotHtmlResendLink => 'Resend OTP';

  @override
  String get forgotHtmlVerifyOtp => '✅ VERIFY OTP';

  @override
  String get forgotHtmlStep3Title => 'New Password';

  @override
  String get forgotHtmlStep3Sub => 'Create a strong new password';

  @override
  String get forgotHtmlResetPassword => '🔄 RESET PASSWORD';

  @override
  String get forgotHtmlSuccessTitle => 'Password Reset!';

  @override
  String get forgotHtmlSuccessSub =>
      'Your password has been updated successfully';

  @override
  String get forgotHtmlBackToLogin => '🚀 BACK TO LOGIN';

  @override
  String get homeTitle => 'Home';

  @override
  String get greetingMorning => 'Good morning';

  @override
  String get greetingAfternoon => 'Good afternoon';

  @override
  String get greetingEvening => 'Good evening';

  @override
  String homeWelcomeNamed(String greeting, String name) {
    return '$greeting, $name!';
  }

  @override
  String homeWelcomeGuest(String greeting) {
    return '$greeting!';
  }

  @override
  String get homeSubtitle =>
      'Your study goal sets topics, battles & ranks. Pick a category and stack XP.';

  @override
  String get homeSectionToday => 'Today';

  @override
  String get homeSectionTogether => 'Play together';

  @override
  String get homeSectionImprove => 'Improve';

  @override
  String homeHeroCategoriesCount(int count) {
    return '$count categories';
  }

  @override
  String get homePracticeFocusSeeAll => 'See all in profile';

  @override
  String get categoriesTitle => 'Categories';

  @override
  String get dailyChallenge => 'Daily challenge';

  @override
  String get dailyChallengeSubtitle => 'Beat yesterday’s score';

  @override
  String get dailyChallengeTimeLeftLabel => 'Time left';

  @override
  String get dailyChallengeComeBackTomorrow => 'Come back tomorrow';

  @override
  String get leaderboardHomeGuestHint =>
      'Sign in to compete on the leaderboard.';

  @override
  String get leaderboardHomeEmpty => 'Play a quiz to climb the leaderboard.';

  @override
  String get streakLabel => 'Day streak';

  @override
  String get playTipTitle => 'Quick tip';

  @override
  String get playTip1 =>
      'Mix categories — variety keeps your brain sharper than repeating the same topic.';

  @override
  String get playTip2 =>
      'Wrong answers are free lessons. Read the explanation whenever it pops up.';

  @override
  String get playTip3 =>
      'Short daily sessions beat long rare cramming. Your streak rewards showing up.';

  @override
  String get playTip4 =>
      'Before you tap, eliminate obvious wrong options — speed comes from focus.';

  @override
  String get playTip5 =>
      'Try the daily challenge first; it’s the same set for everyone — fair competition.';

  @override
  String get startQuiz => 'Start quiz';

  @override
  String questionCountLabel(int count) {
    return '$count questions';
  }

  @override
  String get leaderboardTab => 'Leaderboard';

  @override
  String get profileTab => 'Profile';

  @override
  String get quizTitle => 'Quiz';

  @override
  String get dailyQuizTitle => 'Daily challenge';

  @override
  String get explanationSheetTitle => 'Why this answer?';

  @override
  String get explanationSheetBadge => 'AI insight';

  @override
  String get gotIt => 'Got it';

  @override
  String get dailyCompleteTitle => 'You already played today';

  @override
  String get dailyCompleteBody =>
      'Come back tomorrow for a fresh daily challenge.';

  @override
  String get dailySignInTitle => 'Daily challenge';

  @override
  String get dailySignInBody =>
      'Sign in or create an account to play the daily challenge and build your streak.';

  @override
  String questionProgress(int current, int total) {
    return 'Question $current of $total';
  }

  @override
  String timeLeft(int seconds) {
    return '${seconds}s left';
  }

  @override
  String get nextQuestion => 'Next';

  @override
  String get finishQuiz => 'Finish';

  @override
  String get resultTitle => 'Results';

  @override
  String get yourScore => 'Your score';

  @override
  String correctAnswers(int count) {
    return 'Correct: $count';
  }

  @override
  String get backToHome => 'Back to home';

  @override
  String get playAgain => 'Play again';

  @override
  String get rewardedAdButton => 'Watch ad — earn gems';

  @override
  String get rewardedAdThanks => 'Thanks for supporting NebulaQuiz AI!';

  @override
  String rewardedAdGemsGranted(int gems) {
    return '+$gems gems added to your balance';
  }

  @override
  String get rewardedAdLimitReached =>
      'Daily ad reward limit reached. Try again tomorrow.';

  @override
  String get shopWatchAdForGems => 'Watch a short ad to earn bonus gems';

  @override
  String get shopGemPacksComingSoon =>
      'Gem packs via Play Store — coming in a later update.';

  @override
  String get questsClaimToast => 'Reward claimed!';

  @override
  String get resultBadgePerfect => 'Perfect score!';

  @override
  String get resultBadgeGreat => 'Great work!';

  @override
  String get resultBadgeGood => 'Nice effort!';

  @override
  String get resultBadgeKeepGoing => 'Keep going — practice makes perfect';

  @override
  String get resultReviewTitle => 'Review answers';

  @override
  String get resultReviewSkipped => 'Skipped / time up';

  @override
  String get resultReviewYourPick => 'Your pick';

  @override
  String get resultReviewCorrectAnswer => 'Correct answer';

  @override
  String get resultReviewShowWhy => 'Why?';

  @override
  String get leaderboardTitle => 'Leaderboard';

  @override
  String get leaderboardRankingsGradientWord => 'Rankings';

  @override
  String get leaderboardSeasonChip => '🌙 Season 4';

  @override
  String get leaderboardTabGlobal => 'Global';

  @override
  String get leaderboardTabFriends => 'Friends';

  @override
  String get leaderboardTabSchool => 'School';

  @override
  String get leaderboardTabWeekly => 'Weekly';

  @override
  String get leaderboardTabMonthly => 'Monthly';

  @override
  String get leaderboardTop3Title => '🏅 Top 3 Champions';

  @override
  String leaderboardRankPosGlobal(int rank) {
    return '📍 Rank #$rank Globally';
  }

  @override
  String get leaderboardRankChangePlaceholder => '▲ +2 Today';

  @override
  String get leaderboardStatTotalXp => 'Total XP';

  @override
  String get leaderboardStatLevel => 'Level';

  @override
  String get leaderboardStatStreak => 'Streak';

  @override
  String get leaderboardStatBadges => 'Badges';

  @override
  String leaderboardNextRankLine(int rank, String name) {
    return '🎯 Next: Rank #$rank ($name)';
  }

  @override
  String leaderboardXpToGo(String xp) {
    return '$xp XP to go';
  }

  @override
  String get leaderboardTopRankMessage =>
      'You are at the top of this board. Keep it!';

  @override
  String get leaderboardYouSuffix => '(You)';

  @override
  String leaderboardLvShort(int level) {
    return '⚡ LV.$level';
  }

  @override
  String leaderboardStreakDays(int days) {
    return '🔥 $days days';
  }

  @override
  String get leaderboardYouTag => 'YOU';

  @override
  String get leaderboardMetaTodayPlaceholder => '—';

  @override
  String get questsNavLabel => 'Quests';

  @override
  String get questsTitle => 'Quests';

  @override
  String get questsHeroSubtitle => 'Complete quests to earn XP and rewards.';

  @override
  String questsDoneTodayRatio(int done, int total) {
    return '$done/$total';
  }

  @override
  String get questsDoneTodayLabel => 'DONE TODAY';

  @override
  String get questsStatCompleted => 'Completed';

  @override
  String get questsStatXpEarned => 'XP Earned';

  @override
  String get questsStatActive => 'Active';

  @override
  String get questsStatGems => 'Gems Won';

  @override
  String get questsTabDaily => '🔥 Daily';

  @override
  String get questsTabWeekly => '⚡ Weekly';

  @override
  String get questsTabSpecial => '🏆 Special';

  @override
  String get questsTabCompleted => '✅ Completed';

  @override
  String get questsClaimReward => '🎁 CLAIM REWARD';

  @override
  String get questsBattleComingSoon => 'Battles are coming soon.';

  @override
  String get questCardBrainTitle => 'Brain Warrior';

  @override
  String get questCardBrainDesc =>
      'Answer 15 questions correctly in a row without any wrong answer';

  @override
  String get questCardSpeedTitle => 'Speed Demon';

  @override
  String get questCardSpeedDesc =>
      'Complete a quiz in under 60 seconds with 80% accuracy';

  @override
  String get questCardStreakTitle => 'Streak Keeper';

  @override
  String get questCardStreakDesc =>
      'Maintain your daily login streak for 7 consecutive days';

  @override
  String get questCardChampionTitle => 'Galaxy Champion';

  @override
  String get questCardChampionDesc =>
      'Reach Top 3 on the leaderboard and win 3 battle matches today';

  @override
  String get questCardLegendary => '🌟 Legendary';

  @override
  String get questCardBattleTitle => 'Battle Master';

  @override
  String get questCardBattleDesc =>
      'Win 5 consecutive 1v1 battles against players with higher rank';

  @override
  String questCardTimeLeft(int hours) {
    return '⏱ ${hours}h left';
  }

  @override
  String get questCardDone => '✅ Done!';

  @override
  String questCardProgress(int current, int total) {
    return 'Progress: $current/$total';
  }

  @override
  String get questsTabEmpty => 'No quests in this tab yet.';

  @override
  String get battleArenaTitle => 'Battle Arena';

  @override
  String get battleArenaSubtitle =>
      'Challenge friends or find a random opponent.';

  @override
  String battleOnlinePulse(int count) {
    return '$count players online now';
  }

  @override
  String get battleSelectModeLabel => 'SELECT MODE';

  @override
  String get battleChooseSubject => 'CHOOSE SUBJECT';

  @override
  String get battleSubjectRandom => '🎲 Random';

  @override
  String get battleWagerTitle => '⚡ WAGER XP';

  @override
  String get battleStakeSafe => 'Safe';

  @override
  String get battleStakeNormal => 'Normal';

  @override
  String get battleStakeHigh => 'High';

  @override
  String get battleStakeAllIn => '🔥 All-in';

  @override
  String get battleFriendsTitle => '👥 CHALLENGE A FRIEND';

  @override
  String get battleChallenge => 'Challenge';

  @override
  String get battleOffline => 'Offline';

  @override
  String get battleFriendOfflineMeta => '👤 Offline • Last seen 1h ago';

  @override
  String get battleInviteFriendCta => 'Friend quiz (invite / join)';

  @override
  String get battleFindMatch => '⚔️ FIND MATCH NOW';

  @override
  String get battleFindingTitle => 'Finding your opponent…';

  @override
  String battleFindingSub(int count) {
    return 'Searching $count players online';
  }

  @override
  String get battleCancel => 'Cancel';

  @override
  String get battleMatchDemoToast =>
      'Demo: live matchmaking is not connected yet.';

  @override
  String get battleCategoriesLoading => 'Loading categories…';

  @override
  String get battleModeQuickTitle => 'Quick Battle';

  @override
  String get battleModeQuickDesc => '5 questions, 30s each';

  @override
  String get battleModeClassicTitle => 'Classic';

  @override
  String get battleModeClassicDesc => '10 questions, 45s each';

  @override
  String get battleModeRankedTitle => 'Ranked';

  @override
  String get battleModeRankedDesc => '15 questions, ranked match';

  @override
  String get battleModeSuddenTitle => 'Sudden Death';

  @override
  String get battleModeSuddenDesc => '1 wrong = game over!';

  @override
  String get battleSignInForLive => 'Sign in to play live battles.';

  @override
  String get battleRewardsSectionTitle => 'XP this match';

  @override
  String battleXpEarnUpTo(int max, int per) {
    return 'Up to $max XP ($per XP per correct answer).';
  }

  @override
  String battleModeXpUpTo(int max) {
    return 'Up to $max XP';
  }

  @override
  String get battleFriendInviteBlurb =>
      'Invite a friend with a code, or join theirs — same quiz, compare scores when both finish.';

  @override
  String get battleLiveEmptyHint =>
      'Open Battle Arena and tap Find Match to start a live duel.';

  @override
  String get battleResultYouWon => 'You won!';

  @override
  String get battleResultYouLost => 'You lost';

  @override
  String get battleResultDraw => 'It\'s a draw';

  @override
  String battleXpEarnedLine(int xp) {
    return 'XP earned: $xp';
  }

  @override
  String get battleOpponentLeftSuffix => ' · opponent left';

  @override
  String get youLabel => 'You';

  @override
  String get rankLabel => 'Rank';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileNudgeTitle => 'Your profile';

  @override
  String get profileNudgeBody =>
      'You’re on a default display name. Open Profile and tap edit next to your name to change it.';

  @override
  String get profileNudgeCta => 'Open profile';

  @override
  String get profileEditNameTitle => 'Edit display name';

  @override
  String get profileSaveName => 'Save';

  @override
  String get profileNameUpdated => 'Display name updated';

  @override
  String get profilePracticeFocusTitle => 'Practice focus';

  @override
  String get profilePracticeFocusSubtitle =>
      'Categories where accuracy is lowest — great targets for your next quiz.';

  @override
  String get profilePracticeFocusEmpty =>
      'Play a few more quizzes to see personalized focus areas.';

  @override
  String get profilePracticeFocusTapHint =>
      'Tap a row to start a quiz in that category.';

  @override
  String get friendQuizTitle => 'Friend quiz';

  @override
  String get friendQuizHomeSubtitle => 'Same questions — compare scores async';

  @override
  String get friendQuizSheetCreate => 'Create';

  @override
  String get friendQuizSheetJoin => 'Join with code';

  @override
  String get friendQuizSelectCategory => 'Category';

  @override
  String get friendQuizInviteCode => 'Invite code';

  @override
  String get friendQuizCodeHint => 'Enter 8-character code';

  @override
  String get friendQuizStartPlay => 'Start quiz';

  @override
  String get friendQuizJoinPlay => 'Join & play';

  @override
  String get friendQuizCreating => 'Creating…';

  @override
  String get friendQuizJoining => 'Joining…';

  @override
  String get friendQuizAlreadySubmitted =>
      'You already submitted this challenge.';

  @override
  String get friendQuizResultTitle => 'Friend challenge';

  @override
  String get friendQuizWaitingOpponent => 'Waiting for your friend to finish…';

  @override
  String get friendQuizTie => 'It\'s a tie!';

  @override
  String get friendQuizYouWon => 'You scored higher!';

  @override
  String get friendQuizTheyWon => 'Your friend scored higher this time.';

  @override
  String friendQuizTheirScore(String score) {
    return 'Their score: $score';
  }

  @override
  String get mistakesPracticeTitle => 'Fix mistakes';

  @override
  String mistakesPracticeSubtitle(int count) {
    return 'Review $count questions you missed';
  }

  @override
  String get profilePracticeFocusUnknownCategory => 'Category';

  @override
  String profilePracticeFocusAccuracy(String accuracy) {
    return '$accuracy% correct';
  }

  @override
  String get validationProfileNameLength => 'Use at least 2 characters';

  @override
  String get dailyReminderSettingTitle => 'Daily quiz reminder';

  @override
  String get dailyReminderSettingSubtitle =>
      'Around 9:00 local time — keep your streak';

  @override
  String get dailyReminderNotificationTitle => 'NebulaQuiz AI — Daily quiz';

  @override
  String get dailyReminderNotificationBody =>
      'Open the app and keep your streak alive!';

  @override
  String get fcmOpenAction => 'Open';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsEmpty =>
      'No notifications yet. When we send an update, it will show up here.';

  @override
  String get notificationsOpenLink => 'Open';

  @override
  String get notificationsTooltip => 'Notifications';

  @override
  String get profileStatScore => 'Score';

  @override
  String get profileStatStreak => 'Streak';

  @override
  String get profileStatGames => 'Played';

  @override
  String get statsTitle => 'Your stats';

  @override
  String get profileSectionSubjectMastery => 'Subject Mastery';

  @override
  String get profileMasteryCardHead => 'Your skills';

  @override
  String get profileMasteryFullReport => 'Full Report →';

  @override
  String get profileSectionActivity => 'Recent Activity';

  @override
  String get profileActivityCardHead => 'Today\'s Activity';

  @override
  String get profileActivityRow1Title => 'Won Battle vs Sam';

  @override
  String get profileActivityRow1Sub => 'Science Quiz • 2 hrs ago';

  @override
  String get profileActivityRow1Xp => '+120 XP';

  @override
  String get profileActivityRow2Title => 'Speed Challenge';

  @override
  String get profileActivityRow2Sub => 'Maths • Score 9/10 • 4 hrs ago';

  @override
  String get profileActivityRow2Xp => '+200 XP';

  @override
  String get profileActivityRow3Title => 'Quest Completed';

  @override
  String get profileActivityRow3Sub => 'Streak Keeper • 5 hrs ago';

  @override
  String get profileActivityRow3Xp => '+200 XP';

  @override
  String get profileActivityRow4Title => 'Biology Quiz';

  @override
  String get profileActivityRow4Sub => 'Score 8/10 • 7 hrs ago';

  @override
  String get profileActivityRow4Xp => '+80 XP';

  @override
  String get profileActivityEmpty =>
      'No quizzes yet — play one to see your history here.';

  @override
  String get profileActivityQuizFallback => 'Quiz';

  @override
  String get profileActivityDailyBadge => 'Daily';

  @override
  String profileActivityQuizSubtitle(int correct, int total, String when) {
    return '$correct/$total correct · $when';
  }

  @override
  String get profileSectionSettingsGalaxy => 'Settings';

  @override
  String get profileSectionShopAndPremium => 'Shop & Premium';

  @override
  String get profileSettingsPreferences => 'Preferences';

  @override
  String get profileSettingsSound => 'Sound Effects';

  @override
  String get profileSettingsPrivacy => 'Privacy Policy';

  @override
  String get profileSettingsShare => 'Share App';

  @override
  String get profileSettingsComingSoon => 'Coming soon';

  @override
  String get profileJoinedApp => 'NebulaQuiz AI';

  @override
  String get profileJoinedSample => 'Jan 2024';

  @override
  String get profileJoinedUnknown => 'Recently';

  @override
  String get profileRankUnranked => 'Unranked';

  @override
  String get profileChangePhoto => 'Change photo';

  @override
  String get profileSaved => 'Profile saved';

  @override
  String get profileSaveFailed => 'Could not save profile';

  @override
  String get avatarUploadFailed => 'Could not upload photo';

  @override
  String profileHandleJoined(String handle, String joined) {
    return '$handle • Joined $joined';
  }

  @override
  String profileTagLevel(int n) {
    return '⚡ Level $n';
  }

  @override
  String profileTagStreak(int n) {
    return '🔥 $n Day Streak';
  }

  @override
  String get profileTagExpert => '🧬 Bio Expert';

  @override
  String get profileStatQuizzes => 'Quizzes';

  @override
  String get profileStatBadges => 'Badges';

  @override
  String get profileStatGlobalRank => 'Global Rank';

  @override
  String get profileRankPlaceholder => '—';

  @override
  String get achievementsTitle => 'Achievements';

  @override
  String get logout => 'Log out';

  @override
  String get logoutConfirmTitle => 'Log Out';

  @override
  String get logoutConfirmMessage =>
      'Are you sure you want to log out? You will need to sign in again to access your progress.';

  @override
  String get logoutConfirmButton => 'Log Out';

  @override
  String get difficultyEasy => 'Easy';

  @override
  String get difficultyMedium => 'Medium';

  @override
  String get difficultyHard => 'Hard';

  @override
  String get noCategories => 'No categories yet';

  @override
  String get emptyLeaderboard => 'No entries yet';

  @override
  String get networkError => 'No internet connection';

  @override
  String get authRequired => 'Please sign in';

  @override
  String get accountRequiredTitle => 'Register for full access';

  @override
  String get accountRequiredBody =>
      'Please create an account (or sign in) to use the leaderboard and profile, and to keep playing unlimited quizzes.';

  @override
  String get validationEmail => 'Enter a valid email';

  @override
  String get validationPassword => 'Password must be at least 6 characters';

  @override
  String get validationPasswordMismatch => 'Passwords do not match';

  @override
  String get validationName => 'Enter your name';

  @override
  String get validationTermsRequired =>
      'Please accept the Privacy Policy to continue';

  @override
  String get navBattleLabel => 'Battle';

  @override
  String get galaxyMoreComingBody =>
      'This area matches the HTML prototype. Hook up APIs and payments when ready.';

  @override
  String get shopWeekendSale => 'Weekend sale · up to 50% off';

  @override
  String get shopLivesHeader => 'Lives';

  @override
  String get shopRefill5Lives => 'Refill 5 lives';

  @override
  String get shopRefillPrice => '20 gems';

  @override
  String get shopPowerupsHeader => 'Power-ups';

  @override
  String get shopPower5050 => '50/50 lifeline';

  @override
  String get shopPower5050Price => '15 gems';

  @override
  String get shopPowerFreeze => 'Time freeze';

  @override
  String get shopPowerFreezePrice => '10 gems';

  @override
  String get shopPowerXp => '2× XP booster (1 quiz)';

  @override
  String get shopPowerXpPrice => '30 gems';

  @override
  String get shopPowerShield => 'Streak shield';

  @override
  String get shopPowerShieldPrice => '25 gems';

  @override
  String get shopPurchaseSuccess => 'Purchase successful!';

  @override
  String get shopInsufficientGems =>
      'Not enough gems. Watch an ad or play more quizzes to earn gems.';

  @override
  String shopOwnedCount(int count) {
    return 'Owned: $count';
  }

  @override
  String shopGemsBalance(int gems) {
    return 'Your gems: $gems';
  }

  @override
  String get shopSignInRequired => 'Sign in to use the shop';

  @override
  String get quizXpBoosterActive => '2× XP booster active for this quiz';

  @override
  String get shopPopularBadge => 'POPULAR';

  @override
  String get shopGem80 => '80 gems';

  @override
  String get shopGem500 => '500 gems';

  @override
  String get shopGem1200 => '1200 gems';

  @override
  String get shopPrice49 => '₹49';

  @override
  String get shopPrice249 => '₹249';

  @override
  String get shopPrice499 => '₹499';

  @override
  String get shopBuyWebNote => 'Checkout opens in your browser (Razorpay).';

  @override
  String get shopTestModeNote =>
      'Test mode: tap a pack to grant gems instantly (no real charge).';

  @override
  String get subSubscribeCta => 'Subscribe';

  @override
  String get shopGemPacks => 'Gem packs';

  @override
  String get searchHint => 'Search players, topics, quizzes…';

  @override
  String get searchFilterAll => 'All';

  @override
  String get searchFilterPlayers => 'Players';

  @override
  String get searchFilterTopics => 'Topics';

  @override
  String get searchSectionPlayers => 'Players';

  @override
  String get searchSectionTopics => 'Popular topics';

  @override
  String get searchSectionTrending => 'Trending quizzes';

  @override
  String get searchDemoMetaSam => 'Lv.9 · 🔥 7-day streak';

  @override
  String get searchDemoMetaRiya => 'Lv.12 · 🔥 12-day streak';

  @override
  String get searchTrendQuiz1Title => 'Biology sprint';

  @override
  String get searchTrendQuiz1Sub => '1.2k plays today · ★ 4.8';

  @override
  String get searchLoading => 'Searching…';

  @override
  String get searchEmptyBrowse =>
      'Browse topics below or search for players by name.';

  @override
  String get searchEmptyQuery => 'No results — try another name or topic.';

  @override
  String get searchNoPlayers => 'No players found';

  @override
  String get searchNoTopics => 'No topics found';

  @override
  String searchPlayerSubtitleRanked(int rank, int score, int streak) {
    return '#$rank · $score XP · 🔥 $streak day streak';
  }

  @override
  String searchPlayerSubtitleUnranked(int score, int streak) {
    return '$score XP · 🔥 $streak day streak';
  }

  @override
  String searchTrendPlaysToday(int count) {
    return '$count plays today';
  }

  @override
  String get searchTrendPopular => 'Popular topic';

  @override
  String get friendProfileNotFound => 'Could not load this player';

  @override
  String friendRecentQuizLine(
    String category,
    int correct,
    int total,
    int score,
  ) {
    return '$category · $correct/$total correct · $score XP';
  }

  @override
  String get friendStatRank => 'Rank';

  @override
  String get friendNoRecentQuiz => 'No quizzes completed yet';

  @override
  String get friendAddFriendComingSoon =>
      'Friends list coming in a future update';

  @override
  String get friendActionChallenge => 'Battle';

  @override
  String get friendActionAddFriend => 'Add friend';

  @override
  String get friendRecentTitle => 'Recent vs you';

  @override
  String get friendDemoRecentLine => 'Won Science duel · +120 XP · 2h ago';

  @override
  String get liveBattleYou => 'You';

  @override
  String get liveBattleOpponent => 'Opponent';

  @override
  String liveBattleRoundLine(int n, int total, String subject) {
    return 'Round $n of $total · $subject';
  }

  @override
  String get liveBattleDemoQuestion => 'Which organelle synthesizes proteins?';

  @override
  String get liveBattleDemoSubject => 'Biology';

  @override
  String get statsPeriodWeek => 'Week';

  @override
  String get statsPeriodMonth => 'Month';

  @override
  String get statsPeriodAll => 'All time';

  @override
  String get statsQuizzesPlayed => 'Quizzes played';

  @override
  String get statsAccuracy => 'Accuracy';

  @override
  String get statsAvgTime => 'Avg time / Q';

  @override
  String get statsBattleTitle => 'Battle record';

  @override
  String get statsWins => 'Wins';

  @override
  String get statsLosses => 'Losses';

  @override
  String get statsWinRate => 'Win rate';

  @override
  String get statsActivity7d => 'Daily activity (7 days)';

  @override
  String get statsActivityDemoNote =>
      'Sample chart — API will drive real activity.';

  @override
  String get achievementsTotalBadges => 'Total badges';

  @override
  String get achievementsGold => 'Gold';

  @override
  String get achievementsSilver => 'Silver';

  @override
  String get achievementsBronze => 'Bronze';

  @override
  String get achievementsLocked => 'Locked';

  @override
  String get achievementsUnlocked => 'Unlocked';

  @override
  String get achievementsInProgress => 'In progress';

  @override
  String get legalTabTerms => 'Terms';

  @override
  String get legalTabPrivacy => 'Privacy';

  @override
  String get legalLastUpdated => 'Last updated: April 2026';

  @override
  String get legalVersionLine => 'Version 1.0';

  @override
  String get legalTermsStub =>
      'Welcome to NebulaQuiz AI. By using the app you agree to these terms.\n\n1. Eligibility: you must comply with local laws.\n2. Accounts: you are responsible for credentials.\n3. Content: quizzes are for learning; we may update or remove features.\n4. Virtual items: gems and XP have no cash value.\n5. Termination: misuse may lead to suspension.\n\nReplace this text with counsel-approved copy before production.';

  @override
  String get legalPrivacyStub =>
      'We respect your privacy.\n\n1. Data we collect: account info, usage analytics, device tokens for notifications.\n2. Use: to run the service, improve quality, and comply with law.\n3. Sharing: service providers (e.g. hosting, payments) under contract.\n4. Rights: access, correction, deletion per applicable law (e.g. DPDP).\n\nReplace with your final policy and host URLs for stores.';

  @override
  String get faqPasswordQ => 'How do I reset my password?';

  @override
  String get faqPasswordA =>
      'Login → Forgot password → enter email → OTP → set a new password.';

  @override
  String get faqLivesQ => 'How do lives work?';

  @override
  String get faqLivesA =>
      'Hearts are spent when you finish a category quiz (each completion costs one heart while you\'re below max). They refill automatically over time — check Profile for the countdown. Daily challenge and reviewing mistakes don\'t use hearts.';

  @override
  String get faqPremiumQ => 'How do Premium and Pro differ?';

  @override
  String get faqPremiumA =>
      'Premium unlocks all subjects and higher limits. Pro adds power-user perks — tune copy when plans are final.';

  @override
  String get faqBattleQ => 'How do real-time battles work?';

  @override
  String get faqBattleA =>
      'Both players get the same questions; the server validates answers and timers for fairness.';

  @override
  String get faqDataQ => 'How do I delete my account?';

  @override
  String get faqDataA =>
      'Profile → settings → delete account (when wired) or email support — implement per DPDP checklist.';

  @override
  String get helpChipAll => 'All';

  @override
  String get helpChipAccount => 'Account';

  @override
  String get helpChipQuiz => 'Quiz';

  @override
  String get helpChipBattle => 'Battle';

  @override
  String get helpChipPayment => 'Payment';

  @override
  String get editProfileFullName => 'Full name';

  @override
  String get editProfileUsername => 'Username';

  @override
  String get editProfileBio => 'Bio';

  @override
  String get editProfileExam => 'Target exam';

  @override
  String get editProfileState => 'State / UT';

  @override
  String get editProfileSave => 'Save changes';

  @override
  String get editProfileSavedDemo => 'Saved locally — API will sync this next.';

  @override
  String get examNeet => 'NEET';

  @override
  String get examJee => 'JEE';

  @override
  String get examSsc => 'SSC';

  @override
  String get examUpsc => 'UPSC';

  @override
  String get examPlacement => 'Placement';

  @override
  String get examGeneral => 'General';

  @override
  String get stateSelectHint => 'Select state';

  @override
  String get subscriptionHeadline =>
      'Go Premium for unlimited quizzes & battles';

  @override
  String get subscriptionWebNote =>
      'Payment runs on our website with Razorpay; the app will unlock after webhook.';

  @override
  String get subPlanPremium => 'Premium';

  @override
  String get subPlanPro => 'Pro';

  @override
  String get subPremiumPrice => '₹99 / month';

  @override
  String get subProPrice => '₹199 / month';

  @override
  String get subBulletPrem1 =>
      'Unlimited questions (50,000+ AI-generated quizzes)';

  @override
  String get subBulletPrem2 => 'Unlock all subjects & categories';

  @override
  String get subBulletPrem3 => 'Priority placement on global leaderboards';

  @override
  String get subBulletPrem4 => 'Ad-free experience with zero distractions';

  @override
  String get subBulletPrem5 => 'Unlimited daily live battles with friends';

  @override
  String get subBulletPro1 => 'Everything included in Premium plan';

  @override
  String get subBulletPro2 => '2× XP Booster (Level up twice as fast)';

  @override
  String get subBulletPro3 => 'Exclusive Pro verified badge on profile';

  @override
  String get subBulletPro4 => 'Early access to new game modes & custom themes';

  @override
  String get subBulletPro5 => 'Deep performance analytics & mistake reviews';

  @override
  String get shareInviteCopyBody =>
      'I\'m on NebulaQuiz AI — daily quizzes and live battles. Install the app and let\'s play!';

  @override
  String get shareProfileCopied => 'Invite message copied';

  @override
  String get rateSelectStars => 'Tap stars';

  @override
  String get shopTitle => 'Gem Shop';

  @override
  String get searchTitle => 'Search';

  @override
  String get friendProfileTitle => 'Player';

  @override
  String get liveBattleTitle => 'Live Battle';

  @override
  String get languageTitle => 'Language';

  @override
  String get termsScreenTitle => 'Privacy Policy';

  @override
  String get helpScreenTitle => 'Help & FAQ';

  @override
  String get editProfileTitle => 'Edit profile';

  @override
  String get subscriptionTitle => 'Premium';

  @override
  String get profileSettingsLanguage => 'Language';

  @override
  String get profileSettingsHelp => 'Help & FAQ';

  @override
  String get profileSettingsStats => 'Your stats';

  @override
  String get profileSettingsShop => 'Gem shop';

  @override
  String get profileSettingsAchievements => 'Achievements';

  @override
  String get profileSettingsSubscription => 'Premium & plans';

  @override
  String get profileSettingsRateApp => 'Rate the app';

  @override
  String get rateAppTitle => 'Enjoying NebulaQuiz AI?';

  @override
  String get rateAppSubtitle => 'Tap a star, then share feedback on the store.';

  @override
  String get rateAppButton => 'Rate on Play Store';

  @override
  String get rateAppLater => 'Maybe later';

  @override
  String get rateAppThanksFeedback => 'Thanks for your feedback!';

  @override
  String get rateAppStoreUnavailable =>
      'Could not open the store. Try again from Profile → Rate the app.';

  @override
  String get subjectPickTitle => 'Choose subject';

  @override
  String get subjectPickStart => 'Start quiz';

  @override
  String get battleOpenLiveDemo => 'Open live battle (demo)';

  @override
  String get profileLanguageSystem => 'System default';

  @override
  String get maintenanceTitle => 'Under maintenance';

  @override
  String get maintenanceBody =>
      'NebulaQuiz AI is temporarily unavailable. Please try again in a few minutes.';

  @override
  String get maintenanceRetry => 'Check again';

  @override
  String get forceUpdateTitle => 'Update required';

  @override
  String get forceUpdateBody =>
      'A newer version of NebulaQuiz AI is required to continue.';

  @override
  String get forceUpdateOpenLink => 'Copy update link';

  @override
  String get forceUpdateLinkCopied =>
      'Update link copied — open it in your browser or Play Store.';

  @override
  String get limitOutOfLivesTitle => 'Out of Lives! ❤️';

  @override
  String get limitOutOfLivesMessage =>
      'Practice requires at least 1 heart. Upgrade to Premium for unlimited lives, or refill instantly using gems.';

  @override
  String get limitOutOfLivesUpgrade => 'Upgrade to Premium 👑';

  @override
  String get limitOutOfLivesWatchAd => 'Watch Ad for 1 Life 📺';

  @override
  String get limitOutOfLivesGems => 'Refill Lives (20 Gems) 💎';

  @override
  String get limitQuestionsTitle => 'Daily Limit Reached! 🛑';

  @override
  String get limitQuestionsMessage =>
      'You have completed your daily practice quota of 20 questions. Upgrade to Premium for unlimited questions, or buy a daily boost.';

  @override
  String get limitQuestionsUpgrade => 'Upgrade to Premium 👑';

  @override
  String get limitQuestionsGems => 'Get +10 Questions (10 Gems) 💎';

  @override
  String get limitQuestionsNeedGems => 'Need 10 Gems 💎';

  @override
  String get limitBattlesTitle => 'Daily Battle Limit Reached! ⚔️';

  @override
  String get limitBattlesMessage =>
      'You have reached your daily limit of 2 live battles. Upgrade to Premium for unlimited battles, or buy a daily boost.';

  @override
  String get limitBattlesUpgrade => 'Upgrade to Premium 👑';

  @override
  String get limitBattlesGems => 'Get +2 Battles (15 Gems) 💎';

  @override
  String get limitBattlesNeedGems => 'Need 15 Gems 💎';

  @override
  String get limitGemsRefilled => 'Refill purchase successful!';

  @override
  String get limitGemsNotEnough =>
      'Insufficient gems. Please buy gems from the shop.';
}
