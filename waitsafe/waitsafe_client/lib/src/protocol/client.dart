/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:waitsafe_client/src/protocol/greetings/greeting.dart'
    as _izlh3qnw;
import 'package:waitsafe_client/src/protocol/journey.dart' as _ictmastg;
import 'package:waitsafe_client/src/protocol/journey_timeline.dart'
    as _izumhn64;
import 'package:waitsafe_client/src/protocol/location_ping.dart' as _itd9arpx;
import 'package:waitsafe_client/src/protocol/trusted_contact.dart' as _idlx76g5;
import 'protocol.dart' as _il2as5qe;

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints, including the passwordless sign-in with one-time passwords, are
/// made available on the server and enable the corresponding sign-in widget on
/// the client.
///
/// Extend [EmailIdpBaseEndpoint] instead for the password based sign-in only.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailOtpIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Starts a passwordless login by sending a one-time password to [email].
  ///
  /// The code is sent whether or not an account is registered for the email.
  /// If none is, verifying the code lets the user create a new account.
  ///
  /// Always returns a login request ID, which must be passed to
  /// [verifyOtpLoginCode] together with the one-time password.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the email is
  ///   not valid.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  ///   one-time passwords have been requested for the email.
  @override
  _ida.Future<_isc.UuidValue> startOtpLogin({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startOtpLogin',
        {'email': email},
      );

  /// Verifies a one-time password and returns a token to complete the login.
  ///
  /// If [EmailAccountOtpVerificationResult.accountExists] is `true`, pass the
  /// token to [finishOtpLogin] to sign in. Otherwise, have the user accept the
  /// terms (and optionally set a password if
  /// [EmailAccountOtpVerificationResult.allowPassword] is `true`) and pass it
  /// to [finishOtpRegistration] to create the account.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts to verify the code.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists for
  ///   the given [otpLoginRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<_iaic.EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required _isc.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iaic.EmailAccountOtpVerificationResult>(
    'emailIdp',
    'verifyOtpLoginCode',
    {
      'otpLoginRequestId': otpLoginRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a passwordless login for an existing account and returns a new
  /// session.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or no account exists for the email.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpLogin({
    required String otpLoginToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpLogin',
    {'otpLoginToken': otpLoginToken},
  );

  /// Completes a passwordless login for an email without an account, by
  /// creating a new auth user with a profile and attaching the verified email
  /// to it.
  ///
  /// Must only be called after the user accepted the terms. The [password] is
  /// optional, and may only be set if
  /// [EmailAccountOtpVerificationResult.allowPassword] was `true`.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if a password is
  ///   given but not allowed, or it does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or an account already exists for the email.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpRegistration',
    {
      'otpLoginToken': otpLoginToken,
      'password': password,
    },
  );

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// Manages [TrustedContact] records for the authenticated user.
/// {@category Endpoint}
class EndpointContact extends _isc.EndpointRef {
  EndpointContact(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'contact';

  /// Adds a trusted contact for the authenticated user.
  _ida.Future<_idlx76g5.TrustedContact> add(
    String name,
    String email, {
    String? phone,
  }) => caller.callServerEndpoint<_idlx76g5.TrustedContact>(
    'contact',
    'add',
    {
      'name': name,
      'email': email,
      'phone': phone,
    },
  );

  /// Lists all trusted contacts owned by the authenticated user.
  _ida.Future<List<_idlx76g5.TrustedContact>> list() =>
      caller.callServerEndpoint<List<_idlx76g5.TrustedContact>>(
        'contact',
        'list',
        {},
      );

  /// Removes a trusted contact owned by the authenticated user.
  _ida.Future<bool> remove(int contactId) => caller.callServerEndpoint<bool>(
    'contact',
    'remove',
    {'contactId': contactId},
  );
}

/// Manual emergency share endpoint (F3).
/// {@category Endpoint}
class EndpointEmergency extends _isc.EndpointRef {
  EndpointEmergency(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emergency';

  /// Triggers an immediate `manual` emergency alert.
  ///
  /// - If the user has an active journey, alerts that journey's selected
  ///   trusted contacts and records an idempotent [AlertEvent] (rate-limited
  ///   to 30-second buckets to avoid double-tap spam).
  /// - Otherwise, alerts all of the user's saved trusted contacts.
  _ida.Future<bool> trigger({
    double? lat,
    double? lng,
    double? accuracyMeters,
  }) => caller.callServerEndpoint<bool>(
    'emergency',
    'trigger',
    {
      'lat': lat,
      'lng': lng,
      'accuracyMeters': accuracyMeters,
    },
  );
}

/// Server-side journey lifecycle endpoint (F1).
/// {@category Endpoint}
class EndpointJourney extends _isc.EndpointRef {
  EndpointJourney(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'journey';

  /// Creates a new [Journey] in [JourneyState.PLANNED].
  _ida.Future<_ictmastg.Journey> create(
    String destination,
    DateTime etaAt,
    int checkInIntervalSeconds,
    int gracePeriodSeconds,
    List<int> contactIds, {
    required bool demoMode,
  }) => caller.callServerEndpoint<_ictmastg.Journey>(
    'journey',
    'create',
    {
      'destination': destination,
      'etaAt': etaAt,
      'checkInIntervalSeconds': checkInIntervalSeconds,
      'gracePeriodSeconds': gracePeriodSeconds,
      'contactIds': contactIds,
      'demoMode': demoMode,
    },
  );

  /// Transitions a [JourneyState.PLANNED] journey to [JourneyState.ACTIVE].
  _ida.Future<_ictmastg.Journey> start(int journeyId) =>
      caller.callServerEndpoint<_ictmastg.Journey>(
        'journey',
        'start',
        {'journeyId': journeyId},
      );

  /// Confirms the traveller is safe from [CHECKIN_DUE], [GRACE], or [ALERTED].
  _ida.Future<_ictmastg.Journey> confirmSafe(int journeyId) =>
      caller.callServerEndpoint<_ictmastg.Journey>(
        'journey',
        'confirmSafe',
        {'journeyId': journeyId},
      );

  /// Marks the journey as [JourneyState.ARRIVED].
  _ida.Future<_ictmastg.Journey> arrive(int journeyId) =>
      caller.callServerEndpoint<_ictmastg.Journey>(
        'journey',
        'arrive',
        {'journeyId': journeyId},
      );

  /// Cancels the journey ([JourneyState.CANCELLED]).
  _ida.Future<_ictmastg.Journey> cancel(int journeyId) =>
      caller.callServerEndpoint<_ictmastg.Journey>(
        'journey',
        'cancel',
        {'journeyId': journeyId},
      );

  /// Returns the authenticated user's current non-terminal [Journey], if any.
  _ida.Future<_ictmastg.Journey?> getActive() =>
      caller.callServerEndpoint<_ictmastg.Journey?>(
        'journey',
        'getActive',
        {},
      );

  /// Returns the authenticated user's recent journeys ordered newest-first.
  _ida.Future<List<_ictmastg.Journey>> listRecent({required int limit}) =>
      caller.callServerEndpoint<List<_ictmastg.Journey>>(
        'journey',
        'listRecent',
        {'limit': limit},
      );

  /// Returns the check-ins, location pings, and alert events for [journeyId]
  /// if the caller is the journey owner or an authorized trusted contact.
  _ida.Future<_izumhn64.JourneyTimeline> getTimeline(int journeyId) =>
      caller.callServerEndpoint<_izumhn64.JourneyTimeline>(
        'journey',
        'getTimeline',
        {'journeyId': journeyId},
      );
}

/// Foreground location ping endpoint (F3).
/// {@category Endpoint}
class EndpointLocation extends _isc.EndpointRef {
  EndpointLocation(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'location';

  /// Stores a foreground [LocationPing] in UTC for the user's active journey.
  _ida.Future<_itd9arpx.LocationPing> ping(
    double lat,
    double lng, {
    double? accuracyMeters,
    int? journeyId,
  }) => caller.callServerEndpoint<_itd9arpx.LocationPing>(
    'location',
    'ping',
    {
      'lat': lat,
      'lng': lng,
      'accuracyMeters': accuracyMeters,
      'journeyId': journeyId,
    },
  );
}

/// {@category Endpoint}
class EndpointPing extends _isc.EndpointRef {
  EndpointPing(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'ping';

  _ida.Future<String> ping() => caller.callServerEndpoint<String>(
    'ping',
    'ping',
    {},
  );
}

/// Authorised journey status & streaming endpoint (F4).
/// {@category Endpoint}
class EndpointStatus extends _isc.EndpointRef {
  EndpointStatus(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'status';

  /// Returns active (non-terminal) journeys where the signed-in user's email
  /// is listed as a trusted contact.
  _ida.Future<List<_ictmastg.Journey>> listWatchingJourneys() =>
      caller.callServerEndpoint<List<_ictmastg.Journey>>(
        'status',
        'listWatchingJourneys',
        {},
      );

  /// Returns a single authorized snapshot of [journeyId].
  _ida.Future<_ictmastg.Journey> getSnapshot(int journeyId) =>
      caller.callServerEndpoint<_ictmastg.Journey>(
        'status',
        'getSnapshot',
        {'journeyId': journeyId},
      );

  /// Returns the latest [LocationPing] for [journeyId] if authorized.
  _ida.Future<_itd9arpx.LocationPing?> getLatestLocation(int journeyId) =>
      caller.callServerEndpoint<_itd9arpx.LocationPing?>(
        'status',
        'getLatestLocation',
        {'journeyId': journeyId},
      );

  /// Streams live [Journey] state updates to an authorized watcher.
  _ida.Stream<_ictmastg.Journey> watch(int journeyId) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_ictmastg.Journey>,
        _ictmastg.Journey
      >(
        'status',
        'watch',
        {'journeyId': journeyId},
        {},
      );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_izlh3qnw.Greeting> hello(String name) =>
      caller.callServerEndpoint<_izlh3qnw.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointContact contact = EndpointContact(this);

  late final EndpointEmergency emergency = EndpointEmergency(this);

  late final EndpointJourney journey = EndpointJourney(this);

  late final EndpointLocation location = EndpointLocation(this);

  late final EndpointPing ping = EndpointPing(this);

  late final EndpointStatus status = EndpointStatus(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'contact': contact,
    'emergency': emergency,
    'journey': journey,
    'location': location,
    'ping': ping,
    'status': status,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
