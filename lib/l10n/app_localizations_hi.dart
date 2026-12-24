// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'NebulaQuiz AI';

  @override
  String get splashTagline => 'बैटल। सीखो। जीतो।';

  @override
  String get loading => 'लोड हो रहा है…';

  @override
  String get claimNow => 'अभी लें';

  @override
  String get livesLeftTitle => 'बची जान';

  @override
  String get livesAllReady => 'सभी दिल तैयार';

  @override
  String get livesRefillPending => 'अगला दिल जल्द भरेगा';

  @override
  String get livesGuestHint => 'दिल और प्रोग्रेस के लिए साइन इन करें';

  @override
  String get homeLivesHonestNote =>
      'दिल रिफिल अभी सर्वर से नहीं जुड़े — नीचे स्ट्रीक और जेम्स लाइव हैं।';

  @override
  String livesNextHeartInMinutes(int minutes) {
    return 'अगला दिल ~$minutes मिनट में';
  }

  @override
  String get profileStatGems => 'जेम्स';

  @override
  String dailyRewardClaimedSnack(int total) {
    return 'दैनिक इनाम मिल गया! अब आपके पास $total जेम्स हैं।';
  }

  @override
  String get dailyRewardAlreadyClaimed =>
      'आज का इनाम आप ले चुके हैं। कल फिर आइए!';

  @override
  String get dailyRewardComeBackTomorrow => 'कल फिर आइए';

  @override
  String get dailyRewardLoginToClaim => 'रोज़ के जेम्स के लिए साइन इन करें';

  @override
  String get dailyRewardTitle => 'दैनिक इनाम';

  @override
  String get homeGalaxySkillProgress => 'स्किल प्रोग्रेस';

  @override
  String get homeGalaxyAchievements => 'अचीवमेंट';

  @override
  String get homeGalaxyBattles => 'दोस्तों की बैटल';

  @override
  String homeGalaxyStreakDays(int count) {
    return '$count दिन!';
  }

  @override
  String get errorGeneric => 'कुछ गलत हो गया';

  @override
  String get retry => 'फिर कोशिश करें';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get ok => 'ठीक है';

  @override
  String get next => 'आगे';

  @override
  String get skip => 'छोड़ें';

  @override
  String get getStarted => 'शुरू करें';

  @override
  String get onboardingTitle1 => 'तेज़ सीखें';

  @override
  String get onboardingBody1 =>
      'रोज़ की छोटी क्विज़—आप जिस भी परीक्षा की तैयारी करें।';

  @override
  String get onboardingTitle2 => 'स्ट्रीक ट्रैक करें';

  @override
  String get onboardingBody2 => 'स्ट्रीक और इनामों से रोज़ की आदत बनाएं।';

  @override
  String get onboardingTitle3 => 'फेयर कॉम्पिटिशन';

  @override
  String get onboardingBody3 => 'लीडरबोर्ड पर चढ़ें और दोस्तों को चुनौती दें।';

  @override
  String get loginTitle => 'वापसी पर स्वागत';

  @override
  String get loginSubtitle => 'जारी रखने के लिए साइन इन करें';

  @override
  String get registerTitle => 'खाता बनाएं';

  @override
  String get registerSubtitle => 'हज़ारों खिलाड़ियों में शामिल हों';

  @override
  String get emailLabel => 'ईमेल';

  @override
  String get passwordLabel => 'पासवर्ड';

  @override
  String get nameLabel => 'नाम';

  @override
  String get loginButton => 'साइन इन';

  @override
  String get registerButton => 'साइन अप';

  @override
  String get noAccount => 'खाता नहीं है?';

  @override
  String get haveAccount => 'पहले से खाता है?';

  @override
  String get onboardingContinue => 'आगे बढ़ें →';

  @override
  String get onboardingLetsGo => 'चलें! 🚀';

  @override
  String get onboardingHtml1Line1 => 'स्मार्ट तरीके से सीखें,';

  @override
  String get onboardingHtml1Accent => 'मेहनत कम';

  @override
  String get onboardingHtml1Body =>
      'व्यक्तिगत क्विज़ जो आपकी कमज़ोर जगहों पर ध्यान देती हैं। AI लर्निंग पाथ के साथ हर दिन बेहतर बनें।';

  @override
  String get onboardingHtml2Line1 => 'दोस्तों से';

  @override
  String get onboardingHtml2Accent => 'लाइव बैटल';

  @override
  String get onboardingHtml2Body =>
      'दोस्तों या रैंडम खिलाड़ियों को लाइव 1v1 क्विज़ में चुनौती दें। XP जीतें, लीडरबोर्ड पर चढ़ें।';

  @override
  String get onboardingHtml3Line1 => 'इनाम कमाएँ,';

  @override
  String get onboardingHtml3Accent => 'टॉप तक पहुँचें';

  @override
  String get onboardingHtml3Body =>
      'डेली क्वेस्ट, स्ट्रीक बोनस, बैज। हर क्विज़ आपको जीत के करीब लाती है। तैयार हैं?';

  @override
  String get studyGoalTitle => 'आप किस परीक्षा की तैयारी कर रहे हैं?';

  @override
  String get studyGoalSubtitle =>
      'वह परीक्षा चुनें जिसकी आप तैयारी कर रहे हैं—होम पर विषय, लाइव बैटल और लीडरबोर्ड आपके लक्ष्य के अनुसार रहेंगे। नए लक्ष्य जोड़ते रहेंगे; प्रोफ़ाइल से कभी बदल सकते हैं।';

  @override
  String get studyGoalContinue => 'आगे बढ़ें';

  @override
  String get registerHtmlTargetExam => 'लक्ष्य परीक्षा';

  @override
  String get loginHtmlWelcomePrefix => 'स्वागत है ';

  @override
  String get loginHtmlBrand => 'NebulaQuiz';

  @override
  String get loginHtmlSubtitle => 'अपनी यात्रा जारी रखने के लिए साइन इन करें';

  @override
  String get loginHtmlEmailHint => 'ईमेल पता';

  @override
  String get loginHtmlPasswordHint => 'पासवर्ड';

  @override
  String get loginHtmlForgot => 'पासवर्ड भूल गए?';

  @override
  String get loginHtmlSignIn => '🚀 साइन इन';

  @override
  String get loginHtmlOrDivider => 'या इससे जारी रखें';

  @override
  String get loginHtmlGoogle => '🌐 Google से जारी रखें';

  @override
  String get loginHtmlApple => '🍎 Apple से जारी रखें';

  @override
  String get loginHtmlSignupPrompt => 'खाता नहीं है? ';

  @override
  String get loginHtmlSignupLink => 'मुफ़्त साइन अप';

  @override
  String get registerHtmlTopTitle => 'खाता बनाएं';

  @override
  String get registerHtmlJoinPrefix => 'शामिल हों ';

  @override
  String get registerHtmlBrand => 'NebulaQuiz';

  @override
  String get registerHtmlSub => 'हमेशा मुफ़्त। कार्ड की ज़रूरत नहीं।';

  @override
  String get registerHtmlFirstName => 'पहला नाम';

  @override
  String get registerHtmlLastName => 'अंतिम नाम';

  @override
  String get registerHtmlMobile => 'मोबाइल नंबर';

  @override
  String get registerHtmlCreatePassword => 'पासवर्ड बनाएं';

  @override
  String get registerHtmlConfirmPassword => 'पासवर्ड की पुष्टि';

  @override
  String get registerHtmlCreateAccount => '🚀 खाता बनाएं';

  @override
  String get registerHtmlOrDivider => 'या इससे साइन अप';

  @override
  String get registerHtmlGoogle => '🌐 Google';

  @override
  String get registerHtmlApple => '🍎 Apple';

  @override
  String get registerHtmlAlreadyPrefix => 'पहले से खाता है? ';

  @override
  String get registerHtmlSignInLink => 'साइन इन';

  @override
  String get termsAgreePrefix => 'मैं ';

  @override
  String get termsTos => '';

  @override
  String get termsMiddle => '';

  @override
  String get termsPrivacy => 'गोपनीयता नीति से सहमत हूँ';

  @override
  String get forgotHtmlTitle => 'पासवर्ड भूल गए';

  @override
  String get forgotHtmlStep1Title => 'अपना ईमेल डालें';

  @override
  String get forgotHtmlStep1Sub => 'पासवर्ड रीसेट के लिए हम एक कोड भेजेंगे';

  @override
  String get forgotHtmlSendOtp => '📨 OTP भेजें';

  @override
  String get forgotHtmlStep2Title => 'OTP डालें';

  @override
  String get forgotHtmlStep2Sub => 'हमने आपके ईमेल पर 4 अंकों का कोड भेजा है';

  @override
  String get forgotHtmlResendPrefix => 'नहीं मिला? ';

  @override
  String get forgotHtmlResendLink => 'OTP दोबारा भेजें';

  @override
  String get forgotHtmlVerifyOtp => '✅ OTP सत्यापित करें';

  @override
  String get forgotHtmlStep3Title => 'नया पासवर्ड';

  @override
  String get forgotHtmlStep3Sub => 'मज़बूत नया पासवर्ड बनाएं';

  @override
  String get forgotHtmlResetPassword => '🔄 पासवर्ड रीसेट';

  @override
  String get forgotHtmlSuccessTitle => 'पासवर्ड रीसेट!';

  @override
  String get forgotHtmlSuccessSub => 'आपका पासवर्ड सफलतापूर्वक अपडेट हो गया';

  @override
  String get forgotHtmlBackToLogin => '🚀 लॉगिन पर वापस';

  @override
  String get homeTitle => 'होम';

  @override
  String get greetingMorning => 'सुप्रभात';

  @override
  String get greetingAfternoon => 'नमस्कार';

  @override
  String get greetingEvening => 'शुभ संध्या';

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
      'आपके अध्ययन लक्ष्य से विषय, बैटल और रैंक तय होते हैं। श्रेणी चुनें और XP बढ़ाते रहें।';

  @override
  String get homeSectionToday => 'आज';

  @override
  String get homeSectionTogether => 'साथ में खेलें';

  @override
  String get homeSectionImprove => 'बेहतर बनें';

  @override
  String homeHeroCategoriesCount(int count) {
    return '$count श्रेणियाँ';
  }

  @override
  String get homePracticeFocusSeeAll => 'प्रोफ़ाइल में सब देखें';

  @override
  String get categoriesTitle => 'श्रेणियाँ';

  @override
  String get dailyChallenge => 'डेली चैलेंज';

  @override
  String get dailyChallengeSubtitle => 'कल के स्कोर को पीछे छोड़ें';

  @override
  String get dailyChallengeTimeLeftLabel => 'समय बाकी';

  @override
  String get dailyChallengeComeBackTomorrow => 'कल फिर आएं';

  @override
  String get leaderboardHomeGuestHint =>
      'लीडरबोर्ड पर देखने के लिए साइन इन करें।';

  @override
  String get leaderboardHomeEmpty => 'लीडरबोर्ड पर आने के लिए क्विज़ खेलें।';

  @override
  String get streakLabel => 'दिन की स्ट्रीक';

  @override
  String get playTipTitle => 'छोटी सलाह';

  @override
  String get playTip1 =>
      'अलग-अलग कैटेगरी मिलाएँ — एक ही टॉपिक से ज़्यादा फायदा विविधता से मिलता है।';

  @override
  String get playTip2 =>
      'गलत जवाब भी सीख हैं। जब समझ आए तो एक्सप्लेनेशन ज़रूर पढ़ें।';

  @override
  String get playTip3 =>
      'रोज़ थोड़ा समय बेहतर है कभी-कभी घंटों पढ़ने से। स्ट्रीक रोज़ आने की इनाम है।';

  @override
  String get playTip4 =>
      'टैप से पहले साफ़ गलत विकल्प हटाएँ — फोकस से स्पीड आती है।';

  @override
  String get playTip5 =>
      'पहले डेली चैलेंज आज़माएँ; सबको एक ही सेट मिलता है — फेयर मुकाबला।';

  @override
  String get startQuiz => 'क्विज़ शुरू करें';

  @override
  String questionCountLabel(int count) {
    return '$count सवाल';
  }

  @override
  String get leaderboardTab => 'लीडरबोर्ड';

  @override
  String get profileTab => 'प्रोफ़ाइल';

  @override
  String get quizTitle => 'क्विज़';

  @override
  String get dailyQuizTitle => 'डेली चैलेंज';

  @override
  String get explanationSheetTitle => 'यह जवाब क्यों?';

  @override
  String get explanationSheetBadge => 'AI समझ';

  @override
  String get gotIt => 'समझ गया';

  @override
  String get dailyCompleteTitle => 'आज आप खेल चुके हैं';

  @override
  String get dailyCompleteBody => 'कल नया डेली चैलेंज के लिए वापस आएं।';

  @override
  String get dailySignInTitle => 'डेली चैलेंज';

  @override
  String get dailySignInBody =>
      'डेली चैलेंज और स्ट्रीक के लिए साइन इन करें या खाता बनाएं।';

  @override
  String questionProgress(int current, int total) {
    return 'सवाल $current / $total';
  }

  @override
  String timeLeft(int seconds) {
    return '$seconds सेकंड बाकी';
  }

  @override
  String get nextQuestion => 'अगला';

  @override
  String get finishQuiz => 'समाप्त';

  @override
  String get resultTitle => 'नतीजे';

  @override
  String get yourScore => 'आपका स्कोर';

  @override
  String correctAnswers(int count) {
    return 'सही: $count';
  }

  @override
  String get backToHome => 'होम पर वापस';

  @override
  String get playAgain => 'फिर खेलें';

  @override
  String get rewardedAdButton => 'ऐड देखें — जेम्स पाएँ';

  @override
  String get rewardedAdThanks => 'NebulaQuiz AI को सपोर्ट करने के लिए धन्यवाद!';

  @override
  String rewardedAdGemsGranted(int gems) {
    return '+$gems जेम्स आपके बैलेंस में जोड़े गए';
  }

  @override
  String get rewardedAdLimitReached =>
      'आज की ऐड रिवॉर्ड सीमा पूरी। कल फिर कोशिश करें।';

  @override
  String get shopWatchAdForGems => 'बोनस जेम्स के लिए छोटी ऐड देखें';

  @override
  String get shopGemPacksComingSoon => 'प्ले स्टोर जेम पैक — अगले अपडेट में।';

  @override
  String get questsClaimToast => 'इनाम मिल गया!';

  @override
  String get resultBadgePerfect => 'शानदार — पूरे अंक!';

  @override
  String get resultBadgeGreat => 'बहुत अच्छा!';

  @override
  String get resultBadgeGood => 'अच्छी कोशिश!';

  @override
  String get resultBadgeKeepGoing => 'जारी रखें — अभ्यास से सब होगा';

  @override
  String get resultReviewTitle => 'जवाब देखें';

  @override
  String get resultReviewSkipped => 'छोड़ा / समय समाप्त';

  @override
  String get resultReviewYourPick => 'आपकी पसंद';

  @override
  String get resultReviewCorrectAnswer => 'सही जवाब';

  @override
  String get resultReviewShowWhy => 'क्यों?';

  @override
  String get leaderboardTitle => 'लीडरबोर्ड';

  @override
  String get leaderboardRankingsGradientWord => 'रैंकिंग';

  @override
  String get leaderboardSeasonChip => '🌙 सीज़न 4';

  @override
  String get leaderboardTabGlobal => 'ग्लोबल';

  @override
  String get leaderboardTabFriends => 'दोस्त';

  @override
  String get leaderboardTabSchool => 'स्कूल';

  @override
  String get leaderboardTabWeekly => 'साप्ताहिक';

  @override
  String get leaderboardTabMonthly => 'मासिक';

  @override
  String get leaderboardTop3Title => '🏅 टॉप 3 चैंपियन';

  @override
  String leaderboardRankPosGlobal(int rank) {
    return '📍 वैश्विक रैंक #$rank';
  }

  @override
  String get leaderboardRankChangePlaceholder => '▲ आज +2';

  @override
  String get leaderboardStatTotalXp => 'कुल XP';

  @override
  String get leaderboardStatLevel => 'लेवल';

  @override
  String get leaderboardStatStreak => 'स्ट्रीक';

  @override
  String get leaderboardStatBadges => 'बैज';

  @override
  String leaderboardNextRankLine(int rank, String name) {
    return '🎯 अगला: रैंक #$rank ($name)';
  }

  @override
  String leaderboardXpToGo(String xp) {
    return '$xp XP बाकी';
  }

  @override
  String get leaderboardTopRankMessage =>
      'आप इस बोर्ड पर सबसे ऊपर हैं — बनाए रखें!';

  @override
  String get leaderboardYouSuffix => '(आप)';

  @override
  String leaderboardLvShort(int level) {
    return '⚡ LV.$level';
  }

  @override
  String leaderboardStreakDays(int days) {
    return '🔥 $days दिन';
  }

  @override
  String get leaderboardYouTag => 'YOU';

  @override
  String get leaderboardMetaTodayPlaceholder => '—';

  @override
  String get questsNavLabel => 'क्वेस्ट';

  @override
  String get questsTitle => 'क्वेस्ट';

  @override
  String get questsHeroSubtitle => 'XP और इनाम पाने के लिए क्वेस्ट पूरे करें।';

  @override
  String questsDoneTodayRatio(int done, int total) {
    return '$done/$total';
  }

  @override
  String get questsDoneTodayLabel => 'आज पूरे';

  @override
  String get questsStatCompleted => 'पूरे हुए';

  @override
  String get questsStatXpEarned => 'XP कमाया';

  @override
  String get questsStatActive => 'सक्रिय';

  @override
  String get questsStatGems => 'जीते गए जेम';

  @override
  String get questsTabDaily => '🔥 दैनिक';

  @override
  String get questsTabWeekly => '⚡ साप्ताहिक';

  @override
  String get questsTabSpecial => '🏆 खास';

  @override
  String get questsTabCompleted => '✅ पूरे';

  @override
  String get questsClaimReward => '🎁 इनाम लें';

  @override
  String get questsBattleComingSoon => 'बैटल जल्द आ रहा है।';

  @override
  String get questCardBrainTitle => 'ब्रेन वॉरियर';

  @override
  String get questCardBrainDesc => 'लगातार 15 सवाल बिना गलती के सही करें';

  @override
  String get questCardSpeedTitle => 'स्पीड डेमन';

  @override
  String get questCardSpeedDesc =>
      '60 सेकंड में क्विज़ पूरा करें, 80% सटीकता के साथ';

  @override
  String get questCardStreakTitle => 'स्ट्रीक कीपर';

  @override
  String get questCardStreakDesc => 'लगातार 7 दिन डेली लॉगिन स्ट्रीक बनाए रखें';

  @override
  String get questCardChampionTitle => 'गैलेक्सी चैंपियन';

  @override
  String get questCardChampionDesc =>
      'लीडरबोर्ड पर टॉप 3 में रहें और आज 3 बैटल जीतें';

  @override
  String get questCardLegendary => '🌟 लीजेंडरी';

  @override
  String get questCardBattleTitle => 'बैटल मास्टर';

  @override
  String get questCardBattleDesc =>
      'ऊँची रैंक वाले खिलाड़ियों के खिलाफ लगातार 5 बैटल जीतें';

  @override
  String questCardTimeLeft(int hours) {
    return '⏱ $hours घं. बाकी';
  }

  @override
  String get questCardDone => '✅ हो गया!';

  @override
  String questCardProgress(int current, int total) {
    return 'प्रगति: $current/$total';
  }

  @override
  String get questsTabEmpty => 'इस टैब में अभी कोई क्वेस्ट नहीं।';

  @override
  String get battleArenaTitle => 'बैटल अरीना';

  @override
  String get battleArenaSubtitle =>
      'दोस्तों को चुनौती दें या रैंडम प्रतिद्वंद्वी ढूँढें।';

  @override
  String battleOnlinePulse(int count) {
    return 'अभी $count खिलाड़ी ऑनलाइन';
  }

  @override
  String get battleSelectModeLabel => 'मोड चुनें';

  @override
  String get battleChooseSubject => 'विषय चुनें';

  @override
  String get battleSubjectRandom => '🎲 रैंडम';

  @override
  String get battleWagerTitle => '⚡ दाँव (XP)';

  @override
  String get battleStakeSafe => 'सुरक्षित';

  @override
  String get battleStakeNormal => 'सामान्य';

  @override
  String get battleStakeHigh => 'ऊँचा';

  @override
  String get battleStakeAllIn => '🔥 ऑल-इन';

  @override
  String get battleFriendsTitle => '👥 दोस्त को चुनौती';

  @override
  String get battleChallenge => 'चुनौती';

  @override
  String get battleOffline => 'ऑफ़लाइन';

  @override
  String get battleFriendOfflineMeta => '👤 ऑफ़लाइन • 1 घं. पहले';

  @override
  String get battleInviteFriendCta => 'फ्रेंड क्विज़ (इनवाइट / जॉइन)';

  @override
  String get battleFindMatch => '⚔️ मैच ढूँढें';

  @override
  String get battleFindingTitle => 'प्रतिद्वंद्वी ढूँढ रहे हैं…';

  @override
  String battleFindingSub(int count) {
    return '$count ऑनलाइन खिलाड़ियों में खोज';
  }

  @override
  String get battleCancel => 'रद्द करें';

  @override
  String get battleMatchDemoToast => 'डेमो: लाइव मैचमेकिंग अभी कनेक्ट नहीं है।';

  @override
  String get battleCategoriesLoading => 'श्रेणियाँ लोड हो रही हैं…';

  @override
  String get battleModeQuickTitle => 'क्विक बैटल';

  @override
  String get battleModeQuickDesc => '5 सवाल, प्रति सवाल 30 सेकंड';

  @override
  String get battleModeClassicTitle => 'क्लासिक';

  @override
  String get battleModeClassicDesc => '10 सवाल, प्रति सवाल 45 सेकंड';

  @override
  String get battleModeRankedTitle => 'रैंक्ड';

  @override
  String get battleModeRankedDesc => '15 सवाल, रैंक्ड मैच';

  @override
  String get battleModeSuddenTitle => 'सडन डेथ';

  @override
  String get battleModeSuddenDesc => 'एक गलत = खेल खत्म!';

  @override
  String get battleSignInForLive => 'लाइव बैटल के लिए साइन इन करें।';

  @override
  String get battleRewardsSectionTitle => 'इस मैच का XP';

  @override
  String battleXpEarnUpTo(int max, int per) {
    return 'अधिकतम $max XP ($per XP प्रति सही जवाब)।';
  }

  @override
  String battleModeXpUpTo(int max) {
    return 'अधिकतम $max XP';
  }

  @override
  String get battleFriendInviteBlurb =>
      'कोड से दोस्त को बुलाएँ या उनके कोड से जॉइन करें — एक ही क्विज़, दोनों के स्कोर।';

  @override
  String get battleLiveEmptyHint =>
      'बैटल अरीना खोलें और लाइव ड्यूल के लिए मैच ढूँढें पर टैप करें।';

  @override
  String get battleResultYouWon => 'आप जीते!';

  @override
  String get battleResultYouLost => 'आप हारे';

  @override
  String get battleResultDraw => 'बराबरी';

  @override
  String battleXpEarnedLine(int xp) {
    return 'XP मिला: $xp';
  }

  @override
  String get battleOpponentLeftSuffix => ' · प्रतिद्वंदी चला गया';

  @override
  String get youLabel => 'आप';

  @override
  String get rankLabel => 'रैंक';

  @override
  String get profileTitle => 'प्रोफ़ाइल';

  @override
  String get profileNudgeTitle => 'आपकी प्रोफ़ाइल';

  @override
  String get profileNudgeBody =>
      'डिफ़ॉल्ट नाम दिख रहा है। प्रोफ़ाइल खोलें और नाम बदलने के लिए नाम के पास एडिट पर टैप करें।';

  @override
  String get profileNudgeCta => 'प्रोफ़ाइल खोलें';

  @override
  String get profileEditNameTitle => 'डिस्प्ले नाम बदलें';

  @override
  String get profileSaveName => 'सेव करें';

  @override
  String get profileNameUpdated => 'नाम अपडेट हो गया';

  @override
  String get profilePracticeFocusTitle => 'अभ्यास फोकस';

  @override
  String get profilePracticeFocusSubtitle =>
      'जहाँ सटीकता सबसे कम है — अगली क्विज़ के लिए अच्छे टॉपिक।';

  @override
  String get profilePracticeFocusEmpty =>
      'व्यक्तिगत फोकस देखने के लिए कुछ और क्विज़ खेलें।';

  @override
  String get profilePracticeFocusTapHint =>
      'किसी पंक्ति पर टैप करके उस श्रेणी में क्विज़ शुरू करें।';

  @override
  String get friendQuizTitle => 'दोस्तों के साथ क्विज़';

  @override
  String get friendQuizHomeSubtitle => 'एक जैसे सवाल — स्कोर बाद में मिलाएँ';

  @override
  String get friendQuizSheetCreate => 'बनाएँ';

  @override
  String get friendQuizSheetJoin => 'कोड से जुड़ें';

  @override
  String get friendQuizSelectCategory => 'श्रेणी';

  @override
  String get friendQuizInviteCode => 'इनवाइट कोड';

  @override
  String get friendQuizCodeHint => '8 अक्षरों का कोड डालें';

  @override
  String get friendQuizStartPlay => 'क्विज़ शुरू करें';

  @override
  String get friendQuizJoinPlay => 'जुड़ें और खेलें';

  @override
  String get friendQuizCreating => 'बन रहा है…';

  @override
  String get friendQuizJoining => 'जुड़ रहा है…';

  @override
  String get friendQuizAlreadySubmitted => 'आप पहले ही जमा कर चुके हैं।';

  @override
  String get friendQuizResultTitle => 'फ्रेंड चैलेंज';

  @override
  String get friendQuizWaitingOpponent => 'दोस्त के खत्म करने का इंतज़ार…';

  @override
  String get friendQuizTie => 'बराबरी!';

  @override
  String get friendQuizYouWon => 'आपका स्कोर ज़्यादा!';

  @override
  String get friendQuizTheyWon => 'इस बार दोस्त का स्कोर ज़्यादा।';

  @override
  String friendQuizTheirScore(String score) {
    return 'उनका स्कोर: $score';
  }

  @override
  String get mistakesPracticeTitle => 'गलतियाँ सुधारें';

  @override
  String mistakesPracticeSubtitle(int count) {
    return 'जो $count सवाल छूटे, उन्हें दोबारा देखें';
  }

  @override
  String get profilePracticeFocusUnknownCategory => 'श्रेणी';

  @override
  String profilePracticeFocusAccuracy(String accuracy) {
    return '$accuracy% सही';
  }

  @override
  String get validationProfileNameLength => 'कम से कम 2 अक्षर लिखें';

  @override
  String get dailyReminderSettingTitle => 'दैनिक क्विज़ रिमाइंडर';

  @override
  String get dailyReminderSettingSubtitle =>
      'लगभग 9 बजे (स्थानीय समय) — स्ट्रीक बनाए रखें';

  @override
  String get dailyReminderNotificationTitle => 'NebulaQuiz AI — दैनिक क्विज़';

  @override
  String get dailyReminderNotificationBody =>
      'ऐप खोलें और अपनी स्ट्रीक जारी रखें!';

  @override
  String get fcmOpenAction => 'खोलें';

  @override
  String get notificationsTitle => 'सूचनाएँ';

  @override
  String get notificationsEmpty =>
      'अभी कोई सूचना नहीं। जब हम अपडेट भेजेंगे, वह यहाँ दिखेगी।';

  @override
  String get notificationsOpenLink => 'खोलें';

  @override
  String get notificationsTooltip => 'सूचनाएँ';

  @override
  String get profileStatScore => 'स्कोर';

  @override
  String get profileStatStreak => 'स्ट्रीक';

  @override
  String get profileStatGames => 'खेले गए';

  @override
  String get statsTitle => 'आपके आँकड़े';

  @override
  String get profileSectionSubjectMastery => 'विषय में महारत';

  @override
  String get profileMasteryCardHead => 'आपके स्किल';

  @override
  String get profileMasteryFullReport => 'पूरी रिपोर्ट →';

  @override
  String get profileSectionActivity => 'हाल की गतिविधि';

  @override
  String get profileActivityCardHead => 'आज की गतिविधि';

  @override
  String get profileActivityRow1Title => 'सैम के खिलाफ बैटल जीता';

  @override
  String get profileActivityRow1Sub => 'साइंस क्विज़ • 2 घंटे पहले';

  @override
  String get profileActivityRow1Xp => '+120 XP';

  @override
  String get profileActivityRow2Title => 'स्पीड चैलेंज';

  @override
  String get profileActivityRow2Sub => 'गणित • स्कोर 9/10 • 4 घंटे पहले';

  @override
  String get profileActivityRow2Xp => '+200 XP';

  @override
  String get profileActivityRow3Title => 'क्वेस्ट पूरा';

  @override
  String get profileActivityRow3Sub => 'स्ट्रीक कीपर • 5 घंटे पहले';

  @override
  String get profileActivityRow3Xp => '+200 XP';

  @override
  String get profileActivityRow4Title => 'जीव विज्ञान क्विज़';

  @override
  String get profileActivityRow4Sub => 'स्कोर 8/10 • 7 घंटे पहले';

  @override
  String get profileActivityRow4Xp => '+80 XP';

  @override
  String get profileActivityEmpty =>
      'अभी कोई क्विज़ नहीं — खेलें तो यहाँ इतिहास दिखेगा।';

  @override
  String get profileActivityQuizFallback => 'क्विज़';

  @override
  String get profileActivityDailyBadge => 'डेली';

  @override
  String profileActivityQuizSubtitle(int correct, int total, String when) {
    return '$correct/$total सही · $when';
  }

  @override
  String get profileSectionSettingsGalaxy => 'सेटिंग्स';

  @override
  String get profileSectionShopAndPremium => 'शॉप और प्रीमियम';

  @override
  String get profileSettingsPreferences => 'प्राथमिकताएँ';

  @override
  String get profileSettingsSound => 'ध्वनि प्रभाव';

  @override
  String get profileSettingsPrivacy => 'गोपनीयता नीति';

  @override
  String get profileSettingsShare => 'ऐप शेयर करें';

  @override
  String get profileSettingsComingSoon => 'जल्द आ रहा है';

  @override
  String get profileJoinedApp => 'NebulaQuiz AI';

  @override
  String get profileJoinedSample => 'जन 2024';

  @override
  String get profileJoinedUnknown => 'हाल ही में';

  @override
  String get profileRankUnranked => 'अनरैंक्ड';

  @override
  String get profileChangePhoto => 'फ़ोटो बदलें';

  @override
  String get profileSaved => 'प्रोफ़ाइल सेव हो गई';

  @override
  String get profileSaveFailed => 'सेव नहीं हो सका';

  @override
  String get avatarUploadFailed => 'फ़ोटो अपलोड नहीं हो सका';

  @override
  String profileHandleJoined(String handle, String joined) {
    return '$handle • शामिल $joined';
  }

  @override
  String profileTagLevel(int n) {
    return '⚡ लेवल $n';
  }

  @override
  String profileTagStreak(int n) {
    return '🔥 $n दिन की स्ट्रीक';
  }

  @override
  String get profileTagExpert => '🧬 जैव विशेषज्ञ';

  @override
  String get profileStatQuizzes => 'क्विज़';

  @override
  String get profileStatBadges => 'बैज';

  @override
  String get profileStatGlobalRank => 'वैश्विक रैंक';

  @override
  String get profileRankPlaceholder => '—';

  @override
  String get achievementsTitle => 'उपलब्धियाँ';

  @override
  String get logout => 'लॉग आउट';

  @override
  String get logoutConfirmTitle => 'लॉग आउट करें';

  @override
  String get logoutConfirmMessage =>
      'क्या आप लॉग आउट करना चाहते हैं? अपनी प्रगति को एक्सेस करने के लिए आपको फिर से साइन इन करना होगा।';

  @override
  String get logoutConfirmButton => 'लॉग आउट';

  @override
  String get difficultyEasy => 'आसान';

  @override
  String get difficultyMedium => 'मध्यम';

  @override
  String get difficultyHard => 'कठिन';

  @override
  String get noCategories => 'अभी कोई श्रेणी नहीं';

  @override
  String get emptyLeaderboard => 'अभी कोई प्रविष्टि नहीं';

  @override
  String get networkError => 'इंटरनेट कनेक्शन नहीं';

  @override
  String get authRequired => 'कृपया साइन इन करें';

  @override
  String get accountRequiredTitle => 'पूरी ऐप के लिए रजिस्टर करें';

  @override
  String get accountRequiredBody =>
      'लीडरबोर्ड और प्रोफ़ाइल के लिए, और बिना सीमा क्विज़ खेलने के लिए कृपया खाता बनाएं या साइन इन करें।';

  @override
  String get validationEmail => 'वैध ईमेल दर्ज करें';

  @override
  String get validationPassword => 'पासवर्ड कम से कम 6 अक्षर';

  @override
  String get validationPasswordMismatch => 'पासवर्ड मेल नहीं खाते';

  @override
  String get validationName => 'अपना नाम दर्ज करें';

  @override
  String get validationTermsRequired =>
      'जारी रखने के लिए गोपनीयता नीति स्वीकार करें';

  @override
  String get navBattleLabel => 'बैटल';

  @override
  String get galaxyMoreComingBody =>
      'यह हिस्सा HTML प्रोटotype जैसा है। APIs और भुगतान बाद में जोड़ें।';

  @override
  String get shopWeekendSale => 'वीकेंड सेल · 50% तक छूट';

  @override
  String get shopLivesHeader => 'लाइव्स';

  @override
  String get shopRefill5Lives => '5 लाइव्स रिफिल';

  @override
  String get shopRefillPrice => '20 जेम्स';

  @override
  String get shopPowerupsHeader => 'पावर-अप';

  @override
  String get shopPower5050 => '50/50 लाइफलाइन';

  @override
  String get shopPower5050Price => '15 जेम्स';

  @override
  String get shopPowerFreeze => 'टाइम फ्रीज़';

  @override
  String get shopPowerFreezePrice => '10 जेम्स';

  @override
  String get shopPowerXp => '2× XP बूस्टर (1 क्विज़)';

  @override
  String get shopPowerXpPrice => '30 जेम्स';

  @override
  String get shopPowerShield => 'स्ट्रीक शील्ड';

  @override
  String get shopPowerShieldPrice => '25 जेम्स';

  @override
  String get shopPurchaseSuccess => 'खरीदारी सफल!';

  @override
  String get shopInsufficientGems =>
      'जेम्स कम हैं। विज्ञापन देखें या और क्विज़ खेलकर जेम्स कमाएँ।';

  @override
  String shopOwnedCount(int count) {
    return 'मौजूद: $count';
  }

  @override
  String shopGemsBalance(int gems) {
    return 'आपके जेम्स: $gems';
  }

  @override
  String get shopSignInRequired => 'शॉप के लिए साइन इन करें';

  @override
  String get quizXpBoosterActive => 'इस क्विज़ के लिए 2× XP बूस्टर सक्रिय';

  @override
  String get shopPopularBadge => 'लोकप्रिय';

  @override
  String get shopGem80 => '80 जेम्स';

  @override
  String get shopGem500 => '500 जेम्स';

  @override
  String get shopGem1200 => '1200 जेम्स';

  @override
  String get shopPrice49 => '₹49';

  @override
  String get shopPrice249 => '₹249';

  @override
  String get shopPrice499 => '₹499';

  @override
  String get shopBuyWebNote => 'चेकआउट ब्राउज़र में खुलेगा (Razorpay)।';

  @override
  String get shopTestModeNote =>
      'टेस्ट मोड: पैक टैप करने पर तुरंत जेम मिलेंगे (कोई चार्ज नहीं)।';

  @override
  String get subSubscribeCta => 'सब्सक्राइब करें';

  @override
  String get shopGemPacks => 'जेम पैक';

  @override
  String get searchHint => 'खिलाड़ी, विषय, क्विज़ खोजें…';

  @override
  String get searchFilterAll => 'सभी';

  @override
  String get searchFilterPlayers => 'खिलाड़ी';

  @override
  String get searchFilterTopics => 'विषय';

  @override
  String get searchSectionPlayers => 'खिलाड़ी';

  @override
  String get searchSectionTopics => 'लोकप्रिय विषय';

  @override
  String get searchSectionTrending => 'ट्रेंडिंग क्विज़';

  @override
  String get searchDemoMetaSam => 'Lv.9 · 🔥 7 दिन की स्ट्रीक';

  @override
  String get searchDemoMetaRiya => 'Lv.12 · 🔥 12 दिन की स्ट्रीक';

  @override
  String get searchTrendQuiz1Title => 'जीव विज्ञान स्प्रिंट';

  @override
  String get searchTrendQuiz1Sub => '1.2k आज · ★ 4.8';

  @override
  String get searchLoading => 'खोज रहे हैं…';

  @override
  String get searchEmptyBrowse => 'नीचे विषय देखें या नाम से खिलाड़ी खोजें।';

  @override
  String get searchEmptyQuery => 'कोई परिणाम नहीं — दूसरा नाम या विषय आज़माएँ।';

  @override
  String get searchNoPlayers => 'कोई खिलाड़ी नहीं मिला';

  @override
  String get searchNoTopics => 'कोई विषय नहीं मिला';

  @override
  String searchPlayerSubtitleRanked(int rank, int score, int streak) {
    return '#$rank · $score XP · 🔥 $streak दिन स्ट्रीक';
  }

  @override
  String searchPlayerSubtitleUnranked(int score, int streak) {
    return '$score XP · 🔥 $streak दिन स्ट्रीक';
  }

  @override
  String searchTrendPlaysToday(int count) {
    return 'आज $count बार खेला गया';
  }

  @override
  String get searchTrendPopular => 'लोकप्रिय विषय';

  @override
  String get friendProfileNotFound => 'यह खिलाड़ी लोड नहीं हो सका';

  @override
  String friendRecentQuizLine(
    String category,
    int correct,
    int total,
    int score,
  ) {
    return '$category · $correct/$total सही · $score XP';
  }

  @override
  String get friendStatRank => 'रैंक';

  @override
  String get friendNoRecentQuiz => 'अभी तक कोई क्विज़ पूरी नहीं';

  @override
  String get friendAddFriendComingSoon => 'फ्रेंड्स लिस्ट अगले अपडेट में';

  @override
  String get friendActionChallenge => 'बैटल';

  @override
  String get friendActionAddFriend => 'दोस्त जोड़ें';

  @override
  String get friendRecentTitle => 'आपके खिलाफ हाल ही में';

  @override
  String get friendDemoRecentLine => 'साइंस ड्यूल जीता · +120 XP · 2 घंटे पहले';

  @override
  String get liveBattleYou => 'आप';

  @override
  String get liveBattleOpponent => 'प्रतिद्वंदी';

  @override
  String liveBattleRoundLine(int n, int total, String subject) {
    return 'राउंड $n/$total · $subject';
  }

  @override
  String get liveBattleDemoQuestion =>
      'प्रोटीन संश्लेषण कौन-सा कोशिकांक अंग करता है?';

  @override
  String get liveBattleDemoSubject => 'जीव विज्ञान';

  @override
  String get statsPeriodWeek => 'सप्ताह';

  @override
  String get statsPeriodMonth => 'महीना';

  @override
  String get statsPeriodAll => 'अब तक';

  @override
  String get statsQuizzesPlayed => 'क्विज़ खेले';

  @override
  String get statsAccuracy => 'सटीकता';

  @override
  String get statsAvgTime => 'औसत समय / प्रश्न';

  @override
  String get statsBattleTitle => 'बैटल रिकॉर्ड';

  @override
  String get statsWins => 'जीत';

  @override
  String get statsLosses => 'हार';

  @override
  String get statsWinRate => 'जीत %';

  @override
  String get statsActivity7d => 'दैनिक गतिविधि (7 दिन)';

  @override
  String get statsActivityDemoNote => 'नमूना चार्ट — असली डेटा API से आएगा।';

  @override
  String get achievementsTotalBadges => 'कुल बैज';

  @override
  String get achievementsGold => 'स्वर्ण';

  @override
  String get achievementsSilver => 'रजत';

  @override
  String get achievementsBronze => 'कांस्य';

  @override
  String get achievementsLocked => 'लॉक';

  @override
  String get achievementsUnlocked => 'अनलॉक';

  @override
  String get achievementsInProgress => 'प्रगति में';

  @override
  String get legalTabTerms => 'शर्तें';

  @override
  String get legalTabPrivacy => 'गोपनीयता';

  @override
  String get legalLastUpdated => 'अंतिम अपडेट: अप्रैल 2026';

  @override
  String get legalVersionLine => 'संस्करण 1.0';

  @override
  String get legalTermsStub =>
      'NebulaQuiz AI में आपका स्वागत है। ऐप उपयोग करने पर आप इन शर्तों से सहमत हैं।\n\n1. पात्रता: स्थानीय कानूनों का पालन।\n2. खाता: क्रेडेंशियल की जिम्मेदारी आपकी।\n3. सामग्री: क्विज़ शिक्षण के लिए; हम सुविधाएँ बदल सकते हैं।\n4. वर्चुअल वस्तुएँ: जेम्स/XP का नकद मूल्य नहीं।\n5. समाप्ति: दुरुपयोग पर निलंबन।\n\nप्रोडक्शन से पहले वकील से मंज़ूर टेक्स्ट लगाएँ।';

  @override
  String get legalPrivacyStub =>
      'हम आपकी गोपनीयता का सम्मान करते हैं।\n\n1. डेटा: खाता जानकारी, उपयोग विश्लेषण, सूचनाओं हेतु टोकन।\n2. उपयोग: सेवा, गुणवत्ता, कानून।\n3. साझाकरण: अनुबंधित प्रदाता।\n4. अधिकार: पहुँच, सुधार, हटाव (DPDP आदि)।\n\nअंतिम नीति और URL स्टोर पर होस्ट करें।';

  @override
  String get faqPasswordQ => 'पासवर्ड रीसेट कैसे करें?';

  @override
  String get faqPasswordA => 'लॉग इन → भूल गए → ईमेल → OTP → नया पासवर्ड।';

  @override
  String get faqLivesQ => 'लाइव्स कैसे काम करते हैं?';

  @override
  String get faqLivesA =>
      'हार्ट्स तब खर्च होते हैं जब आप किसी कैटगरी क्विज़ पूरा करते हैं (जब तक आप अधिकतम तक नहीं पहुँचते, हर पूरा होने पर एक हार्ट)। समय के साथ ये अपने आप भरते हैं — टाइमर प्रोफ़ाइल पर देखें। डेली चैलेंज और गलतियों की समीक्षा में हार्ट्स नहीं लगते।';

  @override
  String get faqPremiumQ => 'प्रीमियम और प्रो में क्या अंतर?';

  @override
  String get faqPremiumA =>
      'प्रीमियम: सभी विषय व ऊँची सीमा। प्रो: पावर यूज़र फीचर — योजना अंतिम करने पर कॉपी अपडेट करें।';

  @override
  String get faqBattleQ => 'लाइव बैटल कैसे?';

  @override
  String get faqBattleA =>
      'दोनों को एक ही प्रश्न; सर्वर उत्तर और टाइमर जाँचता है।';

  @override
  String get faqDataQ => 'खाता कैसे हटाएँ?';

  @override
  String get faqDataA =>
      'सेटिंग्स में हटाएँ (जब जुड़े) या सपोर्ट ईमेल — DPDP चेकलिस्ट के अनुसार।';

  @override
  String get helpChipAll => 'सभी';

  @override
  String get helpChipAccount => 'खाता';

  @override
  String get helpChipQuiz => 'क्विज़';

  @override
  String get helpChipBattle => 'बैटल';

  @override
  String get helpChipPayment => 'भुगतान';

  @override
  String get editProfileFullName => 'पूरा नाम';

  @override
  String get editProfileUsername => 'यूज़रनेम';

  @override
  String get editProfileBio => 'बायो';

  @override
  String get editProfileExam => 'लक्ष्य परीक्षा';

  @override
  String get editProfileState => 'राज्य / केंद्रशासित';

  @override
  String get editProfileSave => 'सहेजें';

  @override
  String get editProfileSavedDemo => 'स्थानीय सहेजा — अगला API सिंक।';

  @override
  String get examNeet => 'NEET';

  @override
  String get examJee => 'JEE';

  @override
  String get examSsc => 'SSC';

  @override
  String get examUpsc => 'UPSC';

  @override
  String get examPlacement => 'प्लेसमेंट';

  @override
  String get examGeneral => 'सामान्य';

  @override
  String get stateSelectHint => 'राज्य चुनें';

  @override
  String get subscriptionHeadline => 'असीमित क्विज़ और बैटल के लिए प्रीमियम';

  @override
  String get subscriptionWebNote =>
      'भुगतान वेबसाइट पर Razorpay से; वेबहुक के बाद ऐप अनलॉक।';

  @override
  String get subPlanPremium => 'प्रीमियम';

  @override
  String get subPlanPro => 'प्रो';

  @override
  String get subPremiumPrice => '₹99 / महीना';

  @override
  String get subProPrice => '₹199 / महीना';

  @override
  String get subBulletPrem1 => 'असीमित प्रश्न (50,000+ AI-निर्मित क्विज़)';

  @override
  String get subBulletPrem2 => 'सभी विषयों और श्रेणियों को अनलॉक करें';

  @override
  String get subBulletPrem3 => 'वैश्विक लीडरबोर्ड पर प्राथमिकता स्थान';

  @override
  String get subBulletPrem4 => 'बिना किसी विज्ञापन के सीखें (विज्ञापन-मुक्त)';

  @override
  String get subBulletPrem5 => 'दोस्तों के साथ असीमित दैनिक लाइव बैटल';

  @override
  String get subBulletPro1 => 'प्रीमियम प्लान की सभी सुविधाएं शामिल';

  @override
  String get subBulletPro2 => '2× XP बूस्टर (दोगुनी तेजी से लेवल अप करें)';

  @override
  String get subBulletPro3 => 'प्रोफ़ाइल पर विशेष प्रो सत्यापित (Verified) बैज';

  @override
  String get subBulletPro4 => 'नए गेम मोड और कस्टम थीम तक शुरुआती पहुंच';

  @override
  String get subBulletPro5 =>
      'गहन प्रदर्शन विश्लेषण और गलतियों की विस्तृत समीक्षा';

  @override
  String get shareInviteCopyBody =>
      'मैं NebulaQuiz AI पर हूँ — डेली क्विज़ और लाइव बैटल। ऐप इंस्टॉल करो और चलो खेलते हैं!';

  @override
  String get shareProfileCopied => 'निमंत्रण संदेश कॉपी हो गया';

  @override
  String get rateSelectStars => 'स्टार चुनें';

  @override
  String get shopTitle => 'जेम शॉप';

  @override
  String get searchTitle => 'खोजें';

  @override
  String get friendProfileTitle => 'खिलाड़ी';

  @override
  String get liveBattleTitle => 'लाइव बैटल';

  @override
  String get languageTitle => 'भाषा';

  @override
  String get termsScreenTitle => 'गोपनीयता नीति';

  @override
  String get helpScreenTitle => 'मदद व प्रश्न';

  @override
  String get editProfileTitle => 'प्रोफ़ाइल संपादित करें';

  @override
  String get subscriptionTitle => 'प्रीमियम';

  @override
  String get profileSettingsLanguage => 'भाषा';

  @override
  String get profileSettingsHelp => 'मदद व प्रश्न';

  @override
  String get profileSettingsStats => 'आपके आँकड़े';

  @override
  String get profileSettingsShop => 'जेम शॉप';

  @override
  String get profileSettingsAchievements => 'उपलब्धियाँ';

  @override
  String get profileSettingsSubscription => 'प्रीमियम और प्लान';

  @override
  String get profileSettingsRateApp => 'ऐप रेट करें';

  @override
  String get rateAppTitle => 'NebulaQuiz AI पसंद आ रहा है?';

  @override
  String get rateAppSubtitle => 'स्टार चुनें, फिर स्टोर पर फीडबैक दें।';

  @override
  String get rateAppButton => 'Play Store पर रेट करें';

  @override
  String get rateAppLater => 'बाद में';

  @override
  String get rateAppThanksFeedback => 'फीडबैक के लिए धन्यवाद!';

  @override
  String get rateAppStoreUnavailable =>
      'स्टोर नहीं खुल सका। प्रोफ़ाइल → ऐप रेट करें से दोबारा कोशिश करें।';

  @override
  String get subjectPickTitle => 'विषय चुनें';

  @override
  String get subjectPickStart => 'क्विज़ शुरू करें';

  @override
  String get battleOpenLiveDemo => 'लाइव बैटल (डेमो) खोलें';

  @override
  String get profileLanguageSystem => 'डिवाइस की भाषा';

  @override
  String get maintenanceTitle => 'रखरखाव जारी';

  @override
  String get maintenanceBody =>
      'NebulaQuiz AI अस्थायी रूप से उपलब्ध नहीं है। कुछ मिनट बाद फिर कोशिश करें।';

  @override
  String get maintenanceRetry => 'फिर जाँचें';

  @override
  String get forceUpdateTitle => 'अपडेट ज़रूरी';

  @override
  String get forceUpdateBody =>
      'आगे बढ़ने के लिए NebulaQuiz AI का नया वर्ज़न चाहिए।';

  @override
  String get forceUpdateOpenLink => 'अपडेट लिंक कॉपी करें';

  @override
  String get forceUpdateLinkCopied =>
      'लिंक कॉपी हो गया — Play Store या ब्राउज़र में खोलें.';

  @override
  String get limitOutOfLivesTitle => 'हार्ट्स समाप्त! ❤️';

  @override
  String get limitOutOfLivesMessage =>
      'प्रैक्टिस करने के लिए कम से कम 1 हार्ट चाहिए। असीमित लाइव्स के लिए प्रीमियम लें, या तुरंत जेम्स से रिफिल करें।';

  @override
  String get limitOutOfLivesUpgrade => 'Premium लें 👑';

  @override
  String get limitOutOfLivesWatchAd => 'विज्ञापन देखें (1 Life) 📺';

  @override
  String get limitOutOfLivesGems => 'लाइव्स रीफिल (20 Gems) 💎';

  @override
  String get limitQuestionsTitle => 'दैनिक सीमा समाप्त! 🛑';

  @override
  String get limitQuestionsMessage =>
      'आपने आज के 20 मुफ्त प्रश्नों की प्रैक्टिस सीमा पूरी कर ली है। असीमित प्रैक्टिस के लिए प्रीमियम लें, या जेम्स से एक्स्ट्रा प्रश्न जोड़ें।';

  @override
  String get limitQuestionsUpgrade => 'Premium में अपग्रेड करें 👑';

  @override
  String get limitQuestionsGems => '+10 प्रश्न पाएं (10 Gems) 💎';

  @override
  String get limitQuestionsNeedGems => '10 जेम्स चाहिए 💎';

  @override
  String get limitBattlesTitle => 'दैनिक बैटल सीमा समाप्त! ⚔️';

  @override
  String get limitBattlesMessage =>
      'आपने आज की 2 लाइव बैटल्स की सीमा पूरी कर ली है। असीमित बैटल्स के लिए प्रीमियम लें, या जेम्स से एक्स्ट्रा बैटल जोड़ें।';

  @override
  String get limitBattlesUpgrade => 'Premium में अपग्रेड करें 👑';

  @override
  String get limitBattlesGems => '+2 बैटल्स पाएं (15 Gems) 💎';

  @override
  String get limitBattlesNeedGems => '15 जेम्स चाहिए 💎';

  @override
  String get limitGemsRefilled => 'रीफिल सफल रहा!';

  @override
  String get limitGemsNotEnough =>
      'जेम्स की कमी है। कृपया जेम शॉप से जेम्स खरीदें।';
}
