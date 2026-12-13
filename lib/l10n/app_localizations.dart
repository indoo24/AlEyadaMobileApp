import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of L
/// returned by `L.of(context)`.
///
/// Applications need to include `L.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: L.localizationsDelegates,
///   supportedLocales: L.supportedLocales,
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
/// be consistent with the languages listed in the L.supportedLocales
/// property.
abstract class L {
  L(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static L of(BuildContext context) {
    return Localizations.of<L>(context, L)!;
  }

  static const LocalizationsDelegate<L> delegate = _LDelegate();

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
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appName.
  ///
  /// In ar, this message translates to:
  /// **'العيادة'**
  String get appName;

  /// No description provided for @appTagline.
  ///
  /// In ar, this message translates to:
  /// **'منصة طبية تساعدك تصل للطبيب المناسب بسهولة'**
  String get appTagline;

  /// No description provided for @navHome.
  ///
  /// In ar, this message translates to:
  /// **'الرئيسية'**
  String get navHome;

  /// No description provided for @navDoctors.
  ///
  /// In ar, this message translates to:
  /// **'الأطباء'**
  String get navDoctors;

  /// No description provided for @navBookings.
  ///
  /// In ar, this message translates to:
  /// **'حجوزاتي'**
  String get navBookings;

  /// No description provided for @navAccount.
  ///
  /// In ar, this message translates to:
  /// **'حسابي'**
  String get navAccount;

  /// No description provided for @navDashboard.
  ///
  /// In ar, this message translates to:
  /// **'لوحة التحكم'**
  String get navDashboard;

  /// No description provided for @navSchedule.
  ///
  /// In ar, this message translates to:
  /// **'الجدول'**
  String get navSchedule;

  /// No description provided for @navNotifications.
  ///
  /// In ar, this message translates to:
  /// **'الإشعارات'**
  String get navNotifications;

  /// No description provided for @actionRetry.
  ///
  /// In ar, this message translates to:
  /// **'إعادة المحاولة'**
  String get actionRetry;

  /// No description provided for @actionCancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get actionCancel;

  /// No description provided for @actionConfirm.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد'**
  String get actionConfirm;

  /// No description provided for @actionSave.
  ///
  /// In ar, this message translates to:
  /// **'حفظ'**
  String get actionSave;

  /// No description provided for @actionSaving.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ الحفظ…'**
  String get actionSaving;

  /// No description provided for @actionClose.
  ///
  /// In ar, this message translates to:
  /// **'إغلاق'**
  String get actionClose;

  /// No description provided for @actionBack.
  ///
  /// In ar, this message translates to:
  /// **'رجوع'**
  String get actionBack;

  /// No description provided for @actionNext.
  ///
  /// In ar, this message translates to:
  /// **'التالي'**
  String get actionNext;

  /// No description provided for @actionDone.
  ///
  /// In ar, this message translates to:
  /// **'تم'**
  String get actionDone;

  /// No description provided for @actionSearch.
  ///
  /// In ar, this message translates to:
  /// **'بحث'**
  String get actionSearch;

  /// No description provided for @actionFilter.
  ///
  /// In ar, this message translates to:
  /// **'تصفية'**
  String get actionFilter;

  /// No description provided for @actionClearFilters.
  ///
  /// In ar, this message translates to:
  /// **'إزالة التصفية'**
  String get actionClearFilters;

  /// No description provided for @actionApply.
  ///
  /// In ar, this message translates to:
  /// **'تطبيق'**
  String get actionApply;

  /// No description provided for @actionSeeAll.
  ///
  /// In ar, this message translates to:
  /// **'عرض الكل'**
  String get actionSeeAll;

  /// No description provided for @actionLoadMore.
  ///
  /// In ar, this message translates to:
  /// **'تحميل المزيد'**
  String get actionLoadMore;

  /// No description provided for @stateLoading.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ التحميل…'**
  String get stateLoading;

  /// No description provided for @stateEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد نتائج'**
  String get stateEmpty;

  /// No description provided for @stateErrorTitle.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ'**
  String get stateErrorTitle;

  /// No description provided for @stateOfflineTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد اتصال'**
  String get stateOfflineTitle;

  /// No description provided for @stateOfflineBody.
  ///
  /// In ar, this message translates to:
  /// **'تحقق من اتصالك بالإنترنت ثم أعد المحاولة.'**
  String get stateOfflineBody;

  /// No description provided for @authSignIn.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول'**
  String get authSignIn;

  /// No description provided for @authSignOut.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الخروج'**
  String get authSignOut;

  /// No description provided for @authSignUp.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء حساب'**
  String get authSignUp;

  /// No description provided for @authPhone.
  ///
  /// In ar, this message translates to:
  /// **'رقم الهاتف'**
  String get authPhone;

  /// No description provided for @authPhoneHint.
  ///
  /// In ar, this message translates to:
  /// **'مثال: 01012345678'**
  String get authPhoneHint;

  /// No description provided for @authEmail.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني'**
  String get authEmail;

  /// No description provided for @authPassword.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور'**
  String get authPassword;

  /// No description provided for @authFullName.
  ///
  /// In ar, this message translates to:
  /// **'الاسم الكامل'**
  String get authFullName;

  /// No description provided for @authForgotPassword.
  ///
  /// In ar, this message translates to:
  /// **'نسيت كلمة المرور؟'**
  String get authForgotPassword;

  /// No description provided for @authNoAccount.
  ///
  /// In ar, this message translates to:
  /// **'ليس لديك حساب؟'**
  String get authNoAccount;

  /// No description provided for @authHaveAccount.
  ///
  /// In ar, this message translates to:
  /// **'لديك حساب بالفعل؟'**
  String get authHaveAccount;

  /// No description provided for @authSignInSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'سجّل الدخول لمتابعة حجوزاتك ومواعيدك.'**
  String get authSignInSubtitle;

  /// No description provided for @authSignUpSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'أنشئ حسابك لحجز المواعيد ومتابعتها.'**
  String get authSignUpSubtitle;

  /// No description provided for @authPhoneRequired.
  ///
  /// In ar, this message translates to:
  /// **'من فضلك أدخل رقم الهاتف.'**
  String get authPhoneRequired;

  /// No description provided for @authPasswordRequired.
  ///
  /// In ar, this message translates to:
  /// **'من فضلك أدخل كلمة المرور.'**
  String get authPasswordRequired;

  /// No description provided for @authNameRequired.
  ///
  /// In ar, this message translates to:
  /// **'من فضلك أدخل الاسم.'**
  String get authNameRequired;

  /// No description provided for @authPasswordTooShort.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور قصيرة جدًا.'**
  String get authPasswordTooShort;

  /// No description provided for @authGuestPrompt.
  ///
  /// In ar, this message translates to:
  /// **'سجّل الدخول لمتابعة حجوزاتك.'**
  String get authGuestPrompt;

  /// No description provided for @authContinueAsGuest.
  ///
  /// In ar, this message translates to:
  /// **'المتابعة كضيف'**
  String get authContinueAsGuest;

  /// No description provided for @authGuestHint.
  ///
  /// In ar, this message translates to:
  /// **'تصفّح الأطباء والعيادات والمقالات دون حساب.'**
  String get authGuestHint;

  /// No description provided for @authLoginRequired.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول مطلوب'**
  String get authLoginRequired;

  /// No description provided for @authSignInToContinue.
  ///
  /// In ar, this message translates to:
  /// **'سجّل الدخول أو أنشئ حساباً للمتابعة.'**
  String get authSignInToContinue;

  /// No description provided for @otpTitle.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد رقم الهاتف'**
  String get otpTitle;

  /// No description provided for @otpSentTo.
  ///
  /// In ar, this message translates to:
  /// **'أرسلنا رمز تأكيد إلى {phone}'**
  String otpSentTo(String phone);

  /// No description provided for @otpCode.
  ///
  /// In ar, this message translates to:
  /// **'رمز التأكيد'**
  String get otpCode;

  /// No description provided for @otpVerify.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد'**
  String get otpVerify;

  /// No description provided for @otpResend.
  ///
  /// In ar, this message translates to:
  /// **'إعادة إرسال الرمز'**
  String get otpResend;

  /// No description provided for @otpCodeRequired.
  ///
  /// In ar, this message translates to:
  /// **'من فضلك أدخل الرمز.'**
  String get otpCodeRequired;

  /// No description provided for @consentTitle.
  ///
  /// In ar, this message translates to:
  /// **'الموافقة على الشروط'**
  String get consentTitle;

  /// No description provided for @consentBody.
  ///
  /// In ar, this message translates to:
  /// **'من فضلك راجع الشروط وسياسة الخصوصية للمتابعة.'**
  String get consentBody;

  /// No description provided for @consentAccept.
  ///
  /// In ar, this message translates to:
  /// **'أوافق على الشروط وسياسة الخصوصية'**
  String get consentAccept;

  /// No description provided for @consentRequired.
  ///
  /// In ar, this message translates to:
  /// **'يجب الموافقة على الشروط للمتابعة.'**
  String get consentRequired;

  /// No description provided for @consentReacceptTitle.
  ///
  /// In ar, this message translates to:
  /// **'تحديث الشروط'**
  String get consentReacceptTitle;

  /// No description provided for @consentReacceptBody.
  ///
  /// In ar, this message translates to:
  /// **'حدّثنا الشروط وسياسة الخصوصية. راجعها للمتابعة.'**
  String get consentReacceptBody;

  /// No description provided for @consentSubmitRejected.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تسجيل موافقتك بسبب خطأ في الطلب. حاول مرة أخرى، وإن تكرر ذلك فتواصل مع الدعم.'**
  String get consentSubmitRejected;

  /// No description provided for @doctorsTitle.
  ///
  /// In ar, this message translates to:
  /// **'الأطباء'**
  String get doctorsTitle;

  /// No description provided for @doctorsSearchHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث باسم الطبيب أو التخصص'**
  String get doctorsSearchHint;

  /// No description provided for @doctorsEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد أطباء مطابقون لهذا البحث.'**
  String get doctorsEmpty;

  /// No description provided for @doctorsFilterSpecialty.
  ///
  /// In ar, this message translates to:
  /// **'التخصص'**
  String get doctorsFilterSpecialty;

  /// No description provided for @doctorsFilterCity.
  ///
  /// In ar, this message translates to:
  /// **'المدينة'**
  String get doctorsFilterCity;

  /// No description provided for @doctorsFilterArea.
  ///
  /// In ar, this message translates to:
  /// **'المنطقة'**
  String get doctorsFilterArea;

  /// No description provided for @doctorsFilterGender.
  ///
  /// In ar, this message translates to:
  /// **'نوع الطبيب'**
  String get doctorsFilterGender;

  /// No description provided for @doctorsFilterAny.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get doctorsFilterAny;

  /// No description provided for @doctorsFilterMale.
  ///
  /// In ar, this message translates to:
  /// **'ذكر'**
  String get doctorsFilterMale;

  /// No description provided for @doctorsFilterFemale.
  ///
  /// In ar, this message translates to:
  /// **'أنثى'**
  String get doctorsFilterFemale;

  /// No description provided for @doctorsResultCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{لا نتائج} =1{نتيجة واحدة} other{{count} نتيجة}}'**
  String doctorsResultCount(int count);

  /// No description provided for @doctorYearsExperience.
  ///
  /// In ar, this message translates to:
  /// **'{years} سنة خبرة'**
  String doctorYearsExperience(int years);

  /// No description provided for @doctorReviewsCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{لا تقييمات} =1{تقييم واحد} other{{count} تقييم}}'**
  String doctorReviewsCount(int count);

  /// No description provided for @doctorFeeFrom.
  ///
  /// In ar, this message translates to:
  /// **'تبدأ من {fee} ج.م'**
  String doctorFeeFrom(String fee);

  /// No description provided for @doctorAbout.
  ///
  /// In ar, this message translates to:
  /// **'نبذة عن الطبيب'**
  String get doctorAbout;

  /// No description provided for @doctorClinics.
  ///
  /// In ar, this message translates to:
  /// **'العيادات'**
  String get doctorClinics;

  /// No description provided for @doctorWorkingHours.
  ///
  /// In ar, this message translates to:
  /// **'مواعيد العمل'**
  String get doctorWorkingHours;

  /// No description provided for @doctorReviews.
  ///
  /// In ar, this message translates to:
  /// **'التقييمات'**
  String get doctorReviews;

  /// No description provided for @doctorNoReviews.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد تقييمات بعد.'**
  String get doctorNoReviews;

  /// No description provided for @doctorBookNow.
  ///
  /// In ar, this message translates to:
  /// **'احجز موعدًا'**
  String get doctorBookNow;

  /// No description provided for @doctorCall.
  ///
  /// In ar, this message translates to:
  /// **'اتصال'**
  String get doctorCall;

  /// No description provided for @doctorWhatsapp.
  ///
  /// In ar, this message translates to:
  /// **'واتساب'**
  String get doctorWhatsapp;

  /// No description provided for @doctorBookingUnavailable.
  ///
  /// In ar, this message translates to:
  /// **'الحجز الإلكتروني غير متاح لهذا الطبيب — تواصل مع العيادة مباشرة.'**
  String get doctorBookingUnavailable;

  /// No description provided for @doctorVerified.
  ///
  /// In ar, this message translates to:
  /// **'طبيب موثّق'**
  String get doctorVerified;

  /// No description provided for @bookingTitle.
  ///
  /// In ar, this message translates to:
  /// **'حجز موعد'**
  String get bookingTitle;

  /// No description provided for @bookingChooseDay.
  ///
  /// In ar, this message translates to:
  /// **'اختر اليوم'**
  String get bookingChooseDay;

  /// No description provided for @bookingChooseTime.
  ///
  /// In ar, this message translates to:
  /// **'اختر الوقت'**
  String get bookingChooseTime;

  /// No description provided for @bookingNoSlots.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد مواعيد متاحة في هذا اليوم.'**
  String get bookingNoSlots;

  /// No description provided for @bookingNoSlotsAtAll.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد مواعيد متاحة حاليًا. تواصل مع العيادة للاستفسار.'**
  String get bookingNoSlotsAtAll;

  /// No description provided for @bookingSummary.
  ///
  /// In ar, this message translates to:
  /// **'ملخص الحجز'**
  String get bookingSummary;

  /// No description provided for @bookingConfirm.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد الحجز'**
  String get bookingConfirm;

  /// No description provided for @bookingFee.
  ///
  /// In ar, this message translates to:
  /// **'سعر الكشف'**
  String get bookingFee;

  /// No description provided for @bookingClinic.
  ///
  /// In ar, this message translates to:
  /// **'العيادة'**
  String get bookingClinic;

  /// No description provided for @bookingDateTime.
  ///
  /// In ar, this message translates to:
  /// **'الموعد'**
  String get bookingDateTime;

  /// No description provided for @bookingSuccessTitle.
  ///
  /// In ar, this message translates to:
  /// **'تم تأكيد حجزك'**
  String get bookingSuccessTitle;

  /// No description provided for @bookingSuccessBody.
  ///
  /// In ar, this message translates to:
  /// **'سنرسل لك تنبيهًا قبل الموعد.'**
  String get bookingSuccessBody;

  /// No description provided for @bookingVisitType.
  ///
  /// In ar, this message translates to:
  /// **'نوع الزيارة'**
  String get bookingVisitType;

  /// No description provided for @bookingVisitFirst.
  ///
  /// In ar, this message translates to:
  /// **'زيارة أولى'**
  String get bookingVisitFirst;

  /// No description provided for @bookingVisitFollowUp.
  ///
  /// In ar, this message translates to:
  /// **'متابعة'**
  String get bookingVisitFollowUp;

  /// No description provided for @bookingNotes.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظات (اختياري)'**
  String get bookingNotes;

  /// No description provided for @bookingsTitle.
  ///
  /// In ar, this message translates to:
  /// **'حجوزاتي'**
  String get bookingsTitle;

  /// No description provided for @bookingsEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد حجوزات بعد.'**
  String get bookingsEmpty;

  /// No description provided for @bookingsEmptyHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن طبيب واحجز موعدك الأول.'**
  String get bookingsEmptyHint;

  /// No description provided for @bookingsUpcoming.
  ///
  /// In ar, this message translates to:
  /// **'القادمة'**
  String get bookingsUpcoming;

  /// No description provided for @bookingsPast.
  ///
  /// In ar, this message translates to:
  /// **'السابقة'**
  String get bookingsPast;

  /// No description provided for @bookingCancelTitle.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء الحجز'**
  String get bookingCancelTitle;

  /// No description provided for @bookingCancelBody.
  ///
  /// In ar, this message translates to:
  /// **'هل تريد إلغاء هذا الحجز؟'**
  String get bookingCancelBody;

  /// No description provided for @bookingCancelReason.
  ///
  /// In ar, this message translates to:
  /// **'سبب الإلغاء (اختياري)'**
  String get bookingCancelReason;

  /// No description provided for @bookingCancelled.
  ///
  /// In ar, this message translates to:
  /// **'تم إلغاء الحجز.'**
  String get bookingCancelled;

  /// No description provided for @bookingReschedule.
  ///
  /// In ar, this message translates to:
  /// **'تغيير الموعد'**
  String get bookingReschedule;

  /// No description provided for @bookingRescheduled.
  ///
  /// In ar, this message translates to:
  /// **'تم تغيير الموعد.'**
  String get bookingRescheduled;

  /// No description provided for @statusPending.
  ///
  /// In ar, this message translates to:
  /// **'بانتظار التأكيد'**
  String get statusPending;

  /// No description provided for @statusConfirmed.
  ///
  /// In ar, this message translates to:
  /// **'مؤكد'**
  String get statusConfirmed;

  /// No description provided for @statusCompleted.
  ///
  /// In ar, this message translates to:
  /// **'تمت الزيارة'**
  String get statusCompleted;

  /// No description provided for @statusCancelled.
  ///
  /// In ar, this message translates to:
  /// **'ملغي'**
  String get statusCancelled;

  /// No description provided for @statusNoShow.
  ///
  /// In ar, this message translates to:
  /// **'لم يتم الحضور'**
  String get statusNoShow;

  /// No description provided for @statusRescheduled.
  ///
  /// In ar, this message translates to:
  /// **'تم تغييره'**
  String get statusRescheduled;

  /// No description provided for @statusExpired.
  ///
  /// In ar, this message translates to:
  /// **'منتهي'**
  String get statusExpired;

  /// No description provided for @accountTitle.
  ///
  /// In ar, this message translates to:
  /// **'حسابي'**
  String get accountTitle;

  /// No description provided for @accountProfile.
  ///
  /// In ar, this message translates to:
  /// **'بياناتي'**
  String get accountProfile;

  /// No description provided for @accountMyReviews.
  ///
  /// In ar, this message translates to:
  /// **'تقييماتي'**
  String get accountMyReviews;

  /// No description provided for @accountLanguage.
  ///
  /// In ar, this message translates to:
  /// **'اللغة'**
  String get accountLanguage;

  /// No description provided for @accountLanguageArabic.
  ///
  /// In ar, this message translates to:
  /// **'العربية'**
  String get accountLanguageArabic;

  /// No description provided for @accountLanguageEnglish.
  ///
  /// In ar, this message translates to:
  /// **'English'**
  String get accountLanguageEnglish;

  /// No description provided for @accountSignOutConfirm.
  ///
  /// In ar, this message translates to:
  /// **'هل تريد تسجيل الخروج؟'**
  String get accountSignOutConfirm;

  /// No description provided for @accountFirstName.
  ///
  /// In ar, this message translates to:
  /// **'الاسم الأول'**
  String get accountFirstName;

  /// No description provided for @accountLastName.
  ///
  /// In ar, this message translates to:
  /// **'الاسم الأخير'**
  String get accountLastName;

  /// No description provided for @accountSaved.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ بياناتك.'**
  String get accountSaved;

  /// No description provided for @joinTitle.
  ///
  /// In ar, this message translates to:
  /// **'انضم كطبيب'**
  String get joinTitle;

  /// No description provided for @joinIntro.
  ///
  /// In ar, this message translates to:
  /// **'أضف صفحتك على العيادة ليصل إليك المرضى.'**
  String get joinIntro;

  /// No description provided for @joinNameAr.
  ///
  /// In ar, this message translates to:
  /// **'اسم الطبيب بالعربية'**
  String get joinNameAr;

  /// No description provided for @joinNameEn.
  ///
  /// In ar, this message translates to:
  /// **'اسم الطبيب بالإنجليزية'**
  String get joinNameEn;

  /// No description provided for @joinNameEnHint.
  ///
  /// In ar, this message translates to:
  /// **'يُستخدم في رابط صفحتك'**
  String get joinNameEnHint;

  /// No description provided for @joinSpecialty.
  ///
  /// In ar, this message translates to:
  /// **'التخصص الرئيسي'**
  String get joinSpecialty;

  /// No description provided for @joinCity.
  ///
  /// In ar, this message translates to:
  /// **'المحافظة'**
  String get joinCity;

  /// No description provided for @joinArea.
  ///
  /// In ar, this message translates to:
  /// **'المنطقة'**
  String get joinArea;

  /// No description provided for @joinLicence.
  ///
  /// In ar, this message translates to:
  /// **'الشهادات / الترخيص الطبي'**
  String get joinLicence;

  /// No description provided for @joinLicenceHint.
  ///
  /// In ar, this message translates to:
  /// **'هذه البيانات تساعدنا على التحقق من حسابك بسرعة.'**
  String get joinLicenceHint;

  /// No description provided for @joinOnboardingScope.
  ///
  /// In ar, this message translates to:
  /// **'نستقبل حاليًا طلبات انضمام الأطباء في المناطق المتاحة بالقائمة فقط، ونتوسع قريبًا.'**
  String get joinOnboardingScope;

  /// No description provided for @joinRestLater.
  ///
  /// In ar, this message translates to:
  /// **'بقية بيانات صفحتك — الصورة والنبذة وسنوات الخبرة والروابط — تُستكمل من التطبيق بعد اعتماد حسابك.'**
  String get joinRestLater;

  /// No description provided for @joinSubmit.
  ///
  /// In ar, this message translates to:
  /// **'إرسال الطلب'**
  String get joinSubmit;

  /// No description provided for @joinSuccessTitle.
  ///
  /// In ar, this message translates to:
  /// **'تم تسجيل طلبك بنجاح'**
  String get joinSuccessTitle;

  /// No description provided for @joinSuccessBody.
  ///
  /// In ar, this message translates to:
  /// **'يراجع فريق العيادة بياناتك الآن، وسنتواصل معك على رقم هاتفك فور صدور القرار.'**
  String get joinSuccessBody;

  /// No description provided for @joinPatientUntilApproved.
  ///
  /// In ar, this message translates to:
  /// **'يمكنك استخدام حسابك كمريض بشكل طبيعي في أثناء المراجعة.'**
  String get joinPatientUntilApproved;

  /// No description provided for @claimTitle.
  ///
  /// In ar, this message translates to:
  /// **'وجدنا صفحات قد تخصّك'**
  String get claimTitle;

  /// No description provided for @claimBody.
  ///
  /// In ar, this message translates to:
  /// **'إذا كانت إحدى هذه الصفحات لك، طالب بها بدلًا من إنشاء صفحة جديدة.'**
  String get claimBody;

  /// No description provided for @claimThisIsMe.
  ///
  /// In ar, this message translates to:
  /// **'هذه صفحتي'**
  String get claimThisIsMe;

  /// No description provided for @claimSubmitted.
  ///
  /// In ar, this message translates to:
  /// **'تم إرسال طلب إثبات الملكية.'**
  String get claimSubmitted;

  /// No description provided for @claimSkip.
  ///
  /// In ar, this message translates to:
  /// **'تخطٍّ'**
  String get claimSkip;

  /// No description provided for @applicationPendingTitle.
  ///
  /// In ar, this message translates to:
  /// **'تم تسجيل طلبك بنجاح'**
  String get applicationPendingTitle;

  /// No description provided for @applicationPendingBody.
  ///
  /// In ar, this message translates to:
  /// **'يراجع فريق العيادة بياناتك الآن، وسنتواصل معك فور صدور القرار.'**
  String get applicationPendingBody;

  /// No description provided for @applicationClaimPendingTitle.
  ///
  /// In ar, this message translates to:
  /// **'طلب إثبات ملكية الصفحة قيد المراجعة'**
  String get applicationClaimPendingTitle;

  /// No description provided for @applicationClaimPendingBody.
  ///
  /// In ar, this message translates to:
  /// **'نراجع طلبك لإثبات ملكية صفحة {name}.'**
  String applicationClaimPendingBody(String name);

  /// No description provided for @applicationChangesTitle.
  ///
  /// In ar, this message translates to:
  /// **'طلبك يحتاج إلى تعديل'**
  String get applicationChangesTitle;

  /// No description provided for @applicationChangesBody.
  ///
  /// In ar, this message translates to:
  /// **'راجع ملاحظة المراجع أدناه — سنتواصل معك على رقم هاتفك لاستكمال طلبك.'**
  String get applicationChangesBody;

  /// No description provided for @applicationRejectedTitle.
  ///
  /// In ar, this message translates to:
  /// **'لم يتم اعتماد طلبك'**
  String get applicationRejectedTitle;

  /// No description provided for @applicationRejectedBody.
  ///
  /// In ar, this message translates to:
  /// **'سنتواصل معك على رقم هاتفك لتوضيح الأسباب.'**
  String get applicationRejectedBody;

  /// No description provided for @applicationReviewerNote.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظة المراجع:'**
  String get applicationReviewerNote;

  /// No description provided for @dashboardTitle.
  ///
  /// In ar, this message translates to:
  /// **'لوحة التحكم'**
  String get dashboardTitle;

  /// No description provided for @homeGreetingPatient.
  ///
  /// In ar, this message translates to:
  /// **'أهلاً {name}، سلامتك'**
  String homeGreetingPatient(String name);

  /// No description provided for @homeGreetingDoctor.
  ///
  /// In ar, this message translates to:
  /// **'أهلاً د. {name}'**
  String homeGreetingDoctor(String name);

  /// No description provided for @homeGreetingPatientNoName.
  ///
  /// In ar, this message translates to:
  /// **'أهلاً بك، سلامتك'**
  String get homeGreetingPatientNoName;

  /// No description provided for @homeGreetingDoctorNoName.
  ///
  /// In ar, this message translates to:
  /// **'أهلاً بك'**
  String get homeGreetingDoctorNoName;

  /// No description provided for @dashboardStatPatients.
  ///
  /// In ar, this message translates to:
  /// **'المرضى'**
  String get dashboardStatPatients;

  /// No description provided for @dashboardStatVisits.
  ///
  /// In ar, this message translates to:
  /// **'الزيارات'**
  String get dashboardStatVisits;

  /// No description provided for @dashboardStatRating.
  ///
  /// In ar, this message translates to:
  /// **'التقييم'**
  String get dashboardStatRating;

  /// No description provided for @dashboardStatViews.
  ///
  /// In ar, this message translates to:
  /// **'مشاهدات الصفحة'**
  String get dashboardStatViews;

  /// No description provided for @dashboardNotPublished.
  ///
  /// In ar, this message translates to:
  /// **'صفحتك غير منشورة بعد'**
  String get dashboardNotPublished;

  /// No description provided for @dashboardPublished.
  ///
  /// In ar, this message translates to:
  /// **'صفحتك منشورة'**
  String get dashboardPublished;

  /// No description provided for @dashboardActivationMissing.
  ///
  /// In ar, this message translates to:
  /// **'لإتمام نشر صفحتك، أكمل البيانات الناقصة.'**
  String get dashboardActivationMissing;

  /// No description provided for @dashboardTodayBookings.
  ///
  /// In ar, this message translates to:
  /// **'حجوزات اليوم'**
  String get dashboardTodayBookings;

  /// No description provided for @dashboardNoBookings.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد حجوزات.'**
  String get dashboardNoBookings;

  /// No description provided for @dashboardMyClinics.
  ///
  /// In ar, this message translates to:
  /// **'عياداتي'**
  String get dashboardMyClinics;

  /// No description provided for @dashboardProfile.
  ///
  /// In ar, this message translates to:
  /// **'ملفي الطبي'**
  String get dashboardProfile;

  /// No description provided for @notificationsTitle.
  ///
  /// In ar, this message translates to:
  /// **'الإشعارات'**
  String get notificationsTitle;

  /// No description provided for @notificationsEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد إشعارات.'**
  String get notificationsEmpty;

  /// No description provided for @notificationsMarkAllRead.
  ///
  /// In ar, this message translates to:
  /// **'تعليم الكل كمقروء'**
  String get notificationsMarkAllRead;

  /// No description provided for @reviewTitle.
  ///
  /// In ar, this message translates to:
  /// **'تقييم الزيارة'**
  String get reviewTitle;

  /// No description provided for @reviewRating.
  ///
  /// In ar, this message translates to:
  /// **'تقييمك'**
  String get reviewRating;

  /// No description provided for @reviewComment.
  ///
  /// In ar, this message translates to:
  /// **'تعليقك (اختياري)'**
  String get reviewComment;

  /// No description provided for @reviewSubmit.
  ///
  /// In ar, this message translates to:
  /// **'إرسال التقييم'**
  String get reviewSubmit;

  /// No description provided for @reviewSubmitted.
  ///
  /// In ar, this message translates to:
  /// **'شكرًا لك، تم إرسال تقييمك.'**
  String get reviewSubmitted;

  /// No description provided for @reviewableEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد زيارات بحاجة إلى تقييم.'**
  String get reviewableEmpty;

  /// No description provided for @errorGeneric.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ غير متوقع. حاول مرة أخرى.'**
  String get errorGeneric;

  /// No description provided for @errorNetwork.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر الاتصال بالخادم. تحقق من الإنترنت.'**
  String get errorNetwork;

  /// No description provided for @errorServer.
  ///
  /// In ar, this message translates to:
  /// **'الخادم لا يستجيب حاليًا. حاول بعد قليل.'**
  String get errorServer;

  /// No description provided for @errorNotAuthenticated.
  ///
  /// In ar, this message translates to:
  /// **'من فضلك سجّل الدخول للمتابعة.'**
  String get errorNotAuthenticated;

  /// No description provided for @errorPermissionDenied.
  ///
  /// In ar, this message translates to:
  /// **'لا تملك صلاحية لهذا الإجراء.'**
  String get errorPermissionDenied;

  /// No description provided for @errorNotFound.
  ///
  /// In ar, this message translates to:
  /// **'العنصر المطلوب غير موجود.'**
  String get errorNotFound;

  /// No description provided for @errorInvalidCredentials.
  ///
  /// In ar, this message translates to:
  /// **'رقم الهاتف أو كلمة المرور غير صحيحة.'**
  String get errorInvalidCredentials;

  /// No description provided for @errorThrottled.
  ///
  /// In ar, this message translates to:
  /// **'حاولت كثيرًا. من فضلك انتظر قليلًا ثم أعد المحاولة.'**
  String get errorThrottled;

  /// No description provided for @errorAccountInactive.
  ///
  /// In ar, this message translates to:
  /// **'هذا الحساب غير مُفعّل.'**
  String get errorAccountInactive;

  /// No description provided for @errorPhoneTaken.
  ///
  /// In ar, this message translates to:
  /// **'هذا الرقم مسجل بالفعل.'**
  String get errorPhoneTaken;

  /// No description provided for @errorEmailTaken.
  ///
  /// In ar, this message translates to:
  /// **'هذا البريد الإلكتروني مسجل بالفعل.'**
  String get errorEmailTaken;

  /// No description provided for @errorSlotUnavailable.
  ///
  /// In ar, this message translates to:
  /// **'هذا الموعد لم يعد متاحًا. اختر موعدًا آخر.'**
  String get errorSlotUnavailable;

  /// No description provided for @errorBookingConflict.
  ///
  /// In ar, this message translates to:
  /// **'لديك حجز آخر يتعارض مع هذا الموعد.'**
  String get errorBookingConflict;

  /// No description provided for @errorOutsideAvailability.
  ///
  /// In ar, this message translates to:
  /// **'هذا الوقت خارج مواعيد عمل الطبيب.'**
  String get errorOutsideAvailability;

  /// No description provided for @errorLeadTime.
  ///
  /// In ar, this message translates to:
  /// **'لا يمكن الحجز في هذا الوقت القريب. اختر موعدًا لاحقًا.'**
  String get errorLeadTime;

  /// No description provided for @errorTooManyBookings.
  ///
  /// In ar, this message translates to:
  /// **'لديك حجوزات كثيرة مع هذا الطبيب.'**
  String get errorTooManyBookings;

  /// No description provided for @errorInvalidOtp.
  ///
  /// In ar, this message translates to:
  /// **'الرمز غير صحيح أو انتهت صلاحيته.'**
  String get errorInvalidOtp;

  /// No description provided for @errorUploadTooLarge.
  ///
  /// In ar, this message translates to:
  /// **'حجم الملف كبير جدًا.'**
  String get errorUploadTooLarge;

  /// No description provided for @errorUnsupportedFile.
  ///
  /// In ar, this message translates to:
  /// **'نوع الملف غير مدعوم.'**
  String get errorUnsupportedFile;

  /// No description provided for @uploadChoosePhoto.
  ///
  /// In ar, this message translates to:
  /// **'اختر صورة'**
  String get uploadChoosePhoto;

  /// No description provided for @uploadFromCamera.
  ///
  /// In ar, this message translates to:
  /// **'الكاميرا'**
  String get uploadFromCamera;

  /// No description provided for @uploadFromGallery.
  ///
  /// In ar, this message translates to:
  /// **'معرض الصور'**
  String get uploadFromGallery;

  /// No description provided for @uploadProgress.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ الرفع… {percent}%'**
  String uploadProgress(int percent);

  /// No description provided for @semanticDoctorPhoto.
  ///
  /// In ar, this message translates to:
  /// **'صورة الطبيب'**
  String get semanticDoctorPhoto;

  /// No description provided for @semanticRating.
  ///
  /// In ar, this message translates to:
  /// **'التقييم {value} من ٥'**
  String semanticRating(String value);

  /// No description provided for @semanticBack.
  ///
  /// In ar, this message translates to:
  /// **'رجوع'**
  String get semanticBack;

  /// No description provided for @semanticClose.
  ///
  /// In ar, this message translates to:
  /// **'إغلاق'**
  String get semanticClose;

  /// No description provided for @homeGreetingGuest.
  ///
  /// In ar, this message translates to:
  /// **'مرحباً بك في العيادة'**
  String get homeGreetingGuest;

  /// No description provided for @homeLocationAll.
  ///
  /// In ar, this message translates to:
  /// **'كل المدن'**
  String get homeLocationAll;

  /// No description provided for @homeLocationPickerTitle.
  ///
  /// In ar, this message translates to:
  /// **'اختر مدينتك'**
  String get homeLocationPickerTitle;

  /// No description provided for @homeSpecialtiesTitle.
  ///
  /// In ar, this message translates to:
  /// **'التخصصات الطبية'**
  String get homeSpecialtiesTitle;

  /// No description provided for @homeTopDoctorsTitle.
  ///
  /// In ar, this message translates to:
  /// **'أفضل الأطباء الموصى بهم'**
  String get homeTopDoctorsTitle;

  /// No description provided for @homeSeeAllCount.
  ///
  /// In ar, this message translates to:
  /// **'عرض الكل (+{count})'**
  String homeSeeAllCount(int count);

  /// No description provided for @homeCentersTitle.
  ///
  /// In ar, this message translates to:
  /// **'المراكز الطبية والعيادات'**
  String get homeCentersTitle;

  /// No description provided for @homeArticlesTitle.
  ///
  /// In ar, this message translates to:
  /// **'مقالات العيادة الطبية'**
  String get homeArticlesTitle;

  /// No description provided for @homeFeeLabel.
  ///
  /// In ar, this message translates to:
  /// **'قيمة الكشف'**
  String get homeFeeLabel;

  /// No description provided for @homeFeeAmount.
  ///
  /// In ar, this message translates to:
  /// **'{fee} ج.م'**
  String homeFeeAmount(String fee);

  /// No description provided for @homeBookNow.
  ///
  /// In ar, this message translates to:
  /// **'احجز كشف'**
  String get homeBookNow;

  /// No description provided for @homeViewProfile.
  ///
  /// In ar, this message translates to:
  /// **'عرض الملف'**
  String get homeViewProfile;

  /// No description provided for @homeBookingAvailable.
  ///
  /// In ar, this message translates to:
  /// **'الحجز الإلكتروني متاح'**
  String get homeBookingAvailable;

  /// No description provided for @homeContactOnly.
  ///
  /// In ar, this message translates to:
  /// **'التواصل مباشرة مع العيادة'**
  String get homeContactOnly;

  /// No description provided for @homeNoDoctors.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد أطباء في هذه المدينة بعد.'**
  String get homeNoDoctors;

  /// No description provided for @homeNoCenters.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد مراكز أو عيادات في هذه المدينة بعد.'**
  String get homeNoCenters;

  /// No description provided for @homeNoArticles.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد مقالات منشورة حالياً.'**
  String get homeNoArticles;

  /// No description provided for @homeSectionError.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحميل هذا القسم.'**
  String get homeSectionError;

  /// No description provided for @homeArticleCertified.
  ///
  /// In ar, this message translates to:
  /// **'مراجَع طبياً'**
  String get homeArticleCertified;

  /// No description provided for @articleScreenTitle.
  ///
  /// In ar, this message translates to:
  /// **'المقال'**
  String get articleScreenTitle;

  /// No description provided for @articleReviewedBy.
  ///
  /// In ar, this message translates to:
  /// **'راجعه طبياً: {name}'**
  String articleReviewedBy(String name);

  /// No description provided for @articleNoContent.
  ///
  /// In ar, this message translates to:
  /// **'لا يتوفر نص لهذا المقال بعد.'**
  String get articleNoContent;

  /// No description provided for @searchRecentTitle.
  ///
  /// In ar, this message translates to:
  /// **'عمليات البحث الأخيرة'**
  String get searchRecentTitle;

  /// No description provided for @searchClearAll.
  ///
  /// In ar, this message translates to:
  /// **'مسح الكل'**
  String get searchClearAll;

  /// No description provided for @searchRemoveRecent.
  ///
  /// In ar, this message translates to:
  /// **'إزالة من عمليات البحث الأخيرة'**
  String get searchRemoveRecent;

  /// No description provided for @searchBrowseTitle.
  ///
  /// In ar, this message translates to:
  /// **'تصفح حسب التخصص'**
  String get searchBrowseTitle;

  /// No description provided for @searchSuggestionsTitle.
  ///
  /// In ar, this message translates to:
  /// **'اقتراحات'**
  String get searchSuggestionsTitle;

  /// No description provided for @searchSuggestSpecialty.
  ///
  /// In ar, this message translates to:
  /// **'تخصص'**
  String get searchSuggestSpecialty;

  /// No description provided for @searchSuggestCity.
  ///
  /// In ar, this message translates to:
  /// **'مدينة'**
  String get searchSuggestCity;

  /// No description provided for @searchSuggestArea.
  ///
  /// In ar, this message translates to:
  /// **'منطقة'**
  String get searchSuggestArea;

  /// No description provided for @searchSuggestClinic.
  ///
  /// In ar, this message translates to:
  /// **'عيادة أو مركز'**
  String get searchSuggestClinic;

  /// No description provided for @searchResultsCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{لا يوجد أطباء} =1{تم العثور على طبيب واحد} other{تم العثور على {count} طبيب}}'**
  String searchResultsCount(int count);

  /// No description provided for @searchSortLabel.
  ///
  /// In ar, this message translates to:
  /// **'الترتيب'**
  String get searchSortLabel;

  /// No description provided for @searchSortFeatured.
  ///
  /// In ar, this message translates to:
  /// **'الأنسب'**
  String get searchSortFeatured;

  /// No description provided for @searchSortRating.
  ///
  /// In ar, this message translates to:
  /// **'الأعلى تقييماً'**
  String get searchSortRating;

  /// No description provided for @searchSortNewest.
  ///
  /// In ar, this message translates to:
  /// **'الأحدث'**
  String get searchSortNewest;

  /// No description provided for @searchSortFeeAsc.
  ///
  /// In ar, this message translates to:
  /// **'الأقل سعراً'**
  String get searchSortFeeAsc;

  /// No description provided for @searchFilterButton.
  ///
  /// In ar, this message translates to:
  /// **'تصفية متقدمة'**
  String get searchFilterButton;

  /// No description provided for @searchFilterTitle.
  ///
  /// In ar, this message translates to:
  /// **'تصفية النتائج'**
  String get searchFilterTitle;

  /// No description provided for @searchFilterRating.
  ///
  /// In ar, this message translates to:
  /// **'التقييم'**
  String get searchFilterRating;

  /// No description provided for @searchFilterMaxFee.
  ///
  /// In ar, this message translates to:
  /// **'أقصى سعر للكشف'**
  String get searchFilterMaxFee;

  /// No description provided for @searchFilterBooking.
  ///
  /// In ar, this message translates to:
  /// **'الحجز الإلكتروني'**
  String get searchFilterBooking;

  /// No description provided for @searchFilterBookingOnly.
  ///
  /// In ar, this message translates to:
  /// **'المتاحون للحجز الإلكتروني فقط'**
  String get searchFilterBookingOnly;

  /// No description provided for @searchAny.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get searchAny;

  /// No description provided for @searchAnyPrice.
  ///
  /// In ar, this message translates to:
  /// **'أي سعر'**
  String get searchAnyPrice;

  /// No description provided for @searchGenderMale.
  ///
  /// In ar, this message translates to:
  /// **'طبيب'**
  String get searchGenderMale;

  /// No description provided for @searchGenderFemale.
  ///
  /// In ar, this message translates to:
  /// **'طبيبة'**
  String get searchGenderFemale;

  /// No description provided for @searchChipRating.
  ///
  /// In ar, this message translates to:
  /// **'تقييم {value}+'**
  String searchChipRating(String value);

  /// No description provided for @searchChipMaxFee.
  ///
  /// In ar, this message translates to:
  /// **'حتى {fee} ج.م'**
  String searchChipMaxFee(String fee);

  /// No description provided for @searchChipBooking.
  ///
  /// In ar, this message translates to:
  /// **'حجز إلكتروني'**
  String get searchChipBooking;

  /// No description provided for @searchClearField.
  ///
  /// In ar, this message translates to:
  /// **'مسح البحث'**
  String get searchClearField;

  /// No description provided for @searchEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'لم نجد أطباء مطابقين لبحثك'**
  String get searchEmptyTitle;

  /// No description provided for @searchEmptyHint.
  ///
  /// In ar, this message translates to:
  /// **'جرّب تغيير التخصص أو المنطقة أو إزالة بعض عوامل التصفية.'**
  String get searchEmptyHint;

  /// No description provided for @searchClearFilters.
  ///
  /// In ar, this message translates to:
  /// **'مسح الفلاتر'**
  String get searchClearFilters;

  /// No description provided for @searchBookAppointment.
  ///
  /// In ar, this message translates to:
  /// **'احجز موعد كشف'**
  String get searchBookAppointment;

  /// No description provided for @searchCall.
  ///
  /// In ar, this message translates to:
  /// **'اتصال'**
  String get searchCall;

  /// No description provided for @searchYearsShort.
  ///
  /// In ar, this message translates to:
  /// **'{years} سنة خبرة'**
  String searchYearsShort(int years);

  /// No description provided for @navFavorites.
  ///
  /// In ar, this message translates to:
  /// **'المفضلة'**
  String get navFavorites;

  /// No description provided for @favoritesTitle.
  ///
  /// In ar, this message translates to:
  /// **'الأطباء المفضلون'**
  String get favoritesTitle;

  /// No description provided for @favoritesCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{طبيب واحد} =2{طبيبان} few{{count} أطباء} many{{count} طبيباً} other{{count} طبيب}}'**
  String favoritesCount(int count);

  /// No description provided for @favoritesEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'لم تقم بإضافة أطباء للمفضلة بعد'**
  String get favoritesEmptyTitle;

  /// No description provided for @favoritesEmptyBody.
  ///
  /// In ar, this message translates to:
  /// **'أضف الأطباء الذين تفضلهم للوصول إليهم بسهولة لاحقًا.'**
  String get favoritesEmptyBody;

  /// No description provided for @favoritesFindDoctor.
  ///
  /// In ar, this message translates to:
  /// **'البحث عن طبيب'**
  String get favoritesFindDoctor;

  /// No description provided for @favoritesDoctorError.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحميل بيانات هذا الطبيب.'**
  String get favoritesDoctorError;

  /// No description provided for @favoritesLoadError.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحميل قائمة المفضلة.'**
  String get favoritesLoadError;

  /// No description provided for @favoriteAdd.
  ///
  /// In ar, this message translates to:
  /// **'إضافة إلى المفضلة'**
  String get favoriteAdd;

  /// No description provided for @favoriteRemove.
  ///
  /// In ar, this message translates to:
  /// **'إزالة من المفضلة'**
  String get favoriteRemove;

  /// No description provided for @favoriteFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر حفظ التغيير. حاول مرة أخرى.'**
  String get favoriteFailed;

  /// No description provided for @ratingNone.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد تقييمات'**
  String get ratingNone;

  /// No description provided for @navManagement.
  ///
  /// In ar, this message translates to:
  /// **'الإدارة'**
  String get navManagement;

  /// No description provided for @managementTitle.
  ///
  /// In ar, this message translates to:
  /// **'الإدارة'**
  String get managementTitle;

  /// No description provided for @managementStatsTitle.
  ///
  /// In ar, this message translates to:
  /// **'إحصاءاتك'**
  String get managementStatsTitle;

  /// No description provided for @managementStatsPeriod.
  ///
  /// In ar, this message translates to:
  /// **'آخر {days} يوم'**
  String managementStatsPeriod(int days);

  /// No description provided for @statPatients.
  ///
  /// In ar, this message translates to:
  /// **'عدد المرضى'**
  String get statPatients;

  /// No description provided for @statCompletedVisits.
  ///
  /// In ar, this message translates to:
  /// **'زيارات مكتملة'**
  String get statCompletedVisits;

  /// No description provided for @statRating.
  ///
  /// In ar, this message translates to:
  /// **'متوسط التقييم'**
  String get statRating;

  /// No description provided for @statContactRate.
  ///
  /// In ar, this message translates to:
  /// **'معدل التواصل'**
  String get statContactRate;

  /// No description provided for @statViews.
  ///
  /// In ar, this message translates to:
  /// **'مشاهدات الصفحة'**
  String get statViews;

  /// No description provided for @statContacts.
  ///
  /// In ar, this message translates to:
  /// **'مرات التواصل'**
  String get statContacts;

  /// No description provided for @statBookings.
  ///
  /// In ar, this message translates to:
  /// **'حجوزات'**
  String get statBookings;

  /// No description provided for @statBookingsDone.
  ///
  /// In ar, this message translates to:
  /// **'تمت'**
  String get statBookingsDone;

  /// No description provided for @statViewsSub.
  ///
  /// In ar, this message translates to:
  /// **'مشاهدات الصفحة: {count}'**
  String statViewsSub(int count);

  /// No description provided for @managementPortalButton.
  ///
  /// In ar, this message translates to:
  /// **'فتح نظام إدارة العيادة'**
  String get managementPortalButton;

  /// No description provided for @managementPortalFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر فتح نظام الإدارة.'**
  String get managementPortalFailed;

  /// No description provided for @managementModulesTitle.
  ///
  /// In ar, this message translates to:
  /// **'إدارة العيادة'**
  String get managementModulesTitle;

  /// No description provided for @managementClinicsTitle.
  ///
  /// In ar, this message translates to:
  /// **'العيادات'**
  String get managementClinicsTitle;

  /// No description provided for @managementClinicsDesc.
  ///
  /// In ar, this message translates to:
  /// **'إدارة العيادات وأسعار الكشف ومواعيد العمل'**
  String get managementClinicsDesc;

  /// No description provided for @managementAssistantsTitle.
  ///
  /// In ar, this message translates to:
  /// **'المساعدون'**
  String get managementAssistantsTitle;

  /// No description provided for @managementAssistantsDesc.
  ///
  /// In ar, this message translates to:
  /// **'إدارة مساعدي العيادة وصلاحياتهم'**
  String get managementAssistantsDesc;

  /// No description provided for @managementScheduleTitle.
  ///
  /// In ar, this message translates to:
  /// **'الجدول'**
  String get managementScheduleTitle;

  /// No description provided for @managementScheduleDesc.
  ///
  /// In ar, this message translates to:
  /// **'المواعيد وأوقات التوفّر'**
  String get managementScheduleDesc;

  /// No description provided for @managementSaved.
  ///
  /// In ar, this message translates to:
  /// **'تم الحفظ'**
  String get managementSaved;

  /// No description provided for @managementDelete.
  ///
  /// In ar, this message translates to:
  /// **'حذف'**
  String get managementDelete;

  /// No description provided for @managementFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر إتمام العملية. حاول مرة أخرى.'**
  String get managementFailed;

  /// No description provided for @weekday1.
  ///
  /// In ar, this message translates to:
  /// **'الاثنين'**
  String get weekday1;

  /// No description provided for @weekday2.
  ///
  /// In ar, this message translates to:
  /// **'الثلاثاء'**
  String get weekday2;

  /// No description provided for @weekday3.
  ///
  /// In ar, this message translates to:
  /// **'الأربعاء'**
  String get weekday3;

  /// No description provided for @weekday4.
  ///
  /// In ar, this message translates to:
  /// **'الخميس'**
  String get weekday4;

  /// No description provided for @weekday5.
  ///
  /// In ar, this message translates to:
  /// **'الجمعة'**
  String get weekday5;

  /// No description provided for @weekday6.
  ///
  /// In ar, this message translates to:
  /// **'السبت'**
  String get weekday6;

  /// No description provided for @weekday7.
  ///
  /// In ar, this message translates to:
  /// **'الأحد'**
  String get weekday7;

  /// No description provided for @clinicsTitle.
  ///
  /// In ar, this message translates to:
  /// **'العيادات'**
  String get clinicsTitle;

  /// No description provided for @clinicsAdd.
  ///
  /// In ar, this message translates to:
  /// **'إضافة عيادة'**
  String get clinicsAdd;

  /// No description provided for @clinicsEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'لم تُضف أي عيادة بعد'**
  String get clinicsEmptyTitle;

  /// No description provided for @clinicsEmptyBody.
  ///
  /// In ar, this message translates to:
  /// **'أضف عيادتك لتبدأ باستقبال الحجوزات.'**
  String get clinicsEmptyBody;

  /// No description provided for @clinicBadgePrimary.
  ///
  /// In ar, this message translates to:
  /// **'العيادة الرئيسية'**
  String get clinicBadgePrimary;

  /// No description provided for @clinicBadgeOwner.
  ///
  /// In ar, this message translates to:
  /// **'أنشأتها'**
  String get clinicBadgeOwner;

  /// No description provided for @clinicBadgeInactive.
  ///
  /// In ar, this message translates to:
  /// **'معطّلة'**
  String get clinicBadgeInactive;

  /// No description provided for @clinicReady.
  ///
  /// In ar, this message translates to:
  /// **'جاهزة لاستقبال الحجوزات'**
  String get clinicReady;

  /// No description provided for @clinicNotReady.
  ///
  /// In ar, this message translates to:
  /// **'غير جاهزة لاستقبال الحجوزات بعد'**
  String get clinicNotReady;

  /// No description provided for @clinicTermsTitle.
  ///
  /// In ar, this message translates to:
  /// **'شروطي في هذه العيادة'**
  String get clinicTermsTitle;

  /// No description provided for @clinicFeeConsult.
  ///
  /// In ar, this message translates to:
  /// **'سعر الكشف'**
  String get clinicFeeConsult;

  /// No description provided for @clinicFeeFollowup.
  ///
  /// In ar, this message translates to:
  /// **'سعر الاستشارة/المتابعة'**
  String get clinicFeeFollowup;

  /// No description provided for @clinicAcceptBookings.
  ///
  /// In ar, this message translates to:
  /// **'استقبال الحجوزات'**
  String get clinicAcceptBookings;

  /// No description provided for @clinicSaveTerms.
  ///
  /// In ar, this message translates to:
  /// **'حفظ الشروط'**
  String get clinicSaveTerms;

  /// No description provided for @clinicHoursTitle.
  ///
  /// In ar, this message translates to:
  /// **'مواعيد العمل'**
  String get clinicHoursTitle;

  /// No description provided for @clinicHoursHint.
  ///
  /// In ar, this message translates to:
  /// **'حدد مواعيد فتح العيادة لكل يوم. الحجوزات تُولَّد داخل هذه المواعيد فقط.'**
  String get clinicHoursHint;

  /// No description provided for @clinicHoursNone.
  ///
  /// In ar, this message translates to:
  /// **'لم تُحدَّد مواعيد العمل بعد.'**
  String get clinicHoursNone;

  /// No description provided for @clinicHoursFrom.
  ///
  /// In ar, this message translates to:
  /// **'من'**
  String get clinicHoursFrom;

  /// No description provided for @clinicHoursTo.
  ///
  /// In ar, this message translates to:
  /// **'إلى'**
  String get clinicHoursTo;

  /// No description provided for @clinicAddShift.
  ///
  /// In ar, this message translates to:
  /// **'إضافة فترة'**
  String get clinicAddShift;

  /// No description provided for @clinicSaveHours.
  ///
  /// In ar, this message translates to:
  /// **'حفظ المواعيد'**
  String get clinicSaveHours;

  /// No description provided for @clinicInviteTitle.
  ///
  /// In ar, this message translates to:
  /// **'دعوة طبيب'**
  String get clinicInviteTitle;

  /// No description provided for @clinicInvitePhone.
  ///
  /// In ar, this message translates to:
  /// **'رقم هاتف الطبيب'**
  String get clinicInvitePhone;

  /// No description provided for @clinicInviteMessage.
  ///
  /// In ar, this message translates to:
  /// **'رسالة (اختياري)'**
  String get clinicInviteMessage;

  /// No description provided for @clinicInviteSend.
  ///
  /// In ar, this message translates to:
  /// **'إرسال الدعوة'**
  String get clinicInviteSend;

  /// No description provided for @clinicInviteSent.
  ///
  /// In ar, this message translates to:
  /// **'تم إرسال الدعوة'**
  String get clinicInviteSent;

  /// No description provided for @clinicInvitesSent.
  ///
  /// In ar, this message translates to:
  /// **'الدعوات المرسلة'**
  String get clinicInvitesSent;

  /// No description provided for @clinicInvitesNone.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد دعوات مرسلة.'**
  String get clinicInvitesNone;

  /// No description provided for @invitationPending.
  ///
  /// In ar, this message translates to:
  /// **'قيد الانتظار'**
  String get invitationPending;

  /// No description provided for @invitationAccepted.
  ///
  /// In ar, this message translates to:
  /// **'مقبولة'**
  String get invitationAccepted;

  /// No description provided for @invitationDeclined.
  ///
  /// In ar, this message translates to:
  /// **'مرفوضة'**
  String get invitationDeclined;

  /// No description provided for @invitationCancelled.
  ///
  /// In ar, this message translates to:
  /// **'ملغاة'**
  String get invitationCancelled;

  /// No description provided for @clinicFormName.
  ///
  /// In ar, this message translates to:
  /// **'اسم العيادة'**
  String get clinicFormName;

  /// No description provided for @clinicFormAddress.
  ///
  /// In ar, this message translates to:
  /// **'العنوان'**
  String get clinicFormAddress;

  /// No description provided for @clinicFormPhone.
  ///
  /// In ar, this message translates to:
  /// **'هاتف العيادة'**
  String get clinicFormPhone;

  /// No description provided for @clinicFormCreate.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء العيادة'**
  String get clinicFormCreate;

  /// No description provided for @assistantsTitle.
  ///
  /// In ar, this message translates to:
  /// **'المساعدون'**
  String get assistantsTitle;

  /// No description provided for @assistantsAdd.
  ///
  /// In ar, this message translates to:
  /// **'إضافة مساعد'**
  String get assistantsAdd;

  /// No description provided for @assistantsEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'لم يتم إضافة أي مساعد بعد'**
  String get assistantsEmptyTitle;

  /// No description provided for @assistantsEmptyBody.
  ///
  /// In ar, this message translates to:
  /// **'أضف مساعدًا ليتولى الحجوزات نيابةً عنك، وحدد ما يُسمح له به.'**
  String get assistantsEmptyBody;

  /// No description provided for @assistantAllClinics.
  ///
  /// In ar, this message translates to:
  /// **'كل العيادات'**
  String get assistantAllClinics;

  /// No description provided for @assistantInactive.
  ///
  /// In ar, this message translates to:
  /// **'غير نشط'**
  String get assistantInactive;

  /// No description provided for @assistantPermissions.
  ///
  /// In ar, this message translates to:
  /// **'الصلاحيات'**
  String get assistantPermissions;

  /// No description provided for @assistantPermissionsCount.
  ///
  /// In ar, this message translates to:
  /// **'{count} صلاحية'**
  String assistantPermissionsCount(int count);

  /// No description provided for @assistantRevoke.
  ///
  /// In ar, this message translates to:
  /// **'سحب الوصول'**
  String get assistantRevoke;

  /// No description provided for @assistantRevokeConfirm.
  ///
  /// In ar, this message translates to:
  /// **'سحب وصول هذا المساعد إلى «{clinic}»؟'**
  String assistantRevokeConfirm(String clinic);

  /// No description provided for @assistantFormName.
  ///
  /// In ar, this message translates to:
  /// **'اسم المساعد'**
  String get assistantFormName;

  /// No description provided for @assistantFormPhone.
  ///
  /// In ar, this message translates to:
  /// **'رقم الهاتف'**
  String get assistantFormPhone;

  /// No description provided for @assistantFormNotes.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظات (اختياري)'**
  String get assistantFormNotes;

  /// No description provided for @assistantFormClinic.
  ///
  /// In ar, this message translates to:
  /// **'العيادة'**
  String get assistantFormClinic;

  /// No description provided for @assistantCreate.
  ///
  /// In ar, this message translates to:
  /// **'إضافة المساعد'**
  String get assistantCreate;

  /// No description provided for @flag_can_view_bookings.
  ///
  /// In ar, this message translates to:
  /// **'عرض الحجوزات'**
  String get flag_can_view_bookings;

  /// No description provided for @flag_can_create_bookings.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء حجوزات'**
  String get flag_can_create_bookings;

  /// No description provided for @flag_can_update_bookings.
  ///
  /// In ar, this message translates to:
  /// **'تعديل الحجوزات'**
  String get flag_can_update_bookings;

  /// No description provided for @flag_can_cancel_bookings.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء الحجوزات'**
  String get flag_can_cancel_bookings;

  /// No description provided for @flag_can_manage_schedule.
  ///
  /// In ar, this message translates to:
  /// **'إدارة الجدول'**
  String get flag_can_manage_schedule;

  /// No description provided for @flag_can_view_patient_phone.
  ///
  /// In ar, this message translates to:
  /// **'رؤية هاتف المريض'**
  String get flag_can_view_patient_phone;

  /// No description provided for @flag_can_create_patient_next_visit.
  ///
  /// In ar, this message translates to:
  /// **'حجز زيارة تالية للمريض'**
  String get flag_can_create_patient_next_visit;

  /// No description provided for @flag_can_request_duration_verification.
  ///
  /// In ar, this message translates to:
  /// **'طلب توثيق مدة الزيارة'**
  String get flag_can_request_duration_verification;

  /// No description provided for @flag_can_review_payment_proofs.
  ///
  /// In ar, this message translates to:
  /// **'مراجعة إثباتات الدفع'**
  String get flag_can_review_payment_proofs;

  /// No description provided for @scheduleTitle.
  ///
  /// In ar, this message translates to:
  /// **'الجدول'**
  String get scheduleTitle;

  /// No description provided for @scheduleTabBookings.
  ///
  /// In ar, this message translates to:
  /// **'المواعيد'**
  String get scheduleTabBookings;

  /// No description provided for @scheduleTabAvailability.
  ///
  /// In ar, this message translates to:
  /// **'أوقات التوفّر'**
  String get scheduleTabAvailability;

  /// No description provided for @scheduleView.
  ///
  /// In ar, this message translates to:
  /// **'العرض'**
  String get scheduleView;

  /// No description provided for @scheduleViewUpcoming.
  ///
  /// In ar, this message translates to:
  /// **'القادمة'**
  String get scheduleViewUpcoming;

  /// No description provided for @scheduleViewAll.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get scheduleViewAll;

  /// No description provided for @scheduleDate.
  ///
  /// In ar, this message translates to:
  /// **'يوم محدد'**
  String get scheduleDate;

  /// No description provided for @scheduleDateAny.
  ///
  /// In ar, this message translates to:
  /// **'كل الأيام'**
  String get scheduleDateAny;

  /// No description provided for @scheduleStatus.
  ///
  /// In ar, this message translates to:
  /// **'الحالة'**
  String get scheduleStatus;

  /// No description provided for @scheduleStatusAll.
  ///
  /// In ar, this message translates to:
  /// **'كل الحالات'**
  String get scheduleStatusAll;

  /// No description provided for @scheduleCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{لا مواعيد} =1{موعد واحد} =2{موعدان} few{{count} مواعيد} other{{count} موعد}}'**
  String scheduleCount(int count);

  /// No description provided for @scheduleEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد مواعيد.'**
  String get scheduleEmpty;

  /// No description provided for @scheduleEmptyHint.
  ///
  /// In ar, this message translates to:
  /// **'جرّب تغيير العرض أو الحالة أو اليوم.'**
  String get scheduleEmptyHint;

  /// No description provided for @scheduleConfirm.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد'**
  String get scheduleConfirm;

  /// No description provided for @scheduleComplete.
  ///
  /// In ar, this message translates to:
  /// **'اكتملت'**
  String get scheduleComplete;

  /// No description provided for @scheduleNoShow.
  ///
  /// In ar, this message translates to:
  /// **'لم يحضر'**
  String get scheduleNoShow;

  /// No description provided for @scheduleCancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء الموعد'**
  String get scheduleCancel;

  /// No description provided for @scheduleCancelReason.
  ///
  /// In ar, this message translates to:
  /// **'سبب الإلغاء (اختياري)'**
  String get scheduleCancelReason;

  /// No description provided for @scheduleNoShowHint.
  ///
  /// In ar, this message translates to:
  /// **'خيار «لم يحضر» يظهر بعد مرور موعد الكشف بعشر دقائق.'**
  String get scheduleNoShowHint;

  /// No description provided for @scheduleUpdated.
  ///
  /// In ar, this message translates to:
  /// **'تم تحديث الموعد'**
  String get scheduleUpdated;

  /// No description provided for @windowsAdd.
  ///
  /// In ar, this message translates to:
  /// **'إضافة فترة توفّر'**
  String get windowsAdd;

  /// No description provided for @windowsEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لم تحدد أوقات توفّر بعد.'**
  String get windowsEmpty;

  /// No description provided for @windowsEmptyHint.
  ///
  /// In ar, this message translates to:
  /// **'أضف الأيام والساعات التي تستقبل فيها المرضى.'**
  String get windowsEmptyHint;

  /// No description provided for @windowMinutes.
  ///
  /// In ar, this message translates to:
  /// **'{minutes} دقيقة للموعد'**
  String windowMinutes(int minutes);

  /// No description provided for @windowDeleteConfirm.
  ///
  /// In ar, this message translates to:
  /// **'حذف فترة التوفّر هذه؟'**
  String get windowDeleteConfirm;

  /// No description provided for @windowFormWeekday.
  ///
  /// In ar, this message translates to:
  /// **'اليوم'**
  String get windowFormWeekday;

  /// No description provided for @windowFormClinic.
  ///
  /// In ar, this message translates to:
  /// **'العيادة'**
  String get windowFormClinic;

  /// No description provided for @windowFormDuration.
  ///
  /// In ar, this message translates to:
  /// **'مدة الموعد (بالدقائق)'**
  String get windowFormDuration;

  /// No description provided for @windowCreate.
  ///
  /// In ar, this message translates to:
  /// **'إضافة'**
  String get windowCreate;

  /// No description provided for @statusCancelledByPatient.
  ///
  /// In ar, this message translates to:
  /// **'ألغاه المريض'**
  String get statusCancelledByPatient;

  /// No description provided for @statusCancelledByClinic.
  ///
  /// In ar, this message translates to:
  /// **'ألغته العيادة'**
  String get statusCancelledByClinic;

  /// No description provided for @scheduleDuration.
  ///
  /// In ar, this message translates to:
  /// **'{minutes} دقيقة'**
  String scheduleDuration(int minutes);

  /// No description provided for @scheduleDatePick.
  ///
  /// In ar, this message translates to:
  /// **'اختر اليوم'**
  String get scheduleDatePick;

  /// No description provided for @blockClinicHoursNotSet.
  ///
  /// In ar, this message translates to:
  /// **'لم تُحدَّد مواعيد عمل العيادة بعد'**
  String get blockClinicHoursNotSet;

  /// No description provided for @blockBookingDisabled.
  ///
  /// In ar, this message translates to:
  /// **'استقبال الحجوزات الإلكترونية متوقف في شروطك'**
  String get blockBookingDisabled;

  /// No description provided for @blockNoAvailabilityWindows.
  ///
  /// In ar, this message translates to:
  /// **'لم تحدد أوقات توفّرك بعد (من الجدول ← أوقات التوفّر)'**
  String get blockNoAvailabilityWindows;

  /// No description provided for @dpTitle.
  ///
  /// In ar, this message translates to:
  /// **'الملف المهني'**
  String get dpTitle;

  /// No description provided for @dpEdit.
  ///
  /// In ar, this message translates to:
  /// **'تعديل'**
  String get dpEdit;

  /// No description provided for @dpSaved.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ الملف المهني'**
  String get dpSaved;

  /// No description provided for @dpSentForReview.
  ///
  /// In ar, this message translates to:
  /// **'بعض التغييرات أُرسلت لمراجعة الإدارة قبل أن تظهر.'**
  String get dpSentForReview;

  /// No description provided for @dpReviewNote.
  ///
  /// In ar, this message translates to:
  /// **'يراجع تغيير هذا الحقل من الإدارة قبل تطبيقه.'**
  String get dpReviewNote;

  /// No description provided for @dpInvalidNumber.
  ///
  /// In ar, this message translates to:
  /// **'أدخل رقمًا صحيحًا'**
  String get dpInvalidNumber;

  /// No description provided for @dpNothingChanged.
  ///
  /// In ar, this message translates to:
  /// **'لم تغيّر شيئًا.'**
  String get dpNothingChanged;

  /// No description provided for @dpSectionBasic.
  ///
  /// In ar, this message translates to:
  /// **'المعلومات الأساسية'**
  String get dpSectionBasic;

  /// No description provided for @dpSectionProfessional.
  ///
  /// In ar, this message translates to:
  /// **'المعلومات المهنية'**
  String get dpSectionProfessional;

  /// No description provided for @dpSectionBio.
  ///
  /// In ar, this message translates to:
  /// **'النبذة والرؤية'**
  String get dpSectionBio;

  /// No description provided for @dpSectionExperience.
  ///
  /// In ar, this message translates to:
  /// **'الخبرات'**
  String get dpSectionExperience;

  /// No description provided for @dpSectionQualifications.
  ///
  /// In ar, this message translates to:
  /// **'المؤهلات والشهادات'**
  String get dpSectionQualifications;

  /// No description provided for @dpSectionServices.
  ///
  /// In ar, this message translates to:
  /// **'الخدمات والأسعار'**
  String get dpSectionServices;

  /// No description provided for @dpSectionContact.
  ///
  /// In ar, this message translates to:
  /// **'التواصل'**
  String get dpSectionContact;

  /// No description provided for @dpSectionLinks.
  ///
  /// In ar, this message translates to:
  /// **'الروابط وحسابات التواصل'**
  String get dpSectionLinks;

  /// No description provided for @dpSectionSearch.
  ///
  /// In ar, this message translates to:
  /// **'الظهور في نتائج البحث'**
  String get dpSectionSearch;

  /// No description provided for @dpEducationTitle.
  ///
  /// In ar, this message translates to:
  /// **'المؤهلات العلمية'**
  String get dpEducationTitle;

  /// No description provided for @dpCertificatesTitle.
  ///
  /// In ar, this message translates to:
  /// **'الشهادات'**
  String get dpCertificatesTitle;

  /// No description provided for @dpCertPublic.
  ///
  /// In ar, this message translates to:
  /// **'ظاهرة للمرضى'**
  String get dpCertPublic;

  /// No description provided for @dpServiceInactive.
  ///
  /// In ar, this message translates to:
  /// **'غير مفعّلة'**
  String get dpServiceInactive;

  /// No description provided for @dpSpecializations.
  ///
  /// In ar, this message translates to:
  /// **'التخصصات'**
  String get dpSpecializations;

  /// No description provided for @dpPrimarySpec.
  ///
  /// In ar, this message translates to:
  /// **'الرئيسي'**
  String get dpPrimarySpec;

  /// No description provided for @dpStatusDraft.
  ///
  /// In ar, this message translates to:
  /// **'مسودة'**
  String get dpStatusDraft;

  /// No description provided for @dpStatusPending.
  ///
  /// In ar, this message translates to:
  /// **'قيد المراجعة'**
  String get dpStatusPending;

  /// No description provided for @dpStatusApproved.
  ///
  /// In ar, this message translates to:
  /// **'معتمد'**
  String get dpStatusApproved;

  /// No description provided for @dpStatusRejected.
  ///
  /// In ar, this message translates to:
  /// **'مرفوض'**
  String get dpStatusRejected;

  /// No description provided for @dpRejectionReason.
  ///
  /// In ar, this message translates to:
  /// **'سبب الرفض'**
  String get dpRejectionReason;

  /// No description provided for @dpAccountTile.
  ///
  /// In ar, this message translates to:
  /// **'بيانات الحساب'**
  String get dpAccountTile;

  /// No description provided for @dpAccountTileHint.
  ///
  /// In ar, this message translates to:
  /// **'الاسم الأول واسم العائلة والبريد الإلكتروني'**
  String get dpAccountTileHint;

  /// No description provided for @dpOpenLink.
  ///
  /// In ar, this message translates to:
  /// **'فتح الرابط'**
  String get dpOpenLink;

  /// No description provided for @dpLinkFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر فتح الرابط.'**
  String get dpLinkFailed;

  /// No description provided for @dpField_full_name_ar.
  ///
  /// In ar, this message translates to:
  /// **'الاسم بالعربية'**
  String get dpField_full_name_ar;

  /// No description provided for @dpField_full_name_en.
  ///
  /// In ar, this message translates to:
  /// **'الاسم بالإنجليزية'**
  String get dpField_full_name_en;

  /// No description provided for @dpField_display_title.
  ///
  /// In ar, this message translates to:
  /// **'اللقب (د. / أ.د.)'**
  String get dpField_display_title;

  /// No description provided for @dpField_gender.
  ///
  /// In ar, this message translates to:
  /// **'النوع'**
  String get dpField_gender;

  /// No description provided for @dpField_city.
  ///
  /// In ar, this message translates to:
  /// **'المحافظة'**
  String get dpField_city;

  /// No description provided for @dpField_area.
  ///
  /// In ar, this message translates to:
  /// **'المنطقة'**
  String get dpField_area;

  /// No description provided for @dpField_professional_title_ar.
  ///
  /// In ar, this message translates to:
  /// **'المسمى المهني بالعربية'**
  String get dpField_professional_title_ar;

  /// No description provided for @dpField_professional_title_en.
  ///
  /// In ar, this message translates to:
  /// **'المسمى المهني بالإنجليزية'**
  String get dpField_professional_title_en;

  /// No description provided for @dpField_academic_degree_ar.
  ///
  /// In ar, this message translates to:
  /// **'الدرجة العلمية'**
  String get dpField_academic_degree_ar;

  /// No description provided for @dpField_years_of_experience.
  ///
  /// In ar, this message translates to:
  /// **'سنوات الخبرة'**
  String get dpField_years_of_experience;

  /// No description provided for @dpField_default_consultation_fee.
  ///
  /// In ar, this message translates to:
  /// **'سعر الكشف الافتراضي'**
  String get dpField_default_consultation_fee;

  /// No description provided for @dpField_bio_ar.
  ///
  /// In ar, this message translates to:
  /// **'نبذة تعريفية بالعربية'**
  String get dpField_bio_ar;

  /// No description provided for @dpField_bio_en.
  ///
  /// In ar, this message translates to:
  /// **'نبذة تعريفية بالإنجليزية'**
  String get dpField_bio_en;

  /// No description provided for @dpField_vision_ar.
  ///
  /// In ar, this message translates to:
  /// **'الرؤية الطبية أو الرسالة المهنية'**
  String get dpField_vision_ar;

  /// No description provided for @dpField_current_positions_ar.
  ///
  /// In ar, this message translates to:
  /// **'المناصب الحالية'**
  String get dpField_current_positions_ar;

  /// No description provided for @dpField_past_positions_ar.
  ///
  /// In ar, this message translates to:
  /// **'المناصب السابقة'**
  String get dpField_past_positions_ar;

  /// No description provided for @dpField_certifications_ar.
  ///
  /// In ar, this message translates to:
  /// **'الشهادات / الترخيص الطبي'**
  String get dpField_certifications_ar;

  /// No description provided for @dpField_fellowships_ar.
  ///
  /// In ar, this message translates to:
  /// **'الزمالات والدبلومات'**
  String get dpField_fellowships_ar;

  /// No description provided for @dpField_phone.
  ///
  /// In ar, this message translates to:
  /// **'رقم الهاتف'**
  String get dpField_phone;

  /// No description provided for @dpField_whatsapp.
  ///
  /// In ar, this message translates to:
  /// **'واتساب'**
  String get dpField_whatsapp;

  /// No description provided for @dpField_website.
  ///
  /// In ar, this message translates to:
  /// **'الموقع الإلكتروني'**
  String get dpField_website;

  /// No description provided for @dpField_external_booking_url.
  ///
  /// In ar, this message translates to:
  /// **'رابط الحجز الخارجي'**
  String get dpField_external_booking_url;

  /// No description provided for @dpField_google_maps_url.
  ///
  /// In ar, this message translates to:
  /// **'رابط خرائط جوجل'**
  String get dpField_google_maps_url;

  /// No description provided for @dpField_facebook.
  ///
  /// In ar, this message translates to:
  /// **'فيسبوك'**
  String get dpField_facebook;

  /// No description provided for @dpField_instagram.
  ///
  /// In ar, this message translates to:
  /// **'إنستجرام'**
  String get dpField_instagram;

  /// No description provided for @dpField_linkedin.
  ///
  /// In ar, this message translates to:
  /// **'لينكد إن'**
  String get dpField_linkedin;

  /// No description provided for @dpField_youtube.
  ///
  /// In ar, this message translates to:
  /// **'يوتيوب'**
  String get dpField_youtube;

  /// No description provided for @dpField_tiktok.
  ///
  /// In ar, this message translates to:
  /// **'تيك توك'**
  String get dpField_tiktok;

  /// No description provided for @dpField_seo_title.
  ///
  /// In ar, this message translates to:
  /// **'عنوان الصفحة في البحث'**
  String get dpField_seo_title;

  /// No description provided for @dpField_seo_description.
  ///
  /// In ar, this message translates to:
  /// **'وصف الصفحة في البحث'**
  String get dpField_seo_description;

  /// No description provided for @ddStatExperience.
  ///
  /// In ar, this message translates to:
  /// **'سنوات الخبرة'**
  String get ddStatExperience;

  /// No description provided for @ddStatYears.
  ///
  /// In ar, this message translates to:
  /// **'{years} سنة'**
  String ddStatYears(int years);

  /// No description provided for @ddStatRating.
  ///
  /// In ar, this message translates to:
  /// **'التقييم'**
  String get ddStatRating;

  /// No description provided for @ddStatFee.
  ///
  /// In ar, this message translates to:
  /// **'الكشف يبدأ من'**
  String get ddStatFee;

  /// No description provided for @ddStatClinics.
  ///
  /// In ar, this message translates to:
  /// **'العيادات'**
  String get ddStatClinics;

  /// No description provided for @ddMoney.
  ///
  /// In ar, this message translates to:
  /// **'{amount} ج.م'**
  String ddMoney(String amount);

  /// No description provided for @ddShowMore.
  ///
  /// In ar, this message translates to:
  /// **'عرض المزيد'**
  String get ddShowMore;

  /// No description provided for @ddShowLess.
  ///
  /// In ar, this message translates to:
  /// **'عرض أقل'**
  String get ddShowLess;

  /// No description provided for @ddServices.
  ///
  /// In ar, this message translates to:
  /// **'الخدمات'**
  String get ddServices;

  /// No description provided for @ddBookAtClinic.
  ///
  /// In ar, this message translates to:
  /// **'احجز موعد'**
  String get ddBookAtClinic;

  /// No description provided for @ddOpenLocation.
  ///
  /// In ar, this message translates to:
  /// **'فتح الموقع'**
  String get ddOpenLocation;

  /// No description provided for @ddPhoneOnly.
  ///
  /// In ar, this message translates to:
  /// **'الحجز عبر الهاتف فقط'**
  String get ddPhoneOnly;

  /// No description provided for @ddLinksTitle.
  ///
  /// In ar, this message translates to:
  /// **'الموقع والروابط'**
  String get ddLinksTitle;

  /// No description provided for @ddMapLink.
  ///
  /// In ar, this message translates to:
  /// **'الموقع على الخريطة'**
  String get ddMapLink;

  /// No description provided for @ddNextAvailable.
  ///
  /// In ar, this message translates to:
  /// **'أقرب موعد متاح'**
  String get ddNextAvailable;

  /// No description provided for @ddNoSlotsShort.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد مواعيد متاحة حاليًا'**
  String get ddNoSlotsShort;

  /// No description provided for @ddReviewsMore.
  ///
  /// In ar, this message translates to:
  /// **'عرض المزيد من التقييمات'**
  String get ddReviewsMore;

  /// No description provided for @ddReviewVerified.
  ///
  /// In ar, this message translates to:
  /// **'زيارة مؤكدة'**
  String get ddReviewVerified;

  /// No description provided for @ddReviewPatient.
  ///
  /// In ar, this message translates to:
  /// **'مريض'**
  String get ddReviewPatient;

  /// No description provided for @ddReviewsFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحميل التقييمات.'**
  String get ddReviewsFailed;

  /// No description provided for @ddReviewsMoreFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحميل المزيد من التقييمات.'**
  String get ddReviewsMoreFailed;

  /// No description provided for @ddBackTooltip.
  ///
  /// In ar, this message translates to:
  /// **'رجوع'**
  String get ddBackTooltip;

  /// No description provided for @bkChooseClinic.
  ///
  /// In ar, this message translates to:
  /// **'اختر العيادة'**
  String get bkChooseClinic;

  /// No description provided for @bkChooseClinicHint.
  ///
  /// In ar, this message translates to:
  /// **'يعمل الطبيب في أكثر من عيادة. اختر العيادة التي تناسبك.'**
  String get bkChooseClinicHint;

  /// No description provided for @bkChangeClinic.
  ///
  /// In ar, this message translates to:
  /// **'تغيير'**
  String get bkChangeClinic;

  /// No description provided for @bkSlotsCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{موعد واحد} =2{موعدان} few{{count} مواعيد} many{{count} موعدًا} other{{count} موعد}}'**
  String bkSlotsCount(int count);

  /// No description provided for @bkPickTimeHint.
  ///
  /// In ar, this message translates to:
  /// **'اختر وقتًا لإتمام الحجز'**
  String get bkPickTimeHint;

  /// No description provided for @bkTimezoneNote.
  ///
  /// In ar, this message translates to:
  /// **'المواعيد معروضة بتوقيت العيادة.'**
  String get bkTimezoneNote;

  /// No description provided for @bkSlotUnavailable.
  ///
  /// In ar, this message translates to:
  /// **'غير متاح'**
  String get bkSlotUnavailable;

  /// No description provided for @bkPaymentRequired.
  ///
  /// In ar, this message translates to:
  /// **'تطلب هذه العيادة دفع الرسوم مسبقًا.'**
  String get bkPaymentRequired;

  /// No description provided for @bkSignInToBook.
  ///
  /// In ar, this message translates to:
  /// **'سجّل الدخول لتأكيد الحجز'**
  String get bkSignInToBook;

  /// No description provided for @bkViewBooking.
  ///
  /// In ar, this message translates to:
  /// **'عرض تفاصيل الحجز'**
  String get bkViewBooking;

  /// No description provided for @bkDone.
  ///
  /// In ar, this message translates to:
  /// **'تم'**
  String get bkDone;

  /// No description provided for @bkDoctor.
  ///
  /// In ar, this message translates to:
  /// **'الطبيب'**
  String get bkDoctor;

  /// No description provided for @bkDuration.
  ///
  /// In ar, this message translates to:
  /// **'{minutes} دقيقة'**
  String bkDuration(int minutes);

  /// No description provided for @bkDurationLabel.
  ///
  /// In ar, this message translates to:
  /// **'المدة'**
  String get bkDurationLabel;

  /// No description provided for @bkClose.
  ///
  /// In ar, this message translates to:
  /// **'إغلاق'**
  String get bkClose;

  /// No description provided for @bkTime.
  ///
  /// In ar, this message translates to:
  /// **'الوقت'**
  String get bkTime;

  /// No description provided for @bkUnconfirmedTitle.
  ///
  /// In ar, this message translates to:
  /// **'لم نتمكّن من تأكيد حجزك'**
  String get bkUnconfirmedTitle;

  /// No description provided for @bkUnconfirmedBody.
  ///
  /// In ar, this message translates to:
  /// **'انقطع الاتصال قبل أن يصلنا رد الخادم، لذلك ربما تم الحجز بالفعل. تحقّق من حجوزاتك قبل أن تحاول الحجز مرة أخرى.'**
  String get bkUnconfirmedBody;

  /// No description provided for @bkUnconfirmedNotFound.
  ///
  /// In ar, this message translates to:
  /// **'لم نجد هذا الموعد في حجوزاتك حتى الآن، لكن هذا لا يعني بالضرورة أنه لم يُحجز. تحقّق مرة أخرى بعد قليل، أو من صفحة حجوزاتي، قبل أن تحجز موعدًا آخر.'**
  String get bkUnconfirmedNotFound;

  /// No description provided for @bkUnconfirmedCheck.
  ///
  /// In ar, this message translates to:
  /// **'تحقّق من حجوزاتي'**
  String get bkUnconfirmedCheck;

  /// No description provided for @bkUnconfirmedCheckAgain.
  ///
  /// In ar, this message translates to:
  /// **'تحقّق مرة أخرى'**
  String get bkUnconfirmedCheckAgain;

  /// No description provided for @bkUnconfirmedOpenBookings.
  ///
  /// In ar, this message translates to:
  /// **'فتح حجوزاتي'**
  String get bkUnconfirmedOpenBookings;

  /// No description provided for @bkUnconfirmedBookAnyway.
  ///
  /// In ar, this message translates to:
  /// **'اختيار موعد آخر'**
  String get bkUnconfirmedBookAnyway;

  /// No description provided for @bkUnconfirmedFoundTitle.
  ///
  /// In ar, this message translates to:
  /// **'وجدنا حجزك'**
  String get bkUnconfirmedFoundTitle;

  /// No description provided for @bkBookedAfterClose.
  ///
  /// In ar, this message translates to:
  /// **'تم تأكيد حجزك مع {doctor}.'**
  String bkBookedAfterClose(String doctor);

  /// No description provided for @bkUnconfirmedAfterClose.
  ///
  /// In ar, this message translates to:
  /// **'لم نتمكّن من تأكيد حجزك مع {doctor}. تحقّق من حجوزاتك قبل أن تحجز مرة أخرى.'**
  String bkUnconfirmedAfterClose(String doctor);

  /// No description provided for @bkNotBookedAfterClose.
  ///
  /// In ar, this message translates to:
  /// **'لم يتم حجز موعدك مع {doctor}: {reason}'**
  String bkNotBookedAfterClose(String doctor, String reason);

  /// No description provided for @bkVerifyPhoneTitle.
  ///
  /// In ar, this message translates to:
  /// **'أكّد رقم هاتفك لإتمام الحجز'**
  String get bkVerifyPhoneTitle;

  /// No description provided for @bkVerifyPhoneBody.
  ///
  /// In ar, this message translates to:
  /// **'يتطلب الحجز رقم هاتف مؤكَّدًا. سنرسل رمز تحقق إلى {phone}.'**
  String bkVerifyPhoneBody(String phone);

  /// No description provided for @bkVerifyPhoneAction.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد رقم الهاتف'**
  String get bkVerifyPhoneAction;

  /// No description provided for @errorDoctorBusy.
  ///
  /// In ar, this message translates to:
  /// **'الطبيب محجوز في هذا الوقت. اختر موعدًا آخر.'**
  String get errorDoctorBusy;

  /// No description provided for @mbSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'تابع مواعيدك الطبية بسهولة'**
  String get mbSubtitle;

  /// No description provided for @mbTabCancelled.
  ///
  /// In ar, this message translates to:
  /// **'الملغاة'**
  String get mbTabCancelled;

  /// No description provided for @mbNextAppointment.
  ///
  /// In ar, this message translates to:
  /// **'موعدك القادم'**
  String get mbNextAppointment;

  /// No description provided for @mbMoreUpcoming.
  ///
  /// In ar, this message translates to:
  /// **'مواعيد قادمة أخرى'**
  String get mbMoreUpcoming;

  /// No description provided for @mbViewDetails.
  ///
  /// In ar, this message translates to:
  /// **'عرض تفاصيل الحجز'**
  String get mbViewDetails;

  /// No description provided for @mbFindDoctor.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن طبيب'**
  String get mbFindDoctor;

  /// No description provided for @mbEmptyUpcomingTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد حجوزات قادمة'**
  String get mbEmptyUpcomingTitle;

  /// No description provided for @mbEmptyUpcomingBody.
  ///
  /// In ar, this message translates to:
  /// **'احجز موعدك الطبي بسهولة مع الطبيب المناسب.'**
  String get mbEmptyUpcomingBody;

  /// No description provided for @mbEmptyPastTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد حجوزات سابقة'**
  String get mbEmptyPastTitle;

  /// No description provided for @mbEmptyPastBody.
  ///
  /// In ar, this message translates to:
  /// **'ستظهر هنا زياراتك بعد انتهاء مواعيدها.'**
  String get mbEmptyPastBody;

  /// No description provided for @mbEmptyCancelledTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد حجوزات ملغاة'**
  String get mbEmptyCancelledTitle;

  /// No description provided for @mbEmptyCancelledBody.
  ///
  /// In ar, this message translates to:
  /// **'أي حجز يُلغى سيظهر هنا.'**
  String get mbEmptyCancelledBody;

  /// No description provided for @mbErrorTitle.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحميل حجوزاتك'**
  String get mbErrorTitle;

  /// No description provided for @mbErrorBody.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ أثناء تحميل الحجوزات. حاول مرة أخرى.'**
  String get mbErrorBody;

  /// No description provided for @mbOfflineBody.
  ///
  /// In ar, this message translates to:
  /// **'تحقق من اتصالك بالإنترنت ثم حاول مرة أخرى.'**
  String get mbOfflineBody;

  /// No description provided for @mbNow.
  ///
  /// In ar, this message translates to:
  /// **'الآن'**
  String get mbNow;

  /// No description provided for @mbInMinutes.
  ///
  /// In ar, this message translates to:
  /// **'بعد {count, plural, =1{دقيقة} =2{دقيقتين} few{{count} دقائق} many{{count} دقيقة} other{{count} دقيقة}}'**
  String mbInMinutes(int count);

  /// No description provided for @mbInHours.
  ///
  /// In ar, this message translates to:
  /// **'بعد {count, plural, =1{ساعة} =2{ساعتين} few{{count} ساعات} many{{count} ساعة} other{{count} ساعة}}'**
  String mbInHours(int count);

  /// No description provided for @mbInDays.
  ///
  /// In ar, this message translates to:
  /// **'بعد {count, plural, =1{يوم} =2{يومين} few{{count} أيام} many{{count} يومًا} other{{count} يوم}}'**
  String mbInDays(int count);

  /// No description provided for @bdTitle.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل الحجز'**
  String get bdTitle;

  /// No description provided for @bdYourAppointment.
  ///
  /// In ar, this message translates to:
  /// **'موعدك'**
  String get bdYourAppointment;

  /// No description provided for @bdInfoTitle.
  ///
  /// In ar, this message translates to:
  /// **'معلومات الحجز'**
  String get bdInfoTitle;

  /// No description provided for @bdSpecialty.
  ///
  /// In ar, this message translates to:
  /// **'التخصص'**
  String get bdSpecialty;

  /// No description provided for @bdDate.
  ///
  /// In ar, this message translates to:
  /// **'التاريخ'**
  String get bdDate;

  /// No description provided for @bdFee.
  ///
  /// In ar, this message translates to:
  /// **'رسوم الزيارة'**
  String get bdFee;

  /// No description provided for @bdReason.
  ///
  /// In ar, this message translates to:
  /// **'سبب الزيارة'**
  String get bdReason;

  /// No description provided for @bdNotes.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظاتك للطبيب'**
  String get bdNotes;

  /// No description provided for @bdPayment.
  ///
  /// In ar, this message translates to:
  /// **'الدفع'**
  String get bdPayment;

  /// No description provided for @bdPayNotRequired.
  ///
  /// In ar, this message translates to:
  /// **'لا يتطلب دفعًا مسبقًا'**
  String get bdPayNotRequired;

  /// No description provided for @bdPayProofPending.
  ///
  /// In ar, this message translates to:
  /// **'بانتظار إثبات الدفع'**
  String get bdPayProofPending;

  /// No description provided for @bdPayProofUploaded.
  ///
  /// In ar, this message translates to:
  /// **'تم رفع إثبات الدفع'**
  String get bdPayProofUploaded;

  /// No description provided for @bdPayAccepted.
  ///
  /// In ar, this message translates to:
  /// **'تم قبول الدفع'**
  String get bdPayAccepted;

  /// No description provided for @bdPayRejected.
  ///
  /// In ar, this message translates to:
  /// **'لم يُقبل إثبات الدفع'**
  String get bdPayRejected;

  /// No description provided for @bdVisitConsultation.
  ///
  /// In ar, this message translates to:
  /// **'كشف'**
  String get bdVisitConsultation;

  /// No description provided for @bdVisitProcedure.
  ///
  /// In ar, this message translates to:
  /// **'إجراء طبي'**
  String get bdVisitProcedure;

  /// No description provided for @bdVisitCustom.
  ///
  /// In ar, this message translates to:
  /// **'زيارة'**
  String get bdVisitCustom;

  /// No description provided for @bdClinicTitle.
  ///
  /// In ar, this message translates to:
  /// **'العيادة والموقع'**
  String get bdClinicTitle;

  /// No description provided for @bdTimelineTitle.
  ///
  /// In ar, this message translates to:
  /// **'حالة الحجز'**
  String get bdTimelineTitle;

  /// No description provided for @bdStepBooked.
  ///
  /// In ar, this message translates to:
  /// **'تم الحجز'**
  String get bdStepBooked;

  /// No description provided for @bdStepAwaiting.
  ///
  /// In ar, this message translates to:
  /// **'بانتظار تأكيد العيادة'**
  String get bdStepAwaiting;

  /// No description provided for @bdStepConfirmed.
  ///
  /// In ar, this message translates to:
  /// **'تم تأكيد الحجز'**
  String get bdStepConfirmed;

  /// No description provided for @bdStepAppointment.
  ///
  /// In ar, this message translates to:
  /// **'موعد الكشف'**
  String get bdStepAppointment;

  /// No description provided for @bdStepCompleted.
  ///
  /// In ar, this message translates to:
  /// **'تمت الزيارة'**
  String get bdStepCompleted;

  /// No description provided for @bdStepNoShow.
  ///
  /// In ar, this message translates to:
  /// **'لم يتم الحضور'**
  String get bdStepNoShow;

  /// No description provided for @bdStepCancelledByPatient.
  ///
  /// In ar, this message translates to:
  /// **'ألغيتَ هذا الحجز'**
  String get bdStepCancelledByPatient;

  /// No description provided for @bdStepCancelledByClinic.
  ///
  /// In ar, this message translates to:
  /// **'ألغت العيادة هذا الحجز'**
  String get bdStepCancelledByClinic;

  /// No description provided for @bdStepExpired.
  ///
  /// In ar, this message translates to:
  /// **'انتهت صلاحية الحجز'**
  String get bdStepExpired;

  /// No description provided for @bdStepRescheduled.
  ///
  /// In ar, this message translates to:
  /// **'تم تغيير هذا الموعد'**
  String get bdStepRescheduled;

  /// No description provided for @bdCancelBefore.
  ///
  /// In ar, this message translates to:
  /// **'يمكنك إلغاء الحجز حتى قبل موعدك بـ{count, plural, =1{ساعة} =2{ساعتين} few{{count} ساعات} many{{count} ساعة} other{{count} ساعة}}.'**
  String bdCancelBefore(int count);

  /// No description provided for @bdCancelClosed.
  ///
  /// In ar, this message translates to:
  /// **'انتهت مهلة الإلغاء الإلكتروني. للإلغاء تواصل مع العيادة.'**
  String get bdCancelClosed;

  /// No description provided for @bdCancellationReason.
  ///
  /// In ar, this message translates to:
  /// **'سبب الإلغاء'**
  String get bdCancellationReason;

  /// No description provided for @bdCancelKeep.
  ///
  /// In ar, this message translates to:
  /// **'تراجع'**
  String get bdCancelKeep;

  /// No description provided for @bdCancelConfirm.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء الحجز'**
  String get bdCancelConfirm;

  /// No description provided for @bdBookAgain.
  ///
  /// In ar, this message translates to:
  /// **'احجز موعدًا آخر'**
  String get bdBookAgain;

  /// No description provided for @bdBookNew.
  ///
  /// In ar, this message translates to:
  /// **'احجز موعدًا جديدًا'**
  String get bdBookNew;

  /// No description provided for @bdCallClinic.
  ///
  /// In ar, this message translates to:
  /// **'اتصال بالعيادة'**
  String get bdCallClinic;

  /// No description provided for @bdViewDoctor.
  ///
  /// In ar, this message translates to:
  /// **'عرض صفحة الطبيب'**
  String get bdViewDoctor;

  /// No description provided for @hmSearchHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن طبيب أو تخصص'**
  String get hmSearchHint;

  /// No description provided for @hmQuickDoctors.
  ///
  /// In ar, this message translates to:
  /// **'كل الأطباء'**
  String get hmQuickDoctors;

  /// No description provided for @hmQuickSpecialties.
  ///
  /// In ar, this message translates to:
  /// **'التخصصات'**
  String get hmQuickSpecialties;

  /// No description provided for @hmQuickOnline.
  ///
  /// In ar, this message translates to:
  /// **'حجز إلكتروني'**
  String get hmQuickOnline;

  /// No description provided for @hmQuickLowestFee.
  ///
  /// In ar, this message translates to:
  /// **'الأقل سعرًا'**
  String get hmQuickLowestFee;

  /// No description provided for @hmRecommendedTitle.
  ///
  /// In ar, this message translates to:
  /// **'أطباء مقترحون'**
  String get hmRecommendedTitle;

  /// No description provided for @hmAllSpecialties.
  ///
  /// In ar, this message translates to:
  /// **'كل التخصصات'**
  String get hmAllSpecialties;

  /// No description provided for @hmSpecialtyDoctors.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{لا يوجد أطباء بعد} =1{طبيب واحد} =2{طبيبان} few{{count} أطباء} many{{count} طبيبًا} other{{count} طبيب}}'**
  String hmSpecialtyDoctors(int count);

  /// No description provided for @hmBookNow.
  ///
  /// In ar, this message translates to:
  /// **'احجز الآن'**
  String get hmBookNow;

  /// No description provided for @hmViewProfile.
  ///
  /// In ar, this message translates to:
  /// **'عرض الملف'**
  String get hmViewProfile;

  /// No description provided for @hmOnlineBooking.
  ///
  /// In ar, this message translates to:
  /// **'حجز إلكتروني'**
  String get hmOnlineBooking;

  /// No description provided for @hmPhoneBooking.
  ///
  /// In ar, this message translates to:
  /// **'حجز عبر الهاتف'**
  String get hmPhoneBooking;

  /// No description provided for @hmSeeAllDoctors.
  ///
  /// In ar, this message translates to:
  /// **'عرض كل الأطباء'**
  String get hmSeeAllDoctors;

  /// No description provided for @hmClinicDoctors.
  ///
  /// In ar, this message translates to:
  /// **'عرض الأطباء'**
  String get hmClinicDoctors;

  /// No description provided for @hmLoadErrorTitle.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحميل البيانات'**
  String get hmLoadErrorTitle;

  /// No description provided for @hmLoadErrorBody.
  ///
  /// In ar, this message translates to:
  /// **'تحقق من اتصالك بالإنترنت ثم حاول مرة أخرى.'**
  String get hmLoadErrorBody;

  /// No description provided for @hmGuestTitle.
  ///
  /// In ar, this message translates to:
  /// **'سجّل الدخول لتجربة أفضل'**
  String get hmGuestTitle;

  /// No description provided for @hmJoinCta.
  ///
  /// In ar, this message translates to:
  /// **'هل أنت طبيب؟ انضم إلى العيادة'**
  String get hmJoinCta;

  /// No description provided for @acSectionAccount.
  ///
  /// In ar, this message translates to:
  /// **'الحساب'**
  String get acSectionAccount;

  /// No description provided for @acSectionSettings.
  ///
  /// In ar, this message translates to:
  /// **'الإعدادات'**
  String get acSectionSettings;

  /// No description provided for @acPhoneVerified.
  ///
  /// In ar, this message translates to:
  /// **'رقم الهاتف موثّق'**
  String get acPhoneVerified;

  /// No description provided for @acPhoneUnverified.
  ///
  /// In ar, this message translates to:
  /// **'رقم الهاتف غير موثّق'**
  String get acPhoneUnverified;

  /// No description provided for @acVerifyNow.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد الرقم'**
  String get acVerifyNow;

  /// No description provided for @acJoinNow.
  ///
  /// In ar, this message translates to:
  /// **'انضم الآن'**
  String get acJoinNow;

  /// No description provided for @acLanguageSheetTitle.
  ///
  /// In ar, this message translates to:
  /// **'اختر اللغة'**
  String get acLanguageSheetTitle;

  /// No description provided for @accountAppearance.
  ///
  /// In ar, this message translates to:
  /// **'المظهر'**
  String get accountAppearance;

  /// No description provided for @accountThemeSystem.
  ///
  /// In ar, this message translates to:
  /// **'تلقائي'**
  String get accountThemeSystem;

  /// No description provided for @accountThemeLight.
  ///
  /// In ar, this message translates to:
  /// **'فاتح'**
  String get accountThemeLight;

  /// No description provided for @accountThemeDark.
  ///
  /// In ar, this message translates to:
  /// **'داكن'**
  String get accountThemeDark;

  /// No description provided for @acAppearanceSheetTitle.
  ///
  /// In ar, this message translates to:
  /// **'اختر المظهر'**
  String get acAppearanceSheetTitle;

  /// No description provided for @acGuestTitle.
  ///
  /// In ar, this message translates to:
  /// **'مرحباً بك'**
  String get acGuestTitle;

  /// No description provided for @acUnreadBadge.
  ///
  /// In ar, this message translates to:
  /// **'{count} جديد'**
  String acUnreadBadge(int count);

  /// No description provided for @pfPersonalDetails.
  ///
  /// In ar, this message translates to:
  /// **'المعلومات الشخصية'**
  String get pfPersonalDetails;

  /// No description provided for @pfContactDetails.
  ///
  /// In ar, this message translates to:
  /// **'بيانات التواصل'**
  String get pfContactDetails;

  /// No description provided for @pfPhoneReadOnly.
  ///
  /// In ar, this message translates to:
  /// **'رقم الهاتف هو وسيلة تسجيل الدخول، ولا يمكن تغييره من هنا.'**
  String get pfPhoneReadOnly;

  /// No description provided for @pfSaveChanges.
  ///
  /// In ar, this message translates to:
  /// **'حفظ التغييرات'**
  String get pfSaveChanges;

  /// No description provided for @pfReadOnly.
  ///
  /// In ar, this message translates to:
  /// **'للعرض فقط'**
  String get pfReadOnly;

  /// No description provided for @ntToday.
  ///
  /// In ar, this message translates to:
  /// **'اليوم'**
  String get ntToday;

  /// No description provided for @ntYesterday.
  ///
  /// In ar, this message translates to:
  /// **'أمس'**
  String get ntYesterday;

  /// No description provided for @ntEarlier.
  ///
  /// In ar, this message translates to:
  /// **'أقدم'**
  String get ntEarlier;

  /// No description provided for @ntUnreadCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{إشعار واحد غير مقروء} =2{إشعاران غير مقروءين} few{{count} إشعارات غير مقروءة} many{{count} إشعارًا غير مقروء} other{{count} إشعار غير مقروء}}'**
  String ntUnreadCount(int count);

  /// No description provided for @ntAllRead.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد إشعارات غير مقروءة'**
  String get ntAllRead;

  /// No description provided for @ntEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد إشعارات'**
  String get ntEmptyTitle;

  /// No description provided for @ntEmptyBody.
  ///
  /// In ar, this message translates to:
  /// **'سنخبرك هنا بكل جديد يتعلق بحجوزاتك.'**
  String get ntEmptyBody;

  /// No description provided for @ntErrorTitle.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحميل الإشعارات'**
  String get ntErrorTitle;

  /// No description provided for @ntErrorBody.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ أثناء التحميل. حاول مرة أخرى.'**
  String get ntErrorBody;

  /// No description provided for @ntOffline.
  ///
  /// In ar, this message translates to:
  /// **'تحقق من اتصالك بالإنترنت ثم حاول مرة أخرى.'**
  String get ntOffline;

  /// No description provided for @ntLoadOlder.
  ///
  /// In ar, this message translates to:
  /// **'عرض الإشعارات الأقدم'**
  String get ntLoadOlder;

  /// No description provided for @ntUnread.
  ///
  /// In ar, this message translates to:
  /// **'غير مقروء'**
  String get ntUnread;

  /// No description provided for @ntUpdateFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحديث الإشعارات. حاول مرة أخرى.'**
  String get ntUpdateFailed;

  /// No description provided for @ntRefreshFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحديث القائمة.'**
  String get ntRefreshFailed;

  /// No description provided for @auShowPassword.
  ///
  /// In ar, this message translates to:
  /// **'إظهار كلمة المرور'**
  String get auShowPassword;

  /// No description provided for @auHidePassword.
  ///
  /// In ar, this message translates to:
  /// **'إخفاء كلمة المرور'**
  String get auHidePassword;

  /// No description provided for @auReadPolicy.
  ///
  /// In ar, this message translates to:
  /// **'قراءة'**
  String get auReadPolicy;

  /// No description provided for @auForgotBody.
  ///
  /// In ar, this message translates to:
  /// **'أدخل رقم هاتفك المسجّل لإرسال رمز إعادة تعيين كلمة المرور.'**
  String get auForgotBody;

  /// No description provided for @auLogoLabel.
  ///
  /// In ar, this message translates to:
  /// **'شعار العيادة'**
  String get auLogoLabel;

  /// No description provided for @auPoliciesRetry.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحميل الشروط. حاول مرة أخرى.'**
  String get auPoliciesRetry;

  /// No description provided for @mhTitle.
  ///
  /// In ar, this message translates to:
  /// **'التاريخ الطبي'**
  String get mhTitle;

  /// No description provided for @mhSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'ملخص حالتك الحالية وسجل زياراتك ووصفاتك.'**
  String get mhSubtitle;

  /// No description provided for @mhSummaryTitle.
  ///
  /// In ar, this message translates to:
  /// **'الملخص الطبي'**
  String get mhSummaryTitle;

  /// No description provided for @mhSummaryNote.
  ///
  /// In ar, this message translates to:
  /// **'يظهر بجانب كل عنصر مَن أضافه. ما تضيفه بنفسك لا يُعد تشخيصًا طبيًا.'**
  String get mhSummaryNote;

  /// No description provided for @mhConditionsTitle.
  ///
  /// In ar, this message translates to:
  /// **'الحالات الحالية'**
  String get mhConditionsTitle;

  /// No description provided for @mhAddCondition.
  ///
  /// In ar, this message translates to:
  /// **'إضافة حالة'**
  String get mhAddCondition;

  /// No description provided for @mhNoConditions.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد حالات مسجّلة.'**
  String get mhNoConditions;

  /// No description provided for @mhPastConditions.
  ///
  /// In ar, this message translates to:
  /// **'حالات سابقة ({count})'**
  String mhPastConditions(int count);

  /// No description provided for @mhMedicationsTitle.
  ///
  /// In ar, this message translates to:
  /// **'الأدوية / العلاجات الحالية'**
  String get mhMedicationsTitle;

  /// No description provided for @mhAddMedication.
  ///
  /// In ar, this message translates to:
  /// **'إضافة دواء'**
  String get mhAddMedication;

  /// No description provided for @mhNoMedications.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد أدوية مسجّلة.'**
  String get mhNoMedications;

  /// No description provided for @mhPastMedications.
  ///
  /// In ar, this message translates to:
  /// **'أدوية سابقة ({count})'**
  String mhPastMedications(int count);

  /// No description provided for @mhPrescriptionsTitle.
  ///
  /// In ar, this message translates to:
  /// **'آخر الروشتات'**
  String get mhPrescriptionsTitle;

  /// No description provided for @mhNoPrescriptions.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد روشتات.'**
  String get mhNoPrescriptions;

  /// No description provided for @mhHistoryTitle.
  ///
  /// In ar, this message translates to:
  /// **'التاريخ المرضي'**
  String get mhHistoryTitle;

  /// No description provided for @mhAddRecord.
  ///
  /// In ar, this message translates to:
  /// **'إضافة سجل طبي'**
  String get mhAddRecord;

  /// No description provided for @mhNoRecords.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد سجلات طبية بعد.'**
  String get mhNoRecords;

  /// No description provided for @mhDiagnosedOn.
  ///
  /// In ar, this message translates to:
  /// **'تاريخ التشخيص: {date}'**
  String mhDiagnosedOn(String date);

  /// No description provided for @mhStartedOn.
  ///
  /// In ar, this message translates to:
  /// **'منذ {date}'**
  String mhStartedOn(String date);

  /// No description provided for @mhStatusResolved.
  ///
  /// In ar, this message translates to:
  /// **'تم الشفاء'**
  String get mhStatusResolved;

  /// No description provided for @mhStatusStopped.
  ///
  /// In ar, this message translates to:
  /// **'متوقف'**
  String get mhStatusStopped;

  /// No description provided for @mhStatusSuperseded.
  ///
  /// In ar, this message translates to:
  /// **'تغيّرت الجرعة'**
  String get mhStatusSuperseded;

  /// No description provided for @mhDoctorConfirmed.
  ///
  /// In ar, this message translates to:
  /// **'مؤكَّد من الطبيب'**
  String get mhDoctorConfirmed;

  /// No description provided for @mhResolve.
  ///
  /// In ar, this message translates to:
  /// **'تم الشفاء منها'**
  String get mhResolve;

  /// No description provided for @mhReactivate.
  ///
  /// In ar, this message translates to:
  /// **'ما زالت مستمرة'**
  String get mhReactivate;

  /// No description provided for @mhStop.
  ///
  /// In ar, this message translates to:
  /// **'إيقاف الدواء'**
  String get mhStop;

  /// No description provided for @mhRestart.
  ///
  /// In ar, this message translates to:
  /// **'استئناف الدواء'**
  String get mhRestart;

  /// No description provided for @mhChangeDose.
  ///
  /// In ar, this message translates to:
  /// **'تغيير الجرعة'**
  String get mhChangeDose;

  /// No description provided for @mhActions.
  ///
  /// In ar, this message translates to:
  /// **'خيارات'**
  String get mhActions;

  /// No description provided for @mhKindPrescription.
  ///
  /// In ar, this message translates to:
  /// **'روشتة'**
  String get mhKindPrescription;

  /// No description provided for @mhKindLabReport.
  ///
  /// In ar, this message translates to:
  /// **'تقرير تحاليل'**
  String get mhKindLabReport;

  /// No description provided for @mhKindImaging.
  ///
  /// In ar, this message translates to:
  /// **'أشعة'**
  String get mhKindImaging;

  /// No description provided for @mhKindOther.
  ///
  /// In ar, this message translates to:
  /// **'ملف'**
  String get mhKindOther;

  /// No description provided for @mhConditionLabel.
  ///
  /// In ar, this message translates to:
  /// **'اسم الحالة'**
  String get mhConditionLabel;

  /// No description provided for @mhConditionHint.
  ///
  /// In ar, this message translates to:
  /// **'مثال: ضغط الدم المرتفع'**
  String get mhConditionHint;

  /// No description provided for @mhDiagnosedAt.
  ///
  /// In ar, this message translates to:
  /// **'تاريخ التشخيص (اختياري)'**
  String get mhDiagnosedAt;

  /// No description provided for @mhPickDate.
  ///
  /// In ar, this message translates to:
  /// **'اختر التاريخ'**
  String get mhPickDate;

  /// No description provided for @mhClearDate.
  ///
  /// In ar, this message translates to:
  /// **'مسح التاريخ'**
  String get mhClearDate;

  /// No description provided for @mhMedicationName.
  ///
  /// In ar, this message translates to:
  /// **'اسم الدواء'**
  String get mhMedicationName;

  /// No description provided for @mhDosage.
  ///
  /// In ar, this message translates to:
  /// **'الجرعة (اختياري)'**
  String get mhDosage;

  /// No description provided for @mhDosageHint.
  ///
  /// In ar, this message translates to:
  /// **'مثال: ٥٠٠ مجم'**
  String get mhDosageHint;

  /// No description provided for @mhInstructions.
  ///
  /// In ar, this message translates to:
  /// **'طريقة الاستخدام (اختياري)'**
  String get mhInstructions;

  /// No description provided for @mhInstructionsHint.
  ///
  /// In ar, this message translates to:
  /// **'مثال: قرص بعد الإفطار'**
  String get mhInstructionsHint;

  /// No description provided for @mhNote.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظة (اختياري)'**
  String get mhNote;

  /// No description provided for @mhRecordDescription.
  ///
  /// In ar, this message translates to:
  /// **'ماذا حدث؟'**
  String get mhRecordDescription;

  /// No description provided for @mhRecordDescriptionHint.
  ///
  /// In ar, this message translates to:
  /// **'الأعراض، التشخيص، وما قيل لك في الزيارة.'**
  String get mhRecordDescriptionHint;

  /// No description provided for @mhRecordDate.
  ///
  /// In ar, this message translates to:
  /// **'تاريخ الزيارة'**
  String get mhRecordDate;

  /// No description provided for @mhTreatment.
  ///
  /// In ar, this message translates to:
  /// **'العلاج'**
  String get mhTreatment;

  /// No description provided for @mhFieldRequired.
  ///
  /// In ar, this message translates to:
  /// **'هذا الحقل مطلوب.'**
  String get mhFieldRequired;

  /// No description provided for @mhTooLong.
  ///
  /// In ar, this message translates to:
  /// **'النص أطول من المسموح ({max} حرفًا).'**
  String mhTooLong(int max);

  /// No description provided for @mhRecordTitle.
  ///
  /// In ar, this message translates to:
  /// **'السجل الطبي'**
  String get mhRecordTitle;

  /// No description provided for @mhDescription.
  ///
  /// In ar, this message translates to:
  /// **'الوصف'**
  String get mhDescription;

  /// No description provided for @mhAttachments.
  ///
  /// In ar, this message translates to:
  /// **'المرفقات'**
  String get mhAttachments;

  /// No description provided for @mhAttachmentCount.
  ///
  /// In ar, this message translates to:
  /// **'مرفقات: {count}'**
  String mhAttachmentCount(int count);

  /// No description provided for @mhAmendments.
  ///
  /// In ar, this message translates to:
  /// **'التصحيحات'**
  String get mhAmendments;

  /// No description provided for @mhAmend.
  ///
  /// In ar, this message translates to:
  /// **'إضافة تصحيح'**
  String get mhAmend;

  /// No description provided for @mhAmendedBadge.
  ///
  /// In ar, this message translates to:
  /// **'مُصحَّح'**
  String get mhAmendedBadge;

  /// No description provided for @mhAmendmentOf.
  ///
  /// In ar, this message translates to:
  /// **'تصحيح لسجل سابق'**
  String get mhAmendmentOf;

  /// No description provided for @mhEdit.
  ///
  /// In ar, this message translates to:
  /// **'تعديل'**
  String get mhEdit;

  /// No description provided for @mhDelete.
  ///
  /// In ar, this message translates to:
  /// **'حذف'**
  String get mhDelete;

  /// No description provided for @mhDeleteConfirmTitle.
  ///
  /// In ar, this message translates to:
  /// **'حذف هذا السجل؟'**
  String get mhDeleteConfirmTitle;

  /// No description provided for @mhDeleteConfirmBody.
  ///
  /// In ar, this message translates to:
  /// **'سيُحذف السجل من تاريخك الطبي ولا يمكن التراجع عن ذلك.'**
  String get mhDeleteConfirmBody;

  /// No description provided for @mhDeleted.
  ///
  /// In ar, this message translates to:
  /// **'تم حذف السجل.'**
  String get mhDeleted;

  /// No description provided for @mhLocked.
  ///
  /// In ar, this message translates to:
  /// **'هذا السجل مقفل ولا يمكن تعديله.'**
  String get mhLocked;

  /// No description provided for @mhViewBooking.
  ///
  /// In ar, this message translates to:
  /// **'عرض الحجز'**
  String get mhViewBooking;

  /// No description provided for @mhRecordGone.
  ///
  /// In ar, this message translates to:
  /// **'لم يعد هذا السجل متاحًا.'**
  String get mhRecordGone;

  /// No description provided for @mhCannotPreview.
  ///
  /// In ar, this message translates to:
  /// **'لا يمكن عرض هذا النوع من الملفات داخل التطبيق.'**
  String get mhCannotPreview;

  /// No description provided for @mhOpenRecord.
  ///
  /// In ar, this message translates to:
  /// **'عرض السجل'**
  String get mhOpenRecord;

  /// No description provided for @mhSectionError.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحميل هذا القسم.'**
  String get mhSectionError;

  /// No description provided for @mhSaved.
  ///
  /// In ar, this message translates to:
  /// **'تم الحفظ.'**
  String get mhSaved;
}

class _LDelegate extends LocalizationsDelegate<L> {
  const _LDelegate();

  @override
  Future<L> load(Locale locale) {
    return SynchronousFuture<L>(lookupL(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_LDelegate old) => false;
}

L lookupL(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return LAr();
    case 'en':
      return LEn();
  }

  throw FlutterError(
    'L.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
