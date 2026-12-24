import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('hi'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'NebulaQuiz AI'**
  String get appTitle;

  /// No description provided for @splashTagline.
  ///
  /// In en, this message translates to:
  /// **'Battle. Learn. Conquer.'**
  String get splashTagline;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get loading;

  /// No description provided for @claimNow.
  ///
  /// In en, this message translates to:
  /// **'CLAIM NOW'**
  String get claimNow;

  /// No description provided for @livesLeftTitle.
  ///
  /// In en, this message translates to:
  /// **'Lives left'**
  String get livesLeftTitle;

  /// No description provided for @livesAllReady.
  ///
  /// In en, this message translates to:
  /// **'All hearts ready'**
  String get livesAllReady;

  /// No description provided for @livesRefillPending.
  ///
  /// In en, this message translates to:
  /// **'Next heart refills while you rest'**
  String get livesRefillPending;

  /// No description provided for @livesGuestHint.
  ///
  /// In en, this message translates to:
  /// **'Sign in to use hearts & sync progress'**
  String get livesGuestHint;

  /// No description provided for @homeLivesHonestNote.
  ///
  /// In en, this message translates to:
  /// **'Heart refills aren’t synced yet — your streak and gems below are live.'**
  String get homeLivesHonestNote;

  /// No description provided for @livesNextHeartInMinutes.
  ///
  /// In en, this message translates to:
  /// **'~{minutes} min until next heart'**
  String livesNextHeartInMinutes(int minutes);

  /// No description provided for @profileStatGems.
  ///
  /// In en, this message translates to:
  /// **'Gems'**
  String get profileStatGems;

  /// No description provided for @dailyRewardClaimedSnack.
  ///
  /// In en, this message translates to:
  /// **'Daily reward claimed! You now have {total} gems.'**
  String dailyRewardClaimedSnack(int total);

  /// No description provided for @dailyRewardAlreadyClaimed.
  ///
  /// In en, this message translates to:
  /// **'You already claimed today’s reward. Come back tomorrow!'**
  String get dailyRewardAlreadyClaimed;

  /// No description provided for @dailyRewardComeBackTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Come back tomorrow'**
  String get dailyRewardComeBackTomorrow;

  /// No description provided for @dailyRewardLoginToClaim.
  ///
  /// In en, this message translates to:
  /// **'Sign in to claim your daily gems'**
  String get dailyRewardLoginToClaim;

  /// No description provided for @dailyRewardTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily reward'**
  String get dailyRewardTitle;

  /// No description provided for @homeGalaxySkillProgress.
  ///
  /// In en, this message translates to:
  /// **'Skill progress'**
  String get homeGalaxySkillProgress;

  /// No description provided for @homeGalaxyAchievements.
  ///
  /// In en, this message translates to:
  /// **'Achievements'**
  String get homeGalaxyAchievements;

  /// No description provided for @homeGalaxyBattles.
  ///
  /// In en, this message translates to:
  /// **'Friends battling'**
  String get homeGalaxyBattles;

  /// No description provided for @homeGalaxyStreakDays.
  ///
  /// In en, this message translates to:
  /// **'{count} days!'**
  String homeGalaxyStreakDays(int count);

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get errorGeneric;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get getStarted;

  /// No description provided for @onboardingTitle1.
  ///
  /// In en, this message translates to:
  /// **'Learn fast'**
  String get onboardingTitle1;

  /// No description provided for @onboardingBody1.
  ///
  /// In en, this message translates to:
  /// **'Short quizzes built for steady daily practice—whatever exam you chase.'**
  String get onboardingBody1;

  /// No description provided for @onboardingTitle2.
  ///
  /// In en, this message translates to:
  /// **'Track streaks'**
  String get onboardingTitle2;

  /// No description provided for @onboardingBody2.
  ///
  /// In en, this message translates to:
  /// **'Build a daily habit with streaks and rewards.'**
  String get onboardingBody2;

  /// No description provided for @onboardingTitle3.
  ///
  /// In en, this message translates to:
  /// **'Compete fairly'**
  String get onboardingTitle3;

  /// No description provided for @onboardingBody3.
  ///
  /// In en, this message translates to:
  /// **'Climb the leaderboard and challenge friends.'**
  String get onboardingBody3;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue your streak'**
  String get loginSubtitle;

  /// No description provided for @registerTitle.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get registerTitle;

  /// No description provided for @registerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Join thousands of daily quiz players'**
  String get registerSubtitle;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @nameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get nameLabel;

  /// No description provided for @loginButton.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get loginButton;

  /// No description provided for @registerButton.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get registerButton;

  /// No description provided for @noAccount.
  ///
  /// In en, this message translates to:
  /// **'No account?'**
  String get noAccount;

  /// No description provided for @haveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get haveAccount;

  /// No description provided for @onboardingContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue →'**
  String get onboardingContinue;

  /// No description provided for @onboardingLetsGo.
  ///
  /// In en, this message translates to:
  /// **'Let\'s Go! 🚀'**
  String get onboardingLetsGo;

  /// No description provided for @onboardingHtml1Line1.
  ///
  /// In en, this message translates to:
  /// **'Learn Smarter,'**
  String get onboardingHtml1Line1;

  /// No description provided for @onboardingHtml1Accent.
  ///
  /// In en, this message translates to:
  /// **'Not Harder'**
  String get onboardingHtml1Accent;

  /// No description provided for @onboardingHtml1Body.
  ///
  /// In en, this message translates to:
  /// **'Personalized quizzes that adapt to your weak spots. Get better every single day with AI-powered learning paths.'**
  String get onboardingHtml1Body;

  /// No description provided for @onboardingHtml2Line1.
  ///
  /// In en, this message translates to:
  /// **'Battle Friends'**
  String get onboardingHtml2Line1;

  /// No description provided for @onboardingHtml2Accent.
  ///
  /// In en, this message translates to:
  /// **'in Real-Time'**
  String get onboardingHtml2Accent;

  /// No description provided for @onboardingHtml2Body.
  ///
  /// In en, this message translates to:
  /// **'Challenge friends or random opponents in live 1v1 quiz battles. Win XP, climb the leaderboard, become a legend.'**
  String get onboardingHtml2Body;

  /// No description provided for @onboardingHtml3Line1.
  ///
  /// In en, this message translates to:
  /// **'Earn Rewards,'**
  String get onboardingHtml3Line1;

  /// No description provided for @onboardingHtml3Accent.
  ///
  /// In en, this message translates to:
  /// **'Reach the Top'**
  String get onboardingHtml3Accent;

  /// No description provided for @onboardingHtml3Body.
  ///
  /// In en, this message translates to:
  /// **'Daily quests, streak bonuses, achievement badges. Every quiz brings you closer to glory. Are you ready?'**
  String get onboardingHtml3Body;

  /// No description provided for @studyGoalTitle.
  ///
  /// In en, this message translates to:
  /// **'What are you preparing for?'**
  String get studyGoalTitle;

  /// No description provided for @studyGoalSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose the exam you’re preparing for—topics on Home, live battles, and the leaderboard stay matched to your goal. We’ll add more goals over time; switch anytime from Profile.'**
  String get studyGoalSubtitle;

  /// No description provided for @studyGoalContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get studyGoalContinue;

  /// No description provided for @registerHtmlTargetExam.
  ///
  /// In en, this message translates to:
  /// **'Target exam'**
  String get registerHtmlTargetExam;

  /// No description provided for @loginHtmlWelcomePrefix.
  ///
  /// In en, this message translates to:
  /// **'Welcome to '**
  String get loginHtmlWelcomePrefix;

  /// No description provided for @loginHtmlBrand.
  ///
  /// In en, this message translates to:
  /// **'NebulaQuiz'**
  String get loginHtmlBrand;

  /// No description provided for @loginHtmlSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue your journey'**
  String get loginHtmlSubtitle;

  /// No description provided for @loginHtmlEmailHint.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get loginHtmlEmailHint;

  /// No description provided for @loginHtmlPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get loginHtmlPasswordHint;

  /// No description provided for @loginHtmlForgot.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get loginHtmlForgot;

  /// No description provided for @loginHtmlSignIn.
  ///
  /// In en, this message translates to:
  /// **'🚀 SIGN IN'**
  String get loginHtmlSignIn;

  /// No description provided for @loginHtmlOrDivider.
  ///
  /// In en, this message translates to:
  /// **'OR CONTINUE WITH'**
  String get loginHtmlOrDivider;

  /// No description provided for @loginHtmlGoogle.
  ///
  /// In en, this message translates to:
  /// **'🌐 Continue with Google'**
  String get loginHtmlGoogle;

  /// No description provided for @loginHtmlApple.
  ///
  /// In en, this message translates to:
  /// **'🍎 Continue with Apple'**
  String get loginHtmlApple;

  /// No description provided for @loginHtmlSignupPrompt.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? '**
  String get loginHtmlSignupPrompt;

  /// No description provided for @loginHtmlSignupLink.
  ///
  /// In en, this message translates to:
  /// **'Sign up free'**
  String get loginHtmlSignupLink;

  /// No description provided for @registerHtmlTopTitle.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get registerHtmlTopTitle;

  /// No description provided for @registerHtmlJoinPrefix.
  ///
  /// In en, this message translates to:
  /// **'Join '**
  String get registerHtmlJoinPrefix;

  /// No description provided for @registerHtmlBrand.
  ///
  /// In en, this message translates to:
  /// **'NebulaQuiz'**
  String get registerHtmlBrand;

  /// No description provided for @registerHtmlSub.
  ///
  /// In en, this message translates to:
  /// **'Free forever. No credit card needed.'**
  String get registerHtmlSub;

  /// No description provided for @registerHtmlFirstName.
  ///
  /// In en, this message translates to:
  /// **'First name'**
  String get registerHtmlFirstName;

  /// No description provided for @registerHtmlLastName.
  ///
  /// In en, this message translates to:
  /// **'Last name'**
  String get registerHtmlLastName;

  /// No description provided for @registerHtmlMobile.
  ///
  /// In en, this message translates to:
  /// **'Mobile number'**
  String get registerHtmlMobile;

  /// No description provided for @registerHtmlCreatePassword.
  ///
  /// In en, this message translates to:
  /// **'Create password'**
  String get registerHtmlCreatePassword;

  /// No description provided for @registerHtmlConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get registerHtmlConfirmPassword;

  /// No description provided for @registerHtmlCreateAccount.
  ///
  /// In en, this message translates to:
  /// **'🚀 CREATE ACCOUNT'**
  String get registerHtmlCreateAccount;

  /// No description provided for @registerHtmlOrDivider.
  ///
  /// In en, this message translates to:
  /// **'OR SIGN UP WITH'**
  String get registerHtmlOrDivider;

  /// No description provided for @registerHtmlGoogle.
  ///
  /// In en, this message translates to:
  /// **'🌐 Google'**
  String get registerHtmlGoogle;

  /// No description provided for @registerHtmlApple.
  ///
  /// In en, this message translates to:
  /// **'🍎 Apple'**
  String get registerHtmlApple;

  /// No description provided for @registerHtmlAlreadyPrefix.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? '**
  String get registerHtmlAlreadyPrefix;

  /// No description provided for @registerHtmlSignInLink.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get registerHtmlSignInLink;

  /// No description provided for @termsAgreePrefix.
  ///
  /// In en, this message translates to:
  /// **'I agree to the '**
  String get termsAgreePrefix;

  /// No description provided for @termsTos.
  ///
  /// In en, this message translates to:
  /// **''**
  String get termsTos;

  /// No description provided for @termsMiddle.
  ///
  /// In en, this message translates to:
  /// **''**
  String get termsMiddle;

  /// No description provided for @termsPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get termsPrivacy;

  /// No description provided for @forgotHtmlTitle.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password'**
  String get forgotHtmlTitle;

  /// No description provided for @forgotHtmlStep1Title.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get forgotHtmlStep1Title;

  /// No description provided for @forgotHtmlStep1Sub.
  ///
  /// In en, this message translates to:
  /// **'We\'ll send a verification code to reset your password'**
  String get forgotHtmlStep1Sub;

  /// No description provided for @forgotHtmlSendOtp.
  ///
  /// In en, this message translates to:
  /// **'📨 SEND OTP'**
  String get forgotHtmlSendOtp;

  /// No description provided for @forgotHtmlStep2Title.
  ///
  /// In en, this message translates to:
  /// **'Enter OTP'**
  String get forgotHtmlStep2Title;

  /// No description provided for @forgotHtmlStep2Sub.
  ///
  /// In en, this message translates to:
  /// **'We sent a 4-digit code to your email'**
  String get forgotHtmlStep2Sub;

  /// No description provided for @forgotHtmlResendPrefix.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t receive? '**
  String get forgotHtmlResendPrefix;

  /// No description provided for @forgotHtmlResendLink.
  ///
  /// In en, this message translates to:
  /// **'Resend OTP'**
  String get forgotHtmlResendLink;

  /// No description provided for @forgotHtmlVerifyOtp.
  ///
  /// In en, this message translates to:
  /// **'✅ VERIFY OTP'**
  String get forgotHtmlVerifyOtp;

  /// No description provided for @forgotHtmlStep3Title.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get forgotHtmlStep3Title;

  /// No description provided for @forgotHtmlStep3Sub.
  ///
  /// In en, this message translates to:
  /// **'Create a strong new password'**
  String get forgotHtmlStep3Sub;

  /// No description provided for @forgotHtmlResetPassword.
  ///
  /// In en, this message translates to:
  /// **'🔄 RESET PASSWORD'**
  String get forgotHtmlResetPassword;

  /// No description provided for @forgotHtmlSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Password Reset!'**
  String get forgotHtmlSuccessTitle;

  /// No description provided for @forgotHtmlSuccessSub.
  ///
  /// In en, this message translates to:
  /// **'Your password has been updated successfully'**
  String get forgotHtmlSuccessSub;

  /// No description provided for @forgotHtmlBackToLogin.
  ///
  /// In en, this message translates to:
  /// **'🚀 BACK TO LOGIN'**
  String get forgotHtmlBackToLogin;

  /// No description provided for @homeTitle.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeTitle;

  /// No description provided for @greetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get greetingMorning;

  /// No description provided for @greetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get greetingAfternoon;

  /// No description provided for @greetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get greetingEvening;

  /// No description provided for @homeWelcomeNamed.
  ///
  /// In en, this message translates to:
  /// **'{greeting}, {name}!'**
  String homeWelcomeNamed(String greeting, String name);

  /// No description provided for @homeWelcomeGuest.
  ///
  /// In en, this message translates to:
  /// **'{greeting}!'**
  String homeWelcomeGuest(String greeting);

  /// No description provided for @homeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your study goal sets topics, battles & ranks. Pick a category and stack XP.'**
  String get homeSubtitle;

  /// No description provided for @homeSectionToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get homeSectionToday;

  /// No description provided for @homeSectionTogether.
  ///
  /// In en, this message translates to:
  /// **'Play together'**
  String get homeSectionTogether;

  /// No description provided for @homeSectionImprove.
  ///
  /// In en, this message translates to:
  /// **'Improve'**
  String get homeSectionImprove;

  /// No description provided for @homeHeroCategoriesCount.
  ///
  /// In en, this message translates to:
  /// **'{count} categories'**
  String homeHeroCategoriesCount(int count);

  /// No description provided for @homePracticeFocusSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all in profile'**
  String get homePracticeFocusSeeAll;

  /// No description provided for @categoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categoriesTitle;

  /// No description provided for @dailyChallenge.
  ///
  /// In en, this message translates to:
  /// **'Daily challenge'**
  String get dailyChallenge;

  /// No description provided for @dailyChallengeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Beat yesterday’s score'**
  String get dailyChallengeSubtitle;

  /// No description provided for @dailyChallengeTimeLeftLabel.
  ///
  /// In en, this message translates to:
  /// **'Time left'**
  String get dailyChallengeTimeLeftLabel;

  /// No description provided for @dailyChallengeComeBackTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Come back tomorrow'**
  String get dailyChallengeComeBackTomorrow;

  /// No description provided for @leaderboardHomeGuestHint.
  ///
  /// In en, this message translates to:
  /// **'Sign in to compete on the leaderboard.'**
  String get leaderboardHomeGuestHint;

  /// No description provided for @leaderboardHomeEmpty.
  ///
  /// In en, this message translates to:
  /// **'Play a quiz to climb the leaderboard.'**
  String get leaderboardHomeEmpty;

  /// No description provided for @streakLabel.
  ///
  /// In en, this message translates to:
  /// **'Day streak'**
  String get streakLabel;

  /// No description provided for @playTipTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick tip'**
  String get playTipTitle;

  /// No description provided for @playTip1.
  ///
  /// In en, this message translates to:
  /// **'Mix categories — variety keeps your brain sharper than repeating the same topic.'**
  String get playTip1;

  /// No description provided for @playTip2.
  ///
  /// In en, this message translates to:
  /// **'Wrong answers are free lessons. Read the explanation whenever it pops up.'**
  String get playTip2;

  /// No description provided for @playTip3.
  ///
  /// In en, this message translates to:
  /// **'Short daily sessions beat long rare cramming. Your streak rewards showing up.'**
  String get playTip3;

  /// No description provided for @playTip4.
  ///
  /// In en, this message translates to:
  /// **'Before you tap, eliminate obvious wrong options — speed comes from focus.'**
  String get playTip4;

  /// No description provided for @playTip5.
  ///
  /// In en, this message translates to:
  /// **'Try the daily challenge first; it’s the same set for everyone — fair competition.'**
  String get playTip5;

  /// No description provided for @startQuiz.
  ///
  /// In en, this message translates to:
  /// **'Start quiz'**
  String get startQuiz;

  /// No description provided for @questionCountLabel.
  ///
  /// In en, this message translates to:
  /// **'{count} questions'**
  String questionCountLabel(int count);

  /// No description provided for @leaderboardTab.
  ///
  /// In en, this message translates to:
  /// **'Leaderboard'**
  String get leaderboardTab;

  /// No description provided for @profileTab.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTab;

  /// No description provided for @quizTitle.
  ///
  /// In en, this message translates to:
  /// **'Quiz'**
  String get quizTitle;

  /// No description provided for @dailyQuizTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily challenge'**
  String get dailyQuizTitle;

  /// No description provided for @explanationSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Why this answer?'**
  String get explanationSheetTitle;

  /// No description provided for @explanationSheetBadge.
  ///
  /// In en, this message translates to:
  /// **'AI insight'**
  String get explanationSheetBadge;

  /// No description provided for @gotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get gotIt;

  /// No description provided for @dailyCompleteTitle.
  ///
  /// In en, this message translates to:
  /// **'You already played today'**
  String get dailyCompleteTitle;

  /// No description provided for @dailyCompleteBody.
  ///
  /// In en, this message translates to:
  /// **'Come back tomorrow for a fresh daily challenge.'**
  String get dailyCompleteBody;

  /// No description provided for @dailySignInTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily challenge'**
  String get dailySignInTitle;

  /// No description provided for @dailySignInBody.
  ///
  /// In en, this message translates to:
  /// **'Sign in or create an account to play the daily challenge and build your streak.'**
  String get dailySignInBody;

  /// No description provided for @questionProgress.
  ///
  /// In en, this message translates to:
  /// **'Question {current} of {total}'**
  String questionProgress(int current, int total);

  /// No description provided for @timeLeft.
  ///
  /// In en, this message translates to:
  /// **'{seconds}s left'**
  String timeLeft(int seconds);

  /// No description provided for @nextQuestion.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get nextQuestion;

  /// No description provided for @finishQuiz.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get finishQuiz;

  /// No description provided for @resultTitle.
  ///
  /// In en, this message translates to:
  /// **'Results'**
  String get resultTitle;

  /// No description provided for @yourScore.
  ///
  /// In en, this message translates to:
  /// **'Your score'**
  String get yourScore;

  /// No description provided for @correctAnswers.
  ///
  /// In en, this message translates to:
  /// **'Correct: {count}'**
  String correctAnswers(int count);

  /// No description provided for @backToHome.
  ///
  /// In en, this message translates to:
  /// **'Back to home'**
  String get backToHome;

  /// No description provided for @playAgain.
  ///
  /// In en, this message translates to:
  /// **'Play again'**
  String get playAgain;

  /// No description provided for @rewardedAdButton.
  ///
  /// In en, this message translates to:
  /// **'Watch ad — earn gems'**
  String get rewardedAdButton;

  /// No description provided for @rewardedAdThanks.
  ///
  /// In en, this message translates to:
  /// **'Thanks for supporting NebulaQuiz AI!'**
  String get rewardedAdThanks;

  /// No description provided for @rewardedAdGemsGranted.
  ///
  /// In en, this message translates to:
  /// **'+{gems} gems added to your balance'**
  String rewardedAdGemsGranted(int gems);

  /// No description provided for @rewardedAdLimitReached.
  ///
  /// In en, this message translates to:
  /// **'Daily ad reward limit reached. Try again tomorrow.'**
  String get rewardedAdLimitReached;

  /// No description provided for @shopWatchAdForGems.
  ///
  /// In en, this message translates to:
  /// **'Watch a short ad to earn bonus gems'**
  String get shopWatchAdForGems;

  /// No description provided for @shopGemPacksComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Gem packs via Play Store — coming in a later update.'**
  String get shopGemPacksComingSoon;

  /// No description provided for @questsClaimToast.
  ///
  /// In en, this message translates to:
  /// **'Reward claimed!'**
  String get questsClaimToast;

  /// No description provided for @resultBadgePerfect.
  ///
  /// In en, this message translates to:
  /// **'Perfect score!'**
  String get resultBadgePerfect;

  /// No description provided for @resultBadgeGreat.
  ///
  /// In en, this message translates to:
  /// **'Great work!'**
  String get resultBadgeGreat;

  /// No description provided for @resultBadgeGood.
  ///
  /// In en, this message translates to:
  /// **'Nice effort!'**
  String get resultBadgeGood;

  /// No description provided for @resultBadgeKeepGoing.
  ///
  /// In en, this message translates to:
  /// **'Keep going — practice makes perfect'**
  String get resultBadgeKeepGoing;

  /// No description provided for @resultReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Review answers'**
  String get resultReviewTitle;

  /// No description provided for @resultReviewSkipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped / time up'**
  String get resultReviewSkipped;

  /// No description provided for @resultReviewYourPick.
  ///
  /// In en, this message translates to:
  /// **'Your pick'**
  String get resultReviewYourPick;

  /// No description provided for @resultReviewCorrectAnswer.
  ///
  /// In en, this message translates to:
  /// **'Correct answer'**
  String get resultReviewCorrectAnswer;

  /// No description provided for @resultReviewShowWhy.
  ///
  /// In en, this message translates to:
  /// **'Why?'**
  String get resultReviewShowWhy;

  /// No description provided for @leaderboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Leaderboard'**
  String get leaderboardTitle;

  /// No description provided for @leaderboardRankingsGradientWord.
  ///
  /// In en, this message translates to:
  /// **'Rankings'**
  String get leaderboardRankingsGradientWord;

  /// No description provided for @leaderboardSeasonChip.
  ///
  /// In en, this message translates to:
  /// **'🌙 Season 4'**
  String get leaderboardSeasonChip;

  /// No description provided for @leaderboardTabGlobal.
  ///
  /// In en, this message translates to:
  /// **'Global'**
  String get leaderboardTabGlobal;

  /// No description provided for @leaderboardTabFriends.
  ///
  /// In en, this message translates to:
  /// **'Friends'**
  String get leaderboardTabFriends;

  /// No description provided for @leaderboardTabSchool.
  ///
  /// In en, this message translates to:
  /// **'School'**
  String get leaderboardTabSchool;

  /// No description provided for @leaderboardTabWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get leaderboardTabWeekly;

  /// No description provided for @leaderboardTabMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get leaderboardTabMonthly;

  /// No description provided for @leaderboardTop3Title.
  ///
  /// In en, this message translates to:
  /// **'🏅 Top 3 Champions'**
  String get leaderboardTop3Title;

  /// No description provided for @leaderboardRankPosGlobal.
  ///
  /// In en, this message translates to:
  /// **'📍 Rank #{rank} Globally'**
  String leaderboardRankPosGlobal(int rank);

  /// No description provided for @leaderboardRankChangePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'▲ +2 Today'**
  String get leaderboardRankChangePlaceholder;

  /// No description provided for @leaderboardStatTotalXp.
  ///
  /// In en, this message translates to:
  /// **'Total XP'**
  String get leaderboardStatTotalXp;

  /// No description provided for @leaderboardStatLevel.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get leaderboardStatLevel;

  /// No description provided for @leaderboardStatStreak.
  ///
  /// In en, this message translates to:
  /// **'Streak'**
  String get leaderboardStatStreak;

  /// No description provided for @leaderboardStatBadges.
  ///
  /// In en, this message translates to:
  /// **'Badges'**
  String get leaderboardStatBadges;

  /// No description provided for @leaderboardNextRankLine.
  ///
  /// In en, this message translates to:
  /// **'🎯 Next: Rank #{rank} ({name})'**
  String leaderboardNextRankLine(int rank, String name);

  /// No description provided for @leaderboardXpToGo.
  ///
  /// In en, this message translates to:
  /// **'{xp} XP to go'**
  String leaderboardXpToGo(String xp);

  /// No description provided for @leaderboardTopRankMessage.
  ///
  /// In en, this message translates to:
  /// **'You are at the top of this board. Keep it!'**
  String get leaderboardTopRankMessage;

  /// No description provided for @leaderboardYouSuffix.
  ///
  /// In en, this message translates to:
  /// **'(You)'**
  String get leaderboardYouSuffix;

  /// No description provided for @leaderboardLvShort.
  ///
  /// In en, this message translates to:
  /// **'⚡ LV.{level}'**
  String leaderboardLvShort(int level);

  /// No description provided for @leaderboardStreakDays.
  ///
  /// In en, this message translates to:
  /// **'🔥 {days} days'**
  String leaderboardStreakDays(int days);

  /// No description provided for @leaderboardYouTag.
  ///
  /// In en, this message translates to:
  /// **'YOU'**
  String get leaderboardYouTag;

  /// No description provided for @leaderboardMetaTodayPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'—'**
  String get leaderboardMetaTodayPlaceholder;

  /// No description provided for @questsNavLabel.
  ///
  /// In en, this message translates to:
  /// **'Quests'**
  String get questsNavLabel;

  /// No description provided for @questsTitle.
  ///
  /// In en, this message translates to:
  /// **'Quests'**
  String get questsTitle;

  /// No description provided for @questsHeroSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Complete quests to earn XP and rewards.'**
  String get questsHeroSubtitle;

  /// No description provided for @questsDoneTodayRatio.
  ///
  /// In en, this message translates to:
  /// **'{done}/{total}'**
  String questsDoneTodayRatio(int done, int total);

  /// No description provided for @questsDoneTodayLabel.
  ///
  /// In en, this message translates to:
  /// **'DONE TODAY'**
  String get questsDoneTodayLabel;

  /// No description provided for @questsStatCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get questsStatCompleted;

  /// No description provided for @questsStatXpEarned.
  ///
  /// In en, this message translates to:
  /// **'XP Earned'**
  String get questsStatXpEarned;

  /// No description provided for @questsStatActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get questsStatActive;

  /// No description provided for @questsStatGems.
  ///
  /// In en, this message translates to:
  /// **'Gems Won'**
  String get questsStatGems;

  /// No description provided for @questsTabDaily.
  ///
  /// In en, this message translates to:
  /// **'🔥 Daily'**
  String get questsTabDaily;

  /// No description provided for @questsTabWeekly.
  ///
  /// In en, this message translates to:
  /// **'⚡ Weekly'**
  String get questsTabWeekly;

  /// No description provided for @questsTabSpecial.
  ///
  /// In en, this message translates to:
  /// **'🏆 Special'**
  String get questsTabSpecial;

  /// No description provided for @questsTabCompleted.
  ///
  /// In en, this message translates to:
  /// **'✅ Completed'**
  String get questsTabCompleted;

  /// No description provided for @questsClaimReward.
  ///
  /// In en, this message translates to:
  /// **'🎁 CLAIM REWARD'**
  String get questsClaimReward;

  /// No description provided for @questsBattleComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Battles are coming soon.'**
  String get questsBattleComingSoon;

  /// No description provided for @questCardBrainTitle.
  ///
  /// In en, this message translates to:
  /// **'Brain Warrior'**
  String get questCardBrainTitle;

  /// No description provided for @questCardBrainDesc.
  ///
  /// In en, this message translates to:
  /// **'Answer 15 questions correctly in a row without any wrong answer'**
  String get questCardBrainDesc;

  /// No description provided for @questCardSpeedTitle.
  ///
  /// In en, this message translates to:
  /// **'Speed Demon'**
  String get questCardSpeedTitle;

  /// No description provided for @questCardSpeedDesc.
  ///
  /// In en, this message translates to:
  /// **'Complete a quiz in under 60 seconds with 80% accuracy'**
  String get questCardSpeedDesc;

  /// No description provided for @questCardStreakTitle.
  ///
  /// In en, this message translates to:
  /// **'Streak Keeper'**
  String get questCardStreakTitle;

  /// No description provided for @questCardStreakDesc.
  ///
  /// In en, this message translates to:
  /// **'Maintain your daily login streak for 7 consecutive days'**
  String get questCardStreakDesc;

  /// No description provided for @questCardChampionTitle.
  ///
  /// In en, this message translates to:
  /// **'Galaxy Champion'**
  String get questCardChampionTitle;

  /// No description provided for @questCardChampionDesc.
  ///
  /// In en, this message translates to:
  /// **'Reach Top 3 on the leaderboard and win 3 battle matches today'**
  String get questCardChampionDesc;

  /// No description provided for @questCardLegendary.
  ///
  /// In en, this message translates to:
  /// **'🌟 Legendary'**
  String get questCardLegendary;

  /// No description provided for @questCardBattleTitle.
  ///
  /// In en, this message translates to:
  /// **'Battle Master'**
  String get questCardBattleTitle;

  /// No description provided for @questCardBattleDesc.
  ///
  /// In en, this message translates to:
  /// **'Win 5 consecutive 1v1 battles against players with higher rank'**
  String get questCardBattleDesc;

  /// No description provided for @questCardTimeLeft.
  ///
  /// In en, this message translates to:
  /// **'⏱ {hours}h left'**
  String questCardTimeLeft(int hours);

  /// No description provided for @questCardDone.
  ///
  /// In en, this message translates to:
  /// **'✅ Done!'**
  String get questCardDone;

  /// No description provided for @questCardProgress.
  ///
  /// In en, this message translates to:
  /// **'Progress: {current}/{total}'**
  String questCardProgress(int current, int total);

  /// No description provided for @questsTabEmpty.
  ///
  /// In en, this message translates to:
  /// **'No quests in this tab yet.'**
  String get questsTabEmpty;

  /// No description provided for @battleArenaTitle.
  ///
  /// In en, this message translates to:
  /// **'Battle Arena'**
  String get battleArenaTitle;

  /// No description provided for @battleArenaSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Challenge friends or find a random opponent.'**
  String get battleArenaSubtitle;

  /// No description provided for @battleOnlinePulse.
  ///
  /// In en, this message translates to:
  /// **'{count} players online now'**
  String battleOnlinePulse(int count);

  /// No description provided for @battleSelectModeLabel.
  ///
  /// In en, this message translates to:
  /// **'SELECT MODE'**
  String get battleSelectModeLabel;

  /// No description provided for @battleChooseSubject.
  ///
  /// In en, this message translates to:
  /// **'CHOOSE SUBJECT'**
  String get battleChooseSubject;

  /// No description provided for @battleSubjectRandom.
  ///
  /// In en, this message translates to:
  /// **'🎲 Random'**
  String get battleSubjectRandom;

  /// No description provided for @battleWagerTitle.
  ///
  /// In en, this message translates to:
  /// **'⚡ WAGER XP'**
  String get battleWagerTitle;

  /// No description provided for @battleStakeSafe.
  ///
  /// In en, this message translates to:
  /// **'Safe'**
  String get battleStakeSafe;

  /// No description provided for @battleStakeNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get battleStakeNormal;

  /// No description provided for @battleStakeHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get battleStakeHigh;

  /// No description provided for @battleStakeAllIn.
  ///
  /// In en, this message translates to:
  /// **'🔥 All-in'**
  String get battleStakeAllIn;

  /// No description provided for @battleFriendsTitle.
  ///
  /// In en, this message translates to:
  /// **'👥 CHALLENGE A FRIEND'**
  String get battleFriendsTitle;

  /// No description provided for @battleChallenge.
  ///
  /// In en, this message translates to:
  /// **'Challenge'**
  String get battleChallenge;

  /// No description provided for @battleOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get battleOffline;

  /// No description provided for @battleFriendOfflineMeta.
  ///
  /// In en, this message translates to:
  /// **'👤 Offline • Last seen 1h ago'**
  String get battleFriendOfflineMeta;

  /// No description provided for @battleInviteFriendCta.
  ///
  /// In en, this message translates to:
  /// **'Friend quiz (invite / join)'**
  String get battleInviteFriendCta;

  /// No description provided for @battleFindMatch.
  ///
  /// In en, this message translates to:
  /// **'⚔️ FIND MATCH NOW'**
  String get battleFindMatch;

  /// No description provided for @battleFindingTitle.
  ///
  /// In en, this message translates to:
  /// **'Finding your opponent…'**
  String get battleFindingTitle;

  /// No description provided for @battleFindingSub.
  ///
  /// In en, this message translates to:
  /// **'Searching {count} players online'**
  String battleFindingSub(int count);

  /// No description provided for @battleCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get battleCancel;

  /// No description provided for @battleMatchDemoToast.
  ///
  /// In en, this message translates to:
  /// **'Demo: live matchmaking is not connected yet.'**
  String get battleMatchDemoToast;

  /// No description provided for @battleCategoriesLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading categories…'**
  String get battleCategoriesLoading;

  /// No description provided for @battleModeQuickTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick Battle'**
  String get battleModeQuickTitle;

  /// No description provided for @battleModeQuickDesc.
  ///
  /// In en, this message translates to:
  /// **'5 questions, 30s each'**
  String get battleModeQuickDesc;

  /// No description provided for @battleModeClassicTitle.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get battleModeClassicTitle;

  /// No description provided for @battleModeClassicDesc.
  ///
  /// In en, this message translates to:
  /// **'10 questions, 45s each'**
  String get battleModeClassicDesc;

  /// No description provided for @battleModeRankedTitle.
  ///
  /// In en, this message translates to:
  /// **'Ranked'**
  String get battleModeRankedTitle;

  /// No description provided for @battleModeRankedDesc.
  ///
  /// In en, this message translates to:
  /// **'15 questions, ranked match'**
  String get battleModeRankedDesc;

  /// No description provided for @battleModeSuddenTitle.
  ///
  /// In en, this message translates to:
  /// **'Sudden Death'**
  String get battleModeSuddenTitle;

  /// No description provided for @battleModeSuddenDesc.
  ///
  /// In en, this message translates to:
  /// **'1 wrong = game over!'**
  String get battleModeSuddenDesc;

  /// No description provided for @battleSignInForLive.
  ///
  /// In en, this message translates to:
  /// **'Sign in to play live battles.'**
  String get battleSignInForLive;

  /// No description provided for @battleRewardsSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'XP this match'**
  String get battleRewardsSectionTitle;

  /// No description provided for @battleXpEarnUpTo.
  ///
  /// In en, this message translates to:
  /// **'Up to {max} XP ({per} XP per correct answer).'**
  String battleXpEarnUpTo(int max, int per);

  /// No description provided for @battleModeXpUpTo.
  ///
  /// In en, this message translates to:
  /// **'Up to {max} XP'**
  String battleModeXpUpTo(int max);

  /// No description provided for @battleFriendInviteBlurb.
  ///
  /// In en, this message translates to:
  /// **'Invite a friend with a code, or join theirs — same quiz, compare scores when both finish.'**
  String get battleFriendInviteBlurb;

  /// No description provided for @battleLiveEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Open Battle Arena and tap Find Match to start a live duel.'**
  String get battleLiveEmptyHint;

  /// No description provided for @battleResultYouWon.
  ///
  /// In en, this message translates to:
  /// **'You won!'**
  String get battleResultYouWon;

  /// No description provided for @battleResultYouLost.
  ///
  /// In en, this message translates to:
  /// **'You lost'**
  String get battleResultYouLost;

  /// No description provided for @battleResultDraw.
  ///
  /// In en, this message translates to:
  /// **'It\'s a draw'**
  String get battleResultDraw;

  /// No description provided for @battleXpEarnedLine.
  ///
  /// In en, this message translates to:
  /// **'XP earned: {xp}'**
  String battleXpEarnedLine(int xp);

  /// No description provided for @battleOpponentLeftSuffix.
  ///
  /// In en, this message translates to:
  /// **' · opponent left'**
  String get battleOpponentLeftSuffix;

  /// No description provided for @youLabel.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get youLabel;

  /// No description provided for @rankLabel.
  ///
  /// In en, this message translates to:
  /// **'Rank'**
  String get rankLabel;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @profileNudgeTitle.
  ///
  /// In en, this message translates to:
  /// **'Your profile'**
  String get profileNudgeTitle;

  /// No description provided for @profileNudgeBody.
  ///
  /// In en, this message translates to:
  /// **'You’re on a default display name. Open Profile and tap edit next to your name to change it.'**
  String get profileNudgeBody;

  /// No description provided for @profileNudgeCta.
  ///
  /// In en, this message translates to:
  /// **'Open profile'**
  String get profileNudgeCta;

  /// No description provided for @profileEditNameTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit display name'**
  String get profileEditNameTitle;

  /// No description provided for @profileSaveName.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get profileSaveName;

  /// No description provided for @profileNameUpdated.
  ///
  /// In en, this message translates to:
  /// **'Display name updated'**
  String get profileNameUpdated;

  /// No description provided for @profilePracticeFocusTitle.
  ///
  /// In en, this message translates to:
  /// **'Practice focus'**
  String get profilePracticeFocusTitle;

  /// No description provided for @profilePracticeFocusSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Categories where accuracy is lowest — great targets for your next quiz.'**
  String get profilePracticeFocusSubtitle;

  /// No description provided for @profilePracticeFocusEmpty.
  ///
  /// In en, this message translates to:
  /// **'Play a few more quizzes to see personalized focus areas.'**
  String get profilePracticeFocusEmpty;

  /// No description provided for @profilePracticeFocusTapHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a row to start a quiz in that category.'**
  String get profilePracticeFocusTapHint;

  /// No description provided for @friendQuizTitle.
  ///
  /// In en, this message translates to:
  /// **'Friend quiz'**
  String get friendQuizTitle;

  /// No description provided for @friendQuizHomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Same questions — compare scores async'**
  String get friendQuizHomeSubtitle;

  /// No description provided for @friendQuizSheetCreate.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get friendQuizSheetCreate;

  /// No description provided for @friendQuizSheetJoin.
  ///
  /// In en, this message translates to:
  /// **'Join with code'**
  String get friendQuizSheetJoin;

  /// No description provided for @friendQuizSelectCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get friendQuizSelectCategory;

  /// No description provided for @friendQuizInviteCode.
  ///
  /// In en, this message translates to:
  /// **'Invite code'**
  String get friendQuizInviteCode;

  /// No description provided for @friendQuizCodeHint.
  ///
  /// In en, this message translates to:
  /// **'Enter 8-character code'**
  String get friendQuizCodeHint;

  /// No description provided for @friendQuizStartPlay.
  ///
  /// In en, this message translates to:
  /// **'Start quiz'**
  String get friendQuizStartPlay;

  /// No description provided for @friendQuizJoinPlay.
  ///
  /// In en, this message translates to:
  /// **'Join & play'**
  String get friendQuizJoinPlay;

  /// No description provided for @friendQuizCreating.
  ///
  /// In en, this message translates to:
  /// **'Creating…'**
  String get friendQuizCreating;

  /// No description provided for @friendQuizJoining.
  ///
  /// In en, this message translates to:
  /// **'Joining…'**
  String get friendQuizJoining;

  /// No description provided for @friendQuizAlreadySubmitted.
  ///
  /// In en, this message translates to:
  /// **'You already submitted this challenge.'**
  String get friendQuizAlreadySubmitted;

  /// No description provided for @friendQuizResultTitle.
  ///
  /// In en, this message translates to:
  /// **'Friend challenge'**
  String get friendQuizResultTitle;

  /// No description provided for @friendQuizWaitingOpponent.
  ///
  /// In en, this message translates to:
  /// **'Waiting for your friend to finish…'**
  String get friendQuizWaitingOpponent;

  /// No description provided for @friendQuizTie.
  ///
  /// In en, this message translates to:
  /// **'It\'s a tie!'**
  String get friendQuizTie;

  /// No description provided for @friendQuizYouWon.
  ///
  /// In en, this message translates to:
  /// **'You scored higher!'**
  String get friendQuizYouWon;

  /// No description provided for @friendQuizTheyWon.
  ///
  /// In en, this message translates to:
  /// **'Your friend scored higher this time.'**
  String get friendQuizTheyWon;

  /// No description provided for @friendQuizTheirScore.
  ///
  /// In en, this message translates to:
  /// **'Their score: {score}'**
  String friendQuizTheirScore(String score);

  /// No description provided for @mistakesPracticeTitle.
  ///
  /// In en, this message translates to:
  /// **'Fix mistakes'**
  String get mistakesPracticeTitle;

  /// No description provided for @mistakesPracticeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Review {count} questions you missed'**
  String mistakesPracticeSubtitle(int count);

  /// No description provided for @profilePracticeFocusUnknownCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get profilePracticeFocusUnknownCategory;

  /// No description provided for @profilePracticeFocusAccuracy.
  ///
  /// In en, this message translates to:
  /// **'{accuracy}% correct'**
  String profilePracticeFocusAccuracy(String accuracy);

  /// No description provided for @validationProfileNameLength.
  ///
  /// In en, this message translates to:
  /// **'Use at least 2 characters'**
  String get validationProfileNameLength;

  /// No description provided for @dailyReminderSettingTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily quiz reminder'**
  String get dailyReminderSettingTitle;

  /// No description provided for @dailyReminderSettingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Around 9:00 local time — keep your streak'**
  String get dailyReminderSettingSubtitle;

  /// No description provided for @dailyReminderNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'NebulaQuiz AI — Daily quiz'**
  String get dailyReminderNotificationTitle;

  /// No description provided for @dailyReminderNotificationBody.
  ///
  /// In en, this message translates to:
  /// **'Open the app and keep your streak alive!'**
  String get dailyReminderNotificationBody;

  /// No description provided for @fcmOpenAction.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get fcmOpenAction;

  /// No description provided for @notificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// No description provided for @notificationsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet. When we send an update, it will show up here.'**
  String get notificationsEmpty;

  /// No description provided for @notificationsOpenLink.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get notificationsOpenLink;

  /// No description provided for @notificationsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTooltip;

  /// No description provided for @profileStatScore.
  ///
  /// In en, this message translates to:
  /// **'Score'**
  String get profileStatScore;

  /// No description provided for @profileStatStreak.
  ///
  /// In en, this message translates to:
  /// **'Streak'**
  String get profileStatStreak;

  /// No description provided for @profileStatGames.
  ///
  /// In en, this message translates to:
  /// **'Played'**
  String get profileStatGames;

  /// No description provided for @statsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your stats'**
  String get statsTitle;

  /// No description provided for @profileSectionSubjectMastery.
  ///
  /// In en, this message translates to:
  /// **'Subject Mastery'**
  String get profileSectionSubjectMastery;

  /// No description provided for @profileMasteryCardHead.
  ///
  /// In en, this message translates to:
  /// **'Your skills'**
  String get profileMasteryCardHead;

  /// No description provided for @profileMasteryFullReport.
  ///
  /// In en, this message translates to:
  /// **'Full Report →'**
  String get profileMasteryFullReport;

  /// No description provided for @profileSectionActivity.
  ///
  /// In en, this message translates to:
  /// **'Recent Activity'**
  String get profileSectionActivity;

  /// No description provided for @profileActivityCardHead.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Activity'**
  String get profileActivityCardHead;

  /// No description provided for @profileActivityRow1Title.
  ///
  /// In en, this message translates to:
  /// **'Won Battle vs Sam'**
  String get profileActivityRow1Title;

  /// No description provided for @profileActivityRow1Sub.
  ///
  /// In en, this message translates to:
  /// **'Science Quiz • 2 hrs ago'**
  String get profileActivityRow1Sub;

  /// No description provided for @profileActivityRow1Xp.
  ///
  /// In en, this message translates to:
  /// **'+120 XP'**
  String get profileActivityRow1Xp;

  /// No description provided for @profileActivityRow2Title.
  ///
  /// In en, this message translates to:
  /// **'Speed Challenge'**
  String get profileActivityRow2Title;

  /// No description provided for @profileActivityRow2Sub.
  ///
  /// In en, this message translates to:
  /// **'Maths • Score 9/10 • 4 hrs ago'**
  String get profileActivityRow2Sub;

  /// No description provided for @profileActivityRow2Xp.
  ///
  /// In en, this message translates to:
  /// **'+200 XP'**
  String get profileActivityRow2Xp;

  /// No description provided for @profileActivityRow3Title.
  ///
  /// In en, this message translates to:
  /// **'Quest Completed'**
  String get profileActivityRow3Title;

  /// No description provided for @profileActivityRow3Sub.
  ///
  /// In en, this message translates to:
  /// **'Streak Keeper • 5 hrs ago'**
  String get profileActivityRow3Sub;

  /// No description provided for @profileActivityRow3Xp.
  ///
  /// In en, this message translates to:
  /// **'+200 XP'**
  String get profileActivityRow3Xp;

  /// No description provided for @profileActivityRow4Title.
  ///
  /// In en, this message translates to:
  /// **'Biology Quiz'**
  String get profileActivityRow4Title;

  /// No description provided for @profileActivityRow4Sub.
  ///
  /// In en, this message translates to:
  /// **'Score 8/10 • 7 hrs ago'**
  String get profileActivityRow4Sub;

  /// No description provided for @profileActivityRow4Xp.
  ///
  /// In en, this message translates to:
  /// **'+80 XP'**
  String get profileActivityRow4Xp;

  /// No description provided for @profileActivityEmpty.
  ///
  /// In en, this message translates to:
  /// **'No quizzes yet — play one to see your history here.'**
  String get profileActivityEmpty;

  /// No description provided for @profileActivityQuizFallback.
  ///
  /// In en, this message translates to:
  /// **'Quiz'**
  String get profileActivityQuizFallback;

  /// No description provided for @profileActivityDailyBadge.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get profileActivityDailyBadge;

  /// No description provided for @profileActivityQuizSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{correct}/{total} correct · {when}'**
  String profileActivityQuizSubtitle(int correct, int total, String when);

  /// No description provided for @profileSectionSettingsGalaxy.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get profileSectionSettingsGalaxy;

  /// No description provided for @profileSectionShopAndPremium.
  ///
  /// In en, this message translates to:
  /// **'Shop & Premium'**
  String get profileSectionShopAndPremium;

  /// No description provided for @profileSettingsPreferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get profileSettingsPreferences;

  /// No description provided for @profileSettingsSound.
  ///
  /// In en, this message translates to:
  /// **'Sound Effects'**
  String get profileSettingsSound;

  /// No description provided for @profileSettingsPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get profileSettingsPrivacy;

  /// No description provided for @profileSettingsShare.
  ///
  /// In en, this message translates to:
  /// **'Share App'**
  String get profileSettingsShare;

  /// No description provided for @profileSettingsComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get profileSettingsComingSoon;

  /// No description provided for @profileJoinedApp.
  ///
  /// In en, this message translates to:
  /// **'NebulaQuiz AI'**
  String get profileJoinedApp;

  /// No description provided for @profileJoinedSample.
  ///
  /// In en, this message translates to:
  /// **'Jan 2024'**
  String get profileJoinedSample;

  /// No description provided for @profileJoinedUnknown.
  ///
  /// In en, this message translates to:
  /// **'Recently'**
  String get profileJoinedUnknown;

  /// No description provided for @profileRankUnranked.
  ///
  /// In en, this message translates to:
  /// **'Unranked'**
  String get profileRankUnranked;

  /// No description provided for @profileChangePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get profileChangePhoto;

  /// No description provided for @profileSaved.
  ///
  /// In en, this message translates to:
  /// **'Profile saved'**
  String get profileSaved;

  /// No description provided for @profileSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save profile'**
  String get profileSaveFailed;

  /// No description provided for @avatarUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not upload photo'**
  String get avatarUploadFailed;

  /// No description provided for @profileHandleJoined.
  ///
  /// In en, this message translates to:
  /// **'{handle} • Joined {joined}'**
  String profileHandleJoined(String handle, String joined);

  /// No description provided for @profileTagLevel.
  ///
  /// In en, this message translates to:
  /// **'⚡ Level {n}'**
  String profileTagLevel(int n);

  /// No description provided for @profileTagStreak.
  ///
  /// In en, this message translates to:
  /// **'🔥 {n} Day Streak'**
  String profileTagStreak(int n);

  /// No description provided for @profileTagExpert.
  ///
  /// In en, this message translates to:
  /// **'🧬 Bio Expert'**
  String get profileTagExpert;

  /// No description provided for @profileStatQuizzes.
  ///
  /// In en, this message translates to:
  /// **'Quizzes'**
  String get profileStatQuizzes;

  /// No description provided for @profileStatBadges.
  ///
  /// In en, this message translates to:
  /// **'Badges'**
  String get profileStatBadges;

  /// No description provided for @profileStatGlobalRank.
  ///
  /// In en, this message translates to:
  /// **'Global Rank'**
  String get profileStatGlobalRank;

  /// No description provided for @profileRankPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'—'**
  String get profileRankPlaceholder;

  /// No description provided for @achievementsTitle.
  ///
  /// In en, this message translates to:
  /// **'Achievements'**
  String get achievementsTitle;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logout;

  /// No description provided for @logoutConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Log Out'**
  String get logoutConfirmTitle;

  /// No description provided for @logoutConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out? You will need to sign in again to access your progress.'**
  String get logoutConfirmMessage;

  /// No description provided for @logoutConfirmButton.
  ///
  /// In en, this message translates to:
  /// **'Log Out'**
  String get logoutConfirmButton;

  /// No description provided for @difficultyEasy.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get difficultyEasy;

  /// No description provided for @difficultyMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get difficultyMedium;

  /// No description provided for @difficultyHard.
  ///
  /// In en, this message translates to:
  /// **'Hard'**
  String get difficultyHard;

  /// No description provided for @noCategories.
  ///
  /// In en, this message translates to:
  /// **'No categories yet'**
  String get noCategories;

  /// No description provided for @emptyLeaderboard.
  ///
  /// In en, this message translates to:
  /// **'No entries yet'**
  String get emptyLeaderboard;

  /// No description provided for @networkError.
  ///
  /// In en, this message translates to:
  /// **'No internet connection'**
  String get networkError;

  /// No description provided for @authRequired.
  ///
  /// In en, this message translates to:
  /// **'Please sign in'**
  String get authRequired;

  /// No description provided for @accountRequiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Register for full access'**
  String get accountRequiredTitle;

  /// No description provided for @accountRequiredBody.
  ///
  /// In en, this message translates to:
  /// **'Please create an account (or sign in) to use the leaderboard and profile, and to keep playing unlimited quizzes.'**
  String get accountRequiredBody;

  /// No description provided for @validationEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email'**
  String get validationEmail;

  /// No description provided for @validationPassword.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters'**
  String get validationPassword;

  /// No description provided for @validationPasswordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get validationPasswordMismatch;

  /// No description provided for @validationName.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get validationName;

  /// No description provided for @validationTermsRequired.
  ///
  /// In en, this message translates to:
  /// **'Please accept the Privacy Policy to continue'**
  String get validationTermsRequired;

  /// No description provided for @navBattleLabel.
  ///
  /// In en, this message translates to:
  /// **'Battle'**
  String get navBattleLabel;

  /// No description provided for @galaxyMoreComingBody.
  ///
  /// In en, this message translates to:
  /// **'This area matches the HTML prototype. Hook up APIs and payments when ready.'**
  String get galaxyMoreComingBody;

  /// No description provided for @shopWeekendSale.
  ///
  /// In en, this message translates to:
  /// **'Weekend sale · up to 50% off'**
  String get shopWeekendSale;

  /// No description provided for @shopLivesHeader.
  ///
  /// In en, this message translates to:
  /// **'Lives'**
  String get shopLivesHeader;

  /// No description provided for @shopRefill5Lives.
  ///
  /// In en, this message translates to:
  /// **'Refill 5 lives'**
  String get shopRefill5Lives;

  /// No description provided for @shopRefillPrice.
  ///
  /// In en, this message translates to:
  /// **'20 gems'**
  String get shopRefillPrice;

  /// No description provided for @shopPowerupsHeader.
  ///
  /// In en, this message translates to:
  /// **'Power-ups'**
  String get shopPowerupsHeader;

  /// No description provided for @shopPower5050.
  ///
  /// In en, this message translates to:
  /// **'50/50 lifeline'**
  String get shopPower5050;

  /// No description provided for @shopPower5050Price.
  ///
  /// In en, this message translates to:
  /// **'15 gems'**
  String get shopPower5050Price;

  /// No description provided for @shopPowerFreeze.
  ///
  /// In en, this message translates to:
  /// **'Time freeze'**
  String get shopPowerFreeze;

  /// No description provided for @shopPowerFreezePrice.
  ///
  /// In en, this message translates to:
  /// **'10 gems'**
  String get shopPowerFreezePrice;

  /// No description provided for @shopPowerXp.
  ///
  /// In en, this message translates to:
  /// **'2× XP booster (1 quiz)'**
  String get shopPowerXp;

  /// No description provided for @shopPowerXpPrice.
  ///
  /// In en, this message translates to:
  /// **'30 gems'**
  String get shopPowerXpPrice;

  /// No description provided for @shopPowerShield.
  ///
  /// In en, this message translates to:
  /// **'Streak shield'**
  String get shopPowerShield;

  /// No description provided for @shopPowerShieldPrice.
  ///
  /// In en, this message translates to:
  /// **'25 gems'**
  String get shopPowerShieldPrice;

  /// No description provided for @shopPurchaseSuccess.
  ///
  /// In en, this message translates to:
  /// **'Purchase successful!'**
  String get shopPurchaseSuccess;

  /// No description provided for @shopInsufficientGems.
  ///
  /// In en, this message translates to:
  /// **'Not enough gems. Watch an ad or play more quizzes to earn gems.'**
  String get shopInsufficientGems;

  /// No description provided for @shopOwnedCount.
  ///
  /// In en, this message translates to:
  /// **'Owned: {count}'**
  String shopOwnedCount(int count);

  /// No description provided for @shopGemsBalance.
  ///
  /// In en, this message translates to:
  /// **'Your gems: {gems}'**
  String shopGemsBalance(int gems);

  /// No description provided for @shopSignInRequired.
  ///
  /// In en, this message translates to:
  /// **'Sign in to use the shop'**
  String get shopSignInRequired;

  /// No description provided for @quizXpBoosterActive.
  ///
  /// In en, this message translates to:
  /// **'2× XP booster active for this quiz'**
  String get quizXpBoosterActive;

  /// No description provided for @shopPopularBadge.
  ///
  /// In en, this message translates to:
  /// **'POPULAR'**
  String get shopPopularBadge;

  /// No description provided for @shopGem80.
  ///
  /// In en, this message translates to:
  /// **'80 gems'**
  String get shopGem80;

  /// No description provided for @shopGem500.
  ///
  /// In en, this message translates to:
  /// **'500 gems'**
  String get shopGem500;

  /// No description provided for @shopGem1200.
  ///
  /// In en, this message translates to:
  /// **'1200 gems'**
  String get shopGem1200;

  /// No description provided for @shopPrice49.
  ///
  /// In en, this message translates to:
  /// **'₹49'**
  String get shopPrice49;

  /// No description provided for @shopPrice249.
  ///
  /// In en, this message translates to:
  /// **'₹249'**
  String get shopPrice249;

  /// No description provided for @shopPrice499.
  ///
  /// In en, this message translates to:
  /// **'₹499'**
  String get shopPrice499;

  /// No description provided for @shopBuyWebNote.
  ///
  /// In en, this message translates to:
  /// **'Checkout opens in your browser (Razorpay).'**
  String get shopBuyWebNote;

  /// No description provided for @shopTestModeNote.
  ///
  /// In en, this message translates to:
  /// **'Test mode: tap a pack to grant gems instantly (no real charge).'**
  String get shopTestModeNote;

  /// No description provided for @subSubscribeCta.
  ///
  /// In en, this message translates to:
  /// **'Subscribe'**
  String get subSubscribeCta;

  /// No description provided for @shopGemPacks.
  ///
  /// In en, this message translates to:
  /// **'Gem packs'**
  String get shopGemPacks;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search players, topics, quizzes…'**
  String get searchHint;

  /// No description provided for @searchFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get searchFilterAll;

  /// No description provided for @searchFilterPlayers.
  ///
  /// In en, this message translates to:
  /// **'Players'**
  String get searchFilterPlayers;

  /// No description provided for @searchFilterTopics.
  ///
  /// In en, this message translates to:
  /// **'Topics'**
  String get searchFilterTopics;

  /// No description provided for @searchSectionPlayers.
  ///
  /// In en, this message translates to:
  /// **'Players'**
  String get searchSectionPlayers;

  /// No description provided for @searchSectionTopics.
  ///
  /// In en, this message translates to:
  /// **'Popular topics'**
  String get searchSectionTopics;

  /// No description provided for @searchSectionTrending.
  ///
  /// In en, this message translates to:
  /// **'Trending quizzes'**
  String get searchSectionTrending;

  /// No description provided for @searchDemoMetaSam.
  ///
  /// In en, this message translates to:
  /// **'Lv.9 · 🔥 7-day streak'**
  String get searchDemoMetaSam;

  /// No description provided for @searchDemoMetaRiya.
  ///
  /// In en, this message translates to:
  /// **'Lv.12 · 🔥 12-day streak'**
  String get searchDemoMetaRiya;

  /// No description provided for @searchTrendQuiz1Title.
  ///
  /// In en, this message translates to:
  /// **'Biology sprint'**
  String get searchTrendQuiz1Title;

  /// No description provided for @searchTrendQuiz1Sub.
  ///
  /// In en, this message translates to:
  /// **'1.2k plays today · ★ 4.8'**
  String get searchTrendQuiz1Sub;

  /// No description provided for @searchLoading.
  ///
  /// In en, this message translates to:
  /// **'Searching…'**
  String get searchLoading;

  /// No description provided for @searchEmptyBrowse.
  ///
  /// In en, this message translates to:
  /// **'Browse topics below or search for players by name.'**
  String get searchEmptyBrowse;

  /// No description provided for @searchEmptyQuery.
  ///
  /// In en, this message translates to:
  /// **'No results — try another name or topic.'**
  String get searchEmptyQuery;

  /// No description provided for @searchNoPlayers.
  ///
  /// In en, this message translates to:
  /// **'No players found'**
  String get searchNoPlayers;

  /// No description provided for @searchNoTopics.
  ///
  /// In en, this message translates to:
  /// **'No topics found'**
  String get searchNoTopics;

  /// No description provided for @searchPlayerSubtitleRanked.
  ///
  /// In en, this message translates to:
  /// **'#{rank} · {score} XP · 🔥 {streak} day streak'**
  String searchPlayerSubtitleRanked(int rank, int score, int streak);

  /// No description provided for @searchPlayerSubtitleUnranked.
  ///
  /// In en, this message translates to:
  /// **'{score} XP · 🔥 {streak} day streak'**
  String searchPlayerSubtitleUnranked(int score, int streak);

  /// No description provided for @searchTrendPlaysToday.
  ///
  /// In en, this message translates to:
  /// **'{count} plays today'**
  String searchTrendPlaysToday(int count);

  /// No description provided for @searchTrendPopular.
  ///
  /// In en, this message translates to:
  /// **'Popular topic'**
  String get searchTrendPopular;

  /// No description provided for @friendProfileNotFound.
  ///
  /// In en, this message translates to:
  /// **'Could not load this player'**
  String get friendProfileNotFound;

  /// No description provided for @friendRecentQuizLine.
  ///
  /// In en, this message translates to:
  /// **'{category} · {correct}/{total} correct · {score} XP'**
  String friendRecentQuizLine(
    String category,
    int correct,
    int total,
    int score,
  );

  /// No description provided for @friendStatRank.
  ///
  /// In en, this message translates to:
  /// **'Rank'**
  String get friendStatRank;

  /// No description provided for @friendNoRecentQuiz.
  ///
  /// In en, this message translates to:
  /// **'No quizzes completed yet'**
  String get friendNoRecentQuiz;

  /// No description provided for @friendAddFriendComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Friends list coming in a future update'**
  String get friendAddFriendComingSoon;

  /// No description provided for @friendActionChallenge.
  ///
  /// In en, this message translates to:
  /// **'Battle'**
  String get friendActionChallenge;

  /// No description provided for @friendActionAddFriend.
  ///
  /// In en, this message translates to:
  /// **'Add friend'**
  String get friendActionAddFriend;

  /// No description provided for @friendRecentTitle.
  ///
  /// In en, this message translates to:
  /// **'Recent vs you'**
  String get friendRecentTitle;

  /// No description provided for @friendDemoRecentLine.
  ///
  /// In en, this message translates to:
  /// **'Won Science duel · +120 XP · 2h ago'**
  String get friendDemoRecentLine;

  /// No description provided for @liveBattleYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get liveBattleYou;

  /// No description provided for @liveBattleOpponent.
  ///
  /// In en, this message translates to:
  /// **'Opponent'**
  String get liveBattleOpponent;

  /// No description provided for @liveBattleRoundLine.
  ///
  /// In en, this message translates to:
  /// **'Round {n} of {total} · {subject}'**
  String liveBattleRoundLine(int n, int total, String subject);

  /// No description provided for @liveBattleDemoQuestion.
  ///
  /// In en, this message translates to:
  /// **'Which organelle synthesizes proteins?'**
  String get liveBattleDemoQuestion;

  /// No description provided for @liveBattleDemoSubject.
  ///
  /// In en, this message translates to:
  /// **'Biology'**
  String get liveBattleDemoSubject;

  /// No description provided for @statsPeriodWeek.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get statsPeriodWeek;

  /// No description provided for @statsPeriodMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get statsPeriodMonth;

  /// No description provided for @statsPeriodAll.
  ///
  /// In en, this message translates to:
  /// **'All time'**
  String get statsPeriodAll;

  /// No description provided for @statsQuizzesPlayed.
  ///
  /// In en, this message translates to:
  /// **'Quizzes played'**
  String get statsQuizzesPlayed;

  /// No description provided for @statsAccuracy.
  ///
  /// In en, this message translates to:
  /// **'Accuracy'**
  String get statsAccuracy;

  /// No description provided for @statsAvgTime.
  ///
  /// In en, this message translates to:
  /// **'Avg time / Q'**
  String get statsAvgTime;

  /// No description provided for @statsBattleTitle.
  ///
  /// In en, this message translates to:
  /// **'Battle record'**
  String get statsBattleTitle;

  /// No description provided for @statsWins.
  ///
  /// In en, this message translates to:
  /// **'Wins'**
  String get statsWins;

  /// No description provided for @statsLosses.
  ///
  /// In en, this message translates to:
  /// **'Losses'**
  String get statsLosses;

  /// No description provided for @statsWinRate.
  ///
  /// In en, this message translates to:
  /// **'Win rate'**
  String get statsWinRate;

  /// No description provided for @statsActivity7d.
  ///
  /// In en, this message translates to:
  /// **'Daily activity (7 days)'**
  String get statsActivity7d;

  /// No description provided for @statsActivityDemoNote.
  ///
  /// In en, this message translates to:
  /// **'Sample chart — API will drive real activity.'**
  String get statsActivityDemoNote;

  /// No description provided for @achievementsTotalBadges.
  ///
  /// In en, this message translates to:
  /// **'Total badges'**
  String get achievementsTotalBadges;

  /// No description provided for @achievementsGold.
  ///
  /// In en, this message translates to:
  /// **'Gold'**
  String get achievementsGold;

  /// No description provided for @achievementsSilver.
  ///
  /// In en, this message translates to:
  /// **'Silver'**
  String get achievementsSilver;

  /// No description provided for @achievementsBronze.
  ///
  /// In en, this message translates to:
  /// **'Bronze'**
  String get achievementsBronze;

  /// No description provided for @achievementsLocked.
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get achievementsLocked;

  /// No description provided for @achievementsUnlocked.
  ///
  /// In en, this message translates to:
  /// **'Unlocked'**
  String get achievementsUnlocked;

  /// No description provided for @achievementsInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get achievementsInProgress;

  /// No description provided for @legalTabTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms'**
  String get legalTabTerms;

  /// No description provided for @legalTabPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get legalTabPrivacy;

  /// No description provided for @legalLastUpdated.
  ///
  /// In en, this message translates to:
  /// **'Last updated: April 2026'**
  String get legalLastUpdated;

  /// No description provided for @legalVersionLine.
  ///
  /// In en, this message translates to:
  /// **'Version 1.0'**
  String get legalVersionLine;

  /// No description provided for @legalTermsStub.
  ///
  /// In en, this message translates to:
  /// **'Welcome to NebulaQuiz AI. By using the app you agree to these terms.\n\n1. Eligibility: you must comply with local laws.\n2. Accounts: you are responsible for credentials.\n3. Content: quizzes are for learning; we may update or remove features.\n4. Virtual items: gems and XP have no cash value.\n5. Termination: misuse may lead to suspension.\n\nReplace this text with counsel-approved copy before production.'**
  String get legalTermsStub;

  /// No description provided for @legalPrivacyStub.
  ///
  /// In en, this message translates to:
  /// **'We respect your privacy.\n\n1. Data we collect: account info, usage analytics, device tokens for notifications.\n2. Use: to run the service, improve quality, and comply with law.\n3. Sharing: service providers (e.g. hosting, payments) under contract.\n4. Rights: access, correction, deletion per applicable law (e.g. DPDP).\n\nReplace with your final policy and host URLs for stores.'**
  String get legalPrivacyStub;

  /// No description provided for @faqPasswordQ.
  ///
  /// In en, this message translates to:
  /// **'How do I reset my password?'**
  String get faqPasswordQ;

  /// No description provided for @faqPasswordA.
  ///
  /// In en, this message translates to:
  /// **'Login → Forgot password → enter email → OTP → set a new password.'**
  String get faqPasswordA;

  /// No description provided for @faqLivesQ.
  ///
  /// In en, this message translates to:
  /// **'How do lives work?'**
  String get faqLivesQ;

  /// No description provided for @faqLivesA.
  ///
  /// In en, this message translates to:
  /// **'Hearts are spent when you finish a category quiz (each completion costs one heart while you\'re below max). They refill automatically over time — check Profile for the countdown. Daily challenge and reviewing mistakes don\'t use hearts.'**
  String get faqLivesA;

  /// No description provided for @faqPremiumQ.
  ///
  /// In en, this message translates to:
  /// **'How do Premium and Pro differ?'**
  String get faqPremiumQ;

  /// No description provided for @faqPremiumA.
  ///
  /// In en, this message translates to:
  /// **'Premium unlocks all subjects and higher limits. Pro adds power-user perks — tune copy when plans are final.'**
  String get faqPremiumA;

  /// No description provided for @faqBattleQ.
  ///
  /// In en, this message translates to:
  /// **'How do real-time battles work?'**
  String get faqBattleQ;

  /// No description provided for @faqBattleA.
  ///
  /// In en, this message translates to:
  /// **'Both players get the same questions; the server validates answers and timers for fairness.'**
  String get faqBattleA;

  /// No description provided for @faqDataQ.
  ///
  /// In en, this message translates to:
  /// **'How do I delete my account?'**
  String get faqDataQ;

  /// No description provided for @faqDataA.
  ///
  /// In en, this message translates to:
  /// **'Profile → settings → delete account (when wired) or email support — implement per DPDP checklist.'**
  String get faqDataA;

  /// No description provided for @helpChipAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get helpChipAll;

  /// No description provided for @helpChipAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get helpChipAccount;

  /// No description provided for @helpChipQuiz.
  ///
  /// In en, this message translates to:
  /// **'Quiz'**
  String get helpChipQuiz;

  /// No description provided for @helpChipBattle.
  ///
  /// In en, this message translates to:
  /// **'Battle'**
  String get helpChipBattle;

  /// No description provided for @helpChipPayment.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get helpChipPayment;

  /// No description provided for @editProfileFullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get editProfileFullName;

  /// No description provided for @editProfileUsername.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get editProfileUsername;

  /// No description provided for @editProfileBio.
  ///
  /// In en, this message translates to:
  /// **'Bio'**
  String get editProfileBio;

  /// No description provided for @editProfileExam.
  ///
  /// In en, this message translates to:
  /// **'Target exam'**
  String get editProfileExam;

  /// No description provided for @editProfileState.
  ///
  /// In en, this message translates to:
  /// **'State / UT'**
  String get editProfileState;

  /// No description provided for @editProfileSave.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get editProfileSave;

  /// No description provided for @editProfileSavedDemo.
  ///
  /// In en, this message translates to:
  /// **'Saved locally — API will sync this next.'**
  String get editProfileSavedDemo;

  /// No description provided for @examNeet.
  ///
  /// In en, this message translates to:
  /// **'NEET'**
  String get examNeet;

  /// No description provided for @examJee.
  ///
  /// In en, this message translates to:
  /// **'JEE'**
  String get examJee;

  /// No description provided for @examSsc.
  ///
  /// In en, this message translates to:
  /// **'SSC'**
  String get examSsc;

  /// No description provided for @examUpsc.
  ///
  /// In en, this message translates to:
  /// **'UPSC'**
  String get examUpsc;

  /// No description provided for @examPlacement.
  ///
  /// In en, this message translates to:
  /// **'Placement'**
  String get examPlacement;

  /// No description provided for @examGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get examGeneral;

  /// No description provided for @stateSelectHint.
  ///
  /// In en, this message translates to:
  /// **'Select state'**
  String get stateSelectHint;

  /// No description provided for @subscriptionHeadline.
  ///
  /// In en, this message translates to:
  /// **'Go Premium for unlimited quizzes & battles'**
  String get subscriptionHeadline;

  /// No description provided for @subscriptionWebNote.
  ///
  /// In en, this message translates to:
  /// **'Payment runs on our website with Razorpay; the app will unlock after webhook.'**
  String get subscriptionWebNote;

  /// No description provided for @subPlanPremium.
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get subPlanPremium;

  /// No description provided for @subPlanPro.
  ///
  /// In en, this message translates to:
  /// **'Pro'**
  String get subPlanPro;

  /// No description provided for @subPremiumPrice.
  ///
  /// In en, this message translates to:
  /// **'₹99 / month'**
  String get subPremiumPrice;

  /// No description provided for @subProPrice.
  ///
  /// In en, this message translates to:
  /// **'₹199 / month'**
  String get subProPrice;

  /// No description provided for @subBulletPrem1.
  ///
  /// In en, this message translates to:
  /// **'Unlimited questions (50,000+ AI-generated quizzes)'**
  String get subBulletPrem1;

  /// No description provided for @subBulletPrem2.
  ///
  /// In en, this message translates to:
  /// **'Unlock all subjects & categories'**
  String get subBulletPrem2;

  /// No description provided for @subBulletPrem3.
  ///
  /// In en, this message translates to:
  /// **'Priority placement on global leaderboards'**
  String get subBulletPrem3;

  /// No description provided for @subBulletPrem4.
  ///
  /// In en, this message translates to:
  /// **'Ad-free experience with zero distractions'**
  String get subBulletPrem4;

  /// No description provided for @subBulletPrem5.
  ///
  /// In en, this message translates to:
  /// **'Unlimited daily live battles with friends'**
  String get subBulletPrem5;

  /// No description provided for @subBulletPro1.
  ///
  /// In en, this message translates to:
  /// **'Everything included in Premium plan'**
  String get subBulletPro1;

  /// No description provided for @subBulletPro2.
  ///
  /// In en, this message translates to:
  /// **'2× XP Booster (Level up twice as fast)'**
  String get subBulletPro2;

  /// No description provided for @subBulletPro3.
  ///
  /// In en, this message translates to:
  /// **'Exclusive Pro verified badge on profile'**
  String get subBulletPro3;

  /// No description provided for @subBulletPro4.
  ///
  /// In en, this message translates to:
  /// **'Early access to new game modes & custom themes'**
  String get subBulletPro4;

  /// No description provided for @subBulletPro5.
  ///
  /// In en, this message translates to:
  /// **'Deep performance analytics & mistake reviews'**
  String get subBulletPro5;

  /// No description provided for @shareInviteCopyBody.
  ///
  /// In en, this message translates to:
  /// **'I\'m on NebulaQuiz AI — daily quizzes and live battles. Install the app and let\'s play!'**
  String get shareInviteCopyBody;

  /// No description provided for @shareProfileCopied.
  ///
  /// In en, this message translates to:
  /// **'Invite message copied'**
  String get shareProfileCopied;

  /// No description provided for @rateSelectStars.
  ///
  /// In en, this message translates to:
  /// **'Tap stars'**
  String get rateSelectStars;

  /// No description provided for @shopTitle.
  ///
  /// In en, this message translates to:
  /// **'Gem Shop'**
  String get shopTitle;

  /// No description provided for @searchTitle.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchTitle;

  /// No description provided for @friendProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Player'**
  String get friendProfileTitle;

  /// No description provided for @liveBattleTitle.
  ///
  /// In en, this message translates to:
  /// **'Live Battle'**
  String get liveBattleTitle;

  /// No description provided for @languageTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageTitle;

  /// No description provided for @termsScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get termsScreenTitle;

  /// No description provided for @helpScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Help & FAQ'**
  String get helpScreenTitle;

  /// No description provided for @editProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get editProfileTitle;

  /// No description provided for @subscriptionTitle.
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get subscriptionTitle;

  /// No description provided for @profileSettingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get profileSettingsLanguage;

  /// No description provided for @profileSettingsHelp.
  ///
  /// In en, this message translates to:
  /// **'Help & FAQ'**
  String get profileSettingsHelp;

  /// No description provided for @profileSettingsStats.
  ///
  /// In en, this message translates to:
  /// **'Your stats'**
  String get profileSettingsStats;

  /// No description provided for @profileSettingsShop.
  ///
  /// In en, this message translates to:
  /// **'Gem shop'**
  String get profileSettingsShop;

  /// No description provided for @profileSettingsAchievements.
  ///
  /// In en, this message translates to:
  /// **'Achievements'**
  String get profileSettingsAchievements;

  /// No description provided for @profileSettingsSubscription.
  ///
  /// In en, this message translates to:
  /// **'Premium & plans'**
  String get profileSettingsSubscription;

  /// No description provided for @profileSettingsRateApp.
  ///
  /// In en, this message translates to:
  /// **'Rate the app'**
  String get profileSettingsRateApp;

  /// No description provided for @rateAppTitle.
  ///
  /// In en, this message translates to:
  /// **'Enjoying NebulaQuiz AI?'**
  String get rateAppTitle;

  /// No description provided for @rateAppSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tap a star, then share feedback on the store.'**
  String get rateAppSubtitle;

  /// No description provided for @rateAppButton.
  ///
  /// In en, this message translates to:
  /// **'Rate on Play Store'**
  String get rateAppButton;

  /// No description provided for @rateAppLater.
  ///
  /// In en, this message translates to:
  /// **'Maybe later'**
  String get rateAppLater;

  /// No description provided for @rateAppThanksFeedback.
  ///
  /// In en, this message translates to:
  /// **'Thanks for your feedback!'**
  String get rateAppThanksFeedback;

  /// No description provided for @rateAppStoreUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Could not open the store. Try again from Profile → Rate the app.'**
  String get rateAppStoreUnavailable;

  /// No description provided for @subjectPickTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose subject'**
  String get subjectPickTitle;

  /// No description provided for @subjectPickStart.
  ///
  /// In en, this message translates to:
  /// **'Start quiz'**
  String get subjectPickStart;

  /// No description provided for @battleOpenLiveDemo.
  ///
  /// In en, this message translates to:
  /// **'Open live battle (demo)'**
  String get battleOpenLiveDemo;

  /// No description provided for @profileLanguageSystem.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get profileLanguageSystem;

  /// No description provided for @maintenanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Under maintenance'**
  String get maintenanceTitle;

  /// No description provided for @maintenanceBody.
  ///
  /// In en, this message translates to:
  /// **'NebulaQuiz AI is temporarily unavailable. Please try again in a few minutes.'**
  String get maintenanceBody;

  /// No description provided for @maintenanceRetry.
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get maintenanceRetry;

  /// No description provided for @forceUpdateTitle.
  ///
  /// In en, this message translates to:
  /// **'Update required'**
  String get forceUpdateTitle;

  /// No description provided for @forceUpdateBody.
  ///
  /// In en, this message translates to:
  /// **'A newer version of NebulaQuiz AI is required to continue.'**
  String get forceUpdateBody;

  /// No description provided for @forceUpdateOpenLink.
  ///
  /// In en, this message translates to:
  /// **'Copy update link'**
  String get forceUpdateOpenLink;

  /// No description provided for @forceUpdateLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Update link copied — open it in your browser or Play Store.'**
  String get forceUpdateLinkCopied;

  /// No description provided for @limitOutOfLivesTitle.
  ///
  /// In en, this message translates to:
  /// **'Out of Lives! ❤️'**
  String get limitOutOfLivesTitle;

  /// No description provided for @limitOutOfLivesMessage.
  ///
  /// In en, this message translates to:
  /// **'Practice requires at least 1 heart. Upgrade to Premium for unlimited lives, or refill instantly using gems.'**
  String get limitOutOfLivesMessage;

  /// No description provided for @limitOutOfLivesUpgrade.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Premium 👑'**
  String get limitOutOfLivesUpgrade;

  /// No description provided for @limitOutOfLivesWatchAd.
  ///
  /// In en, this message translates to:
  /// **'Watch Ad for 1 Life 📺'**
  String get limitOutOfLivesWatchAd;

  /// No description provided for @limitOutOfLivesGems.
  ///
  /// In en, this message translates to:
  /// **'Refill Lives (20 Gems) 💎'**
  String get limitOutOfLivesGems;

  /// No description provided for @limitQuestionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily Limit Reached! 🛑'**
  String get limitQuestionsTitle;

  /// No description provided for @limitQuestionsMessage.
  ///
  /// In en, this message translates to:
  /// **'You have completed your daily practice quota of 20 questions. Upgrade to Premium for unlimited questions, or buy a daily boost.'**
  String get limitQuestionsMessage;

  /// No description provided for @limitQuestionsUpgrade.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Premium 👑'**
  String get limitQuestionsUpgrade;

  /// No description provided for @limitQuestionsGems.
  ///
  /// In en, this message translates to:
  /// **'Get +10 Questions (10 Gems) 💎'**
  String get limitQuestionsGems;

  /// No description provided for @limitQuestionsNeedGems.
  ///
  /// In en, this message translates to:
  /// **'Need 10 Gems 💎'**
  String get limitQuestionsNeedGems;

  /// No description provided for @limitBattlesTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily Battle Limit Reached! ⚔️'**
  String get limitBattlesTitle;

  /// No description provided for @limitBattlesMessage.
  ///
  /// In en, this message translates to:
  /// **'You have reached your daily limit of 2 live battles. Upgrade to Premium for unlimited battles, or buy a daily boost.'**
  String get limitBattlesMessage;

  /// No description provided for @limitBattlesUpgrade.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Premium 👑'**
  String get limitBattlesUpgrade;

  /// No description provided for @limitBattlesGems.
  ///
  /// In en, this message translates to:
  /// **'Get +2 Battles (15 Gems) 💎'**
  String get limitBattlesGems;

  /// No description provided for @limitBattlesNeedGems.
  ///
  /// In en, this message translates to:
  /// **'Need 15 Gems 💎'**
  String get limitBattlesNeedGems;

  /// No description provided for @limitGemsRefilled.
  ///
  /// In en, this message translates to:
  /// **'Refill purchase successful!'**
  String get limitGemsRefilled;

  /// No description provided for @limitGemsNotEnough.
  ///
  /// In en, this message translates to:
  /// **'Insufficient gems. Please buy gems from the shop.'**
  String get limitGemsNotEnough;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'hi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'hi':
      return AppLocalizationsHi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
