import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_bn.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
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
    Locale('bn'),
    Locale('en'),
  ];

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullName;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get phoneNumber;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get signUp;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @signInToContinue.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue'**
  String get signInToContinue;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create your account'**
  String get createAccount;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @noAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get noAccount;

  /// No description provided for @haveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get haveAccount;

  /// No description provided for @signUpAsHajji.
  ///
  /// In en, this message translates to:
  /// **'Sign up as Hajji'**
  String get signUpAsHajji;

  /// No description provided for @signUpAsLeader.
  ///
  /// In en, this message translates to:
  /// **'Sign up as Leader'**
  String get signUpAsLeader;

  /// No description provided for @resetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get resetPassword;

  /// No description provided for @resetHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your email and we will send you a link to reset your password.'**
  String get resetHint;

  /// No description provided for @sendResetLink.
  ///
  /// In en, this message translates to:
  /// **'Send reset link'**
  String get sendResetLink;

  /// No description provided for @backToSignIn.
  ///
  /// In en, this message translates to:
  /// **'Back to sign in'**
  String get backToSignIn;

  /// No description provided for @resetLinkSent.
  ///
  /// In en, this message translates to:
  /// **'Reset link sent. Check your email.'**
  String get resetLinkSent;

  /// No description provided for @group.
  ///
  /// In en, this message translates to:
  /// **'Group'**
  String get group;

  /// No description provided for @myGroup.
  ///
  /// In en, this message translates to:
  /// **'My group'**
  String get myGroup;

  /// No description provided for @groupLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load your group.'**
  String get groupLoadFailed;

  /// No description provided for @joinCode.
  ///
  /// In en, this message translates to:
  /// **'Join code'**
  String get joinCode;

  /// No description provided for @copyCode.
  ///
  /// In en, this message translates to:
  /// **'Copy code'**
  String get copyCode;

  /// No description provided for @codeCopied.
  ///
  /// In en, this message translates to:
  /// **'Code copied.'**
  String get codeCopied;

  /// No description provided for @somethingWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong.'**
  String get somethingWrong;

  /// No description provided for @createGroupHint.
  ///
  /// In en, this message translates to:
  /// **'Create your group and share its code with your Hajjis.'**
  String get createGroupHint;

  /// No description provided for @joinGroupHint.
  ///
  /// In en, this message translates to:
  /// **'Enter the code your group leader gave you.'**
  String get joinGroupHint;

  /// No description provided for @groupName.
  ///
  /// In en, this message translates to:
  /// **'Group name'**
  String get groupName;

  /// No description provided for @createGroup.
  ///
  /// In en, this message translates to:
  /// **'Create group'**
  String get createGroup;

  /// No description provided for @joinGroup.
  ///
  /// In en, this message translates to:
  /// **'Join group'**
  String get joinGroup;

  /// No description provided for @createYourGroup.
  ///
  /// In en, this message translates to:
  /// **'Create your group'**
  String get createYourGroup;

  /// No description provided for @joinYourGroup.
  ///
  /// In en, this message translates to:
  /// **'Join your group'**
  String get joinYourGroup;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @mapLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load the map.'**
  String get mapLoadFailed;

  /// No description provided for @noZonesYet.
  ///
  /// In en, this message translates to:
  /// **'No zones yet'**
  String get noZonesYet;

  /// No description provided for @alertsOff.
  ///
  /// In en, this message translates to:
  /// **'alerts off'**
  String get alertsOff;

  /// No description provided for @alertsStarting.
  ///
  /// In en, this message translates to:
  /// **'alerts starting'**
  String get alertsStarting;

  /// No description provided for @alertsFailed.
  ///
  /// In en, this message translates to:
  /// **'alerts failed'**
  String get alertsFailed;

  /// No description provided for @noOneSharing.
  ///
  /// In en, this message translates to:
  /// **'No Hajji is sharing yet'**
  String get noOneSharing;

  /// No description provided for @shareTitle.
  ///
  /// In en, this message translates to:
  /// **'Share your location?'**
  String get shareTitle;

  /// No description provided for @shareBody.
  ///
  /// In en, this message translates to:
  /// **'Your group leader will see where you are. Allow location access when asked.'**
  String get shareBody;

  /// No description provided for @notNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get notNow;

  /// No description provided for @continueAction.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueAction;

  /// No description provided for @waitingFirstUpdate.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the first update'**
  String get waitingFirstUpdate;

  /// No description provided for @starting.
  ///
  /// In en, this message translates to:
  /// **'Starting...'**
  String get starting;

  /// No description provided for @leaderCannotSee.
  ///
  /// In en, this message translates to:
  /// **'Your group leader cannot see where you are.'**
  String get leaderCannotSee;

  /// No description provided for @locationSharing.
  ///
  /// In en, this message translates to:
  /// **'Location sharing'**
  String get locationSharing;

  /// No description provided for @on.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get on;

  /// No description provided for @off.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get off;

  /// No description provided for @stopSharing.
  ///
  /// In en, this message translates to:
  /// **'Stop sharing'**
  String get stopSharing;

  /// No description provided for @startSharing.
  ///
  /// In en, this message translates to:
  /// **'Start sharing'**
  String get startSharing;

  /// No description provided for @allowAllTheTime.
  ///
  /// In en, this message translates to:
  /// **'Allow location all the time so zone alerts work.'**
  String get allowAllTheTime;

  /// No description provided for @allow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get allow;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @map.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get map;

  /// No description provided for @zones.
  ///
  /// In en, this message translates to:
  /// **'Zones'**
  String get zones;

  /// No description provided for @alerts.
  ///
  /// In en, this message translates to:
  /// **'Alerts'**
  String get alerts;

  /// No description provided for @more.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get more;

  /// No description provided for @tasks.
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get tasks;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @leader.
  ///
  /// In en, this message translates to:
  /// **'Leader'**
  String get leader;

  /// No description provided for @hajji.
  ///
  /// In en, this message translates to:
  /// **'Hajji'**
  String get hajji;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @zoneName.
  ///
  /// In en, this message translates to:
  /// **'Zone name'**
  String get zoneName;

  /// No description provided for @addZone.
  ///
  /// In en, this message translates to:
  /// **'Add zone'**
  String get addZone;

  /// No description provided for @newZone.
  ///
  /// In en, this message translates to:
  /// **'New zone'**
  String get newZone;

  /// No description provided for @editZone.
  ///
  /// In en, this message translates to:
  /// **'Edit zone'**
  String get editZone;

  /// No description provided for @saveZone.
  ///
  /// In en, this message translates to:
  /// **'Save zone'**
  String get saveZone;

  /// No description provided for @deleteZone.
  ///
  /// In en, this message translates to:
  /// **'Delete zone'**
  String get deleteZone;

  /// No description provided for @deleteZoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this zone?'**
  String get deleteZoneTitle;

  /// No description provided for @cannotUndo.
  ///
  /// In en, this message translates to:
  /// **'This cannot be undone.'**
  String get cannotUndo;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @radius.
  ///
  /// In en, this message translates to:
  /// **'Radius'**
  String get radius;

  /// No description provided for @tapMapToPlace.
  ///
  /// In en, this message translates to:
  /// **'Tap the map to place the zone'**
  String get tapMapToPlace;

  /// No description provided for @zoneSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the zone.'**
  String get zoneSaveFailed;

  /// No description provided for @zonesLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load zones.'**
  String get zonesLoadFailed;

  /// No description provided for @noAlertsYet.
  ///
  /// In en, this message translates to:
  /// **'No alerts yet'**
  String get noAlertsYet;

  /// No description provided for @alertsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load alerts.'**
  String get alertsLoadFailed;

  /// No description provided for @tapToSeeLocation.
  ///
  /// In en, this message translates to:
  /// **'Tap to see the location'**
  String get tapToSeeLocation;

  /// No description provided for @checklist.
  ///
  /// In en, this message translates to:
  /// **'Checklist'**
  String get checklist;

  /// No description provided for @addTask.
  ///
  /// In en, this message translates to:
  /// **'Add task'**
  String get addTask;

  /// No description provided for @noTasksYet.
  ///
  /// In en, this message translates to:
  /// **'No tasks yet'**
  String get noTasksYet;

  /// No description provided for @tasksLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load tasks.'**
  String get tasksLoadFailed;

  /// No description provided for @noHajjiJoined.
  ///
  /// In en, this message translates to:
  /// **'No Hajji has joined yet'**
  String get noHajjiJoined;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @notDone.
  ///
  /// In en, this message translates to:
  /// **'Not done'**
  String get notDone;

  /// No description provided for @editTask.
  ///
  /// In en, this message translates to:
  /// **'Edit task'**
  String get editTask;

  /// No description provided for @newTask.
  ///
  /// In en, this message translates to:
  /// **'New task'**
  String get newTask;

  /// No description provided for @task.
  ///
  /// In en, this message translates to:
  /// **'Task'**
  String get task;

  /// No description provided for @saveTask.
  ///
  /// In en, this message translates to:
  /// **'Save task'**
  String get saveTask;

  /// No description provided for @deleteTask.
  ///
  /// In en, this message translates to:
  /// **'Delete task'**
  String get deleteTask;

  /// No description provided for @deleteTaskTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this task?'**
  String get deleteTaskTitle;

  /// No description provided for @deleteTaskBody.
  ///
  /// In en, this message translates to:
  /// **'Who has done it is deleted too.'**
  String get deleteTaskBody;

  /// No description provided for @taskSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the task.'**
  String get taskSaveFailed;

  /// No description provided for @askForHelp.
  ///
  /// In en, this message translates to:
  /// **'Ask for help'**
  String get askForHelp;

  /// No description provided for @sending.
  ///
  /// In en, this message translates to:
  /// **'Sending...'**
  String get sending;

  /// No description provided for @sosSent.
  ///
  /// In en, this message translates to:
  /// **'SOS sent'**
  String get sosSent;

  /// No description provided for @leaderHasLocation.
  ///
  /// In en, this message translates to:
  /// **'Your leader has your location.'**
  String get leaderHasLocation;

  /// No description provided for @sosNotSent.
  ///
  /// In en, this message translates to:
  /// **'SOS not sent'**
  String get sosNotSent;

  /// No description provided for @callLeader.
  ///
  /// In en, this message translates to:
  /// **'If it is urgent, call your leader.'**
  String get callLeader;

  /// No description provided for @sendSosTitle.
  ///
  /// In en, this message translates to:
  /// **'Send SOS?'**
  String get sendSosTitle;

  /// No description provided for @leaderWillGetLocation.
  ///
  /// In en, this message translates to:
  /// **'Your leader will get your location.'**
  String get leaderWillGetLocation;

  /// No description provided for @sendSos.
  ///
  /// In en, this message translates to:
  /// **'Send SOS'**
  String get sendSos;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @justNow.
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get justNow;

  /// No description provided for @hajjiCount.
  ///
  /// In en, this message translates to:
  /// **'Hajjis: {count} of {max}'**
  String hajjiCount(int count, int max);

  /// No description provided for @zonesSummary.
  ///
  /// In en, this message translates to:
  /// **'{count} zones, {status}'**
  String zonesSummary(int count, String status);

  /// No description provided for @alertsOnFor.
  ///
  /// In en, this message translates to:
  /// **'alerts on for {count}'**
  String alertsOnFor(int count);

  /// No description provided for @sharingCount.
  ///
  /// In en, this message translates to:
  /// **'{count} sharing'**
  String sharingCount(int count);

  /// No description provided for @zoneCount.
  ///
  /// In en, this message translates to:
  /// **'{count} of {max}'**
  String zoneCount(int count, int max);

  /// No description provided for @doneOf.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} done'**
  String doneOf(int done, int total);

  /// No description provided for @membersDone.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} done'**
  String membersDone(int done, int total);

  /// No description provided for @lastUpdate.
  ///
  /// In en, this message translates to:
  /// **'Last update {time} ({ago})'**
  String lastUpdate(String time, String ago);

  /// No description provided for @lastSent.
  ///
  /// In en, this message translates to:
  /// **'Last sent {time}. Updates every {seconds} seconds.'**
  String lastSent(String time, int seconds);

  /// No description provided for @minutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} min ago'**
  String minutesAgo(int count);

  /// No description provided for @hoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} h ago'**
  String hoursAgo(int count);

  /// No description provided for @daysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} d ago'**
  String daysAgo(int count);

  /// No description provided for @enteredZone.
  ///
  /// In en, this message translates to:
  /// **'{name} entered {zone}'**
  String enteredZone(String name, String zone);

  /// No description provided for @leftZone.
  ///
  /// In en, this message translates to:
  /// **'{name} left {zone}'**
  String leftZone(String name, String zone);

  /// No description provided for @needsHelp.
  ///
  /// In en, this message translates to:
  /// **'{name} needs help'**
  String needsHelp(String name);

  /// No description provided for @noInternet.
  ///
  /// In en, this message translates to:
  /// **'No internet connection.'**
  String get noInternet;

  /// No description provided for @authFailed.
  ///
  /// In en, this message translates to:
  /// **'Authentication failed.'**
  String get authFailed;

  /// No description provided for @permissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Permission was denied.'**
  String get permissionDenied;

  /// No description provided for @invalidData.
  ///
  /// In en, this message translates to:
  /// **'The data is not valid.'**
  String get invalidData;

  /// No description provided for @serverError.
  ///
  /// In en, this message translates to:
  /// **'Server error occurred.'**
  String get serverError;

  /// No description provided for @unknownError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Try again.'**
  String get unknownError;

  /// No description provided for @profileNotFound.
  ///
  /// In en, this message translates to:
  /// **'Your profile was not found.'**
  String get profileNotFound;

  /// No description provided for @profileLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load your profile. Sign in again.'**
  String get profileLoadFailed;

  /// No description provided for @emailNotValid.
  ///
  /// In en, this message translates to:
  /// **'The email address is not valid.'**
  String get emailNotValid;

  /// No description provided for @wrongCredentials.
  ///
  /// In en, this message translates to:
  /// **'Email or password is incorrect.'**
  String get wrongCredentials;

  /// No description provided for @emailInUse.
  ///
  /// In en, this message translates to:
  /// **'This email is already registered.'**
  String get emailInUse;

  /// No description provided for @weakPassword.
  ///
  /// In en, this message translates to:
  /// **'The password is too weak. Use at least 6 characters.'**
  String get weakPassword;

  /// No description provided for @accountDisabled.
  ///
  /// In en, this message translates to:
  /// **'This account has been disabled.'**
  String get accountDisabled;

  /// No description provided for @tooManyAttempts.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Try again later.'**
  String get tooManyAttempts;

  /// No description provided for @groupNotFound.
  ///
  /// In en, this message translates to:
  /// **'Your group was not found.'**
  String get groupNotFound;

  /// No description provided for @groupFull.
  ///
  /// In en, this message translates to:
  /// **'This group is full.'**
  String get groupFull;

  /// No description provided for @onlyHajjiCanJoin.
  ///
  /// In en, this message translates to:
  /// **'Only a Hajji can join a group.'**
  String get onlyHajjiCanJoin;

  /// No description provided for @alreadyInGroup.
  ///
  /// In en, this message translates to:
  /// **'You are already in a group.'**
  String get alreadyInGroup;

  /// No description provided for @noGroupWithCode.
  ///
  /// In en, this message translates to:
  /// **'No group has this code.'**
  String get noGroupWithCode;

  /// No description provided for @onlyLeaderCanCreate.
  ///
  /// In en, this message translates to:
  /// **'Only a leader can create a group.'**
  String get onlyLeaderCanCreate;

  /// No description provided for @alreadyHaveGroup.
  ///
  /// In en, this message translates to:
  /// **'You already have a group.'**
  String get alreadyHaveGroup;

  /// No description provided for @createGroupFirst.
  ///
  /// In en, this message translates to:
  /// **'Create your group first.'**
  String get createGroupFirst;

  /// No description provided for @joinGroupToShare.
  ///
  /// In en, this message translates to:
  /// **'Join your group first to share your location.'**
  String get joinGroupToShare;

  /// No description provided for @joinGroupToSos.
  ///
  /// In en, this message translates to:
  /// **'Join your group first to send SOS.'**
  String get joinGroupToSos;

  /// No description provided for @locationToSeeSelf.
  ///
  /// In en, this message translates to:
  /// **'Allow location to see yourself.'**
  String get locationToSeeSelf;

  /// No description provided for @locationToShare.
  ///
  /// In en, this message translates to:
  /// **'Allow location to share your position.'**
  String get locationToShare;

  /// No description provided for @locationToSos.
  ///
  /// In en, this message translates to:
  /// **'Allow location to send SOS.'**
  String get locationToSos;

  /// No description provided for @locationAllTheTime.
  ///
  /// In en, this message translates to:
  /// **'Allow location all the time to get zone alerts.'**
  String get locationAllTheTime;

  /// No description provided for @locationNotFound.
  ///
  /// In en, this message translates to:
  /// **'Could not find your location. Try again.'**
  String get locationNotFound;

  /// No description provided for @searchPlace.
  ///
  /// In en, this message translates to:
  /// **'Search a place'**
  String get searchPlace;

  /// No description provided for @noPlacesFound.
  ///
  /// In en, this message translates to:
  /// **'No places found.'**
  String get noPlacesFound;

  /// No description provided for @tapToPlaceZone.
  ///
  /// In en, this message translates to:
  /// **'Tap the map to place the zone.'**
  String get tapToPlaceZone;

  /// No description provided for @zoneNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a zone name.'**
  String get zoneNameRequired;

  /// No description provided for @zoneRadiusTooSmall.
  ///
  /// In en, this message translates to:
  /// **'The radius must be at least {value} m.'**
  String zoneRadiusTooSmall(int value);

  /// No description provided for @tooManyZones.
  ///
  /// In en, this message translates to:
  /// **'You can add up to {value} zones.'**
  String tooManyZones(int value);

  /// No description provided for @groupNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a group name.'**
  String get groupNameRequired;

  /// No description provided for @taskTitleRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a task title.'**
  String get taskTitleRequired;

  /// No description provided for @nameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get nameRequired;

  /// No description provided for @joinCodeRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter the join code'**
  String get joinCodeRequired;

  /// No description provided for @phoneNotValid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid phone number'**
  String get phoneNotValid;

  /// No description provided for @emailRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get emailRequired;

  /// No description provided for @passwordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Use at least {value} characters'**
  String passwordTooShort(int value);

  /// No description provided for @zoneAlertTitle.
  ///
  /// In en, this message translates to:
  /// **'Zone alert'**
  String get zoneAlertTitle;

  /// No description provided for @youEntered.
  ///
  /// In en, this message translates to:
  /// **'You entered {zone}'**
  String youEntered(String zone);

  /// No description provided for @youLeft.
  ///
  /// In en, this message translates to:
  /// **'You left {zone}'**
  String youLeft(String zone);

  /// No description provided for @unknownZone.
  ///
  /// In en, this message translates to:
  /// **'a zone'**
  String get unknownZone;

  /// No description provided for @sharingOnTitle.
  ///
  /// In en, this message translates to:
  /// **'Location sharing is on'**
  String get sharingOnTitle;

  /// No description provided for @waitingLocation.
  ///
  /// In en, this message translates to:
  /// **'Waiting for your location'**
  String get waitingLocation;

  /// No description provided for @couldNotSend.
  ///
  /// In en, this message translates to:
  /// **'Could not send: {reason}'**
  String couldNotSend(String reason);

  /// No description provided for @lastSentAt.
  ///
  /// In en, this message translates to:
  /// **'Last sent {time}'**
  String lastSentAt(String time);

  /// No description provided for @watchingTitle.
  ///
  /// In en, this message translates to:
  /// **'Watching group alerts'**
  String get watchingTitle;

  /// No description provided for @watchingText.
  ///
  /// In en, this message translates to:
  /// **'You will be told when a Hajji enters or leaves a zone.'**
  String get watchingText;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// No description provided for @signOutTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out?'**
  String get signOutTitle;

  /// No description provided for @signOutBody.
  ///
  /// In en, this message translates to:
  /// **'You will need your email and password to sign in again.'**
  String get signOutBody;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @edited.
  ///
  /// In en, this message translates to:
  /// **'Edited: {day}'**
  String edited(String day);

  /// No description provided for @scanQr.
  ///
  /// In en, this message translates to:
  /// **'Scan QR code'**
  String get scanQr;

  /// No description provided for @scanToJoin.
  ///
  /// In en, this message translates to:
  /// **'Hajjis can scan this to join'**
  String get scanToJoin;

  /// No description provided for @orEnterCode.
  ///
  /// In en, this message translates to:
  /// **'or enter the code'**
  String get orEnterCode;

  /// No description provided for @pointAtQr.
  ///
  /// In en, this message translates to:
  /// **'Point the camera at your leader\'s QR code'**
  String get pointAtQr;

  /// No description provided for @notOurQr.
  ///
  /// In en, this message translates to:
  /// **'This is not a HajjMate QR code'**
  String get notOurQr;

  /// No description provided for @cameraUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The camera is not available. Allow camera access, or go back and type the code.'**
  String get cameraUnavailable;

  /// No description provided for @removeMember.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get removeMember;

  /// No description provided for @removeTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove {name}?'**
  String removeTitle(String name);

  /// No description provided for @removeBody.
  ///
  /// In en, this message translates to:
  /// **'They will lose access to the group.'**
  String get removeBody;

  /// No description provided for @leaveGroup.
  ///
  /// In en, this message translates to:
  /// **'Leave group'**
  String get leaveGroup;

  /// No description provided for @leaveTitle.
  ///
  /// In en, this message translates to:
  /// **'Leave this group?'**
  String get leaveTitle;

  /// No description provided for @leaveBody.
  ///
  /// In en, this message translates to:
  /// **'Your leader will no longer see you. You will need a code to join again.'**
  String get leaveBody;

  /// No description provided for @joinConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Join this group?'**
  String get joinConfirmTitle;

  /// No description provided for @leaderNamed.
  ///
  /// In en, this message translates to:
  /// **'Leader: {name}'**
  String leaderNamed(String name);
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
      <String>['bn', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'bn':
      return AppLocalizationsBn();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
