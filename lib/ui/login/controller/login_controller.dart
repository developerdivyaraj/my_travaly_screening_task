import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:my_travaly_screening_task/my_travaly.dart';

class LoginController extends GetxController {
  // Google Sign-In instance
  late final GoogleSignIn _googleSignIn;

  // Observable variables
  final Rx<GoogleSignInAccount?> currentUser = Rx<GoogleSignInAccount?>(null);
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final RxBool isAuthorized = false.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeGoogleSignIn();
  }

  /// Initialize Google Sign-In with authentication events
  Future<void> _initializeGoogleSignIn() async {
    _googleSignIn = GoogleSignIn.instance;

    // Initialize with optional client IDs
    await _googleSignIn.initialize(
      clientId: null, // Add your web client ID here if needed
      serverClientId:
          "395551022751-f2u15g205ti2tehh08kgsmft41o1k7bc.apps.googleusercontent.com", // Add your server client ID here if needed
    );

    // Listen to authentication events
    _googleSignIn.authenticationEvents.listen(_handleAuthenticationEvent).onError(_handleAuthenticationError);

    // Try silent sign-in (if user was previously signed in)
    // Commented out because it's showing dialog automatically
    // await _googleSignIn.attemptLightweightAuthentication();
  }

  /// Handle authentication events
  Future<void> _handleAuthenticationEvent(GoogleSignInAuthenticationEvent event) async {
    final GoogleSignInAccount? user = switch (event) {
      GoogleSignInAuthenticationEventSignIn() => event.user,
      GoogleSignInAuthenticationEventSignOut() => null,
    };

    currentUser.value = user;
    isAuthorized.value = user != null;
    errorMessage.value = '';

    if (user != null) {
      await _fetchUserData();
      await _registerDevice();
      Get.offAllNamed(AppRoutes.homePage);
    }
  }

  /// Handle authentication errors
  Future<void> _handleAuthenticationError(Object error) async {
    currentUser.value = null;
    isAuthorized.value = false;

    if (error is GoogleSignInException) {
      errorMessage.value = _getErrorMessage(error);
    } else {
      errorMessage.value = 'Unknown error: $error';
    }

    print('❌ Error: ${errorMessage.value}');
  }

  /// Sign in with Google
  Future<void> signInWithGoogle() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      // Check if authenticate is supported
      if (_googleSignIn.supportsAuthenticate()) {
        await _googleSignIn.authenticate();
        // After authentication, get the user data
        await _fetchUserData();
      } else {
        throw Exception('Authentication not supported on this platform');
      }

    } catch (error) {
      if (error is GoogleSignInException) {
        errorMessage.value = _getErrorMessage(error);
      } else {
        errorMessage.value = error.toString();
      }

      Utils.showMessage(errorMessage.value);
    } finally {
      isLoading.value = false;
    }
  }

  /// Fetch user data (tokens available if needed)
  Future<void> _fetchUserData() async {
    if (currentUser.value == null) return;

    final user = currentUser.value!;

    // Access tokens if needed
    final auth = await user.authentication;

    // Persist auth token and basic user profile in storage
    if (auth.idToken != null && auth.idToken!.isNotEmpty) {
      StorageManager.instance.setAuthToken(auth.idToken!);
    }

    final userResponse = UserResponse(
      user: User(
        id: user.id,
        name: user.displayName,
        email: user.email,
        passCode: null,
        gender: null,
        dateOfBirth: null,
        language: null,
        codeForReward: null,
        totalPoint: 0,
        languageName: null,
        roles: const [],
        isActive: true,
        createdAt: null,
        updatedAt: null,
        v: 0,
        inquiryEmail: null,
        redeemEmail: null,
      ),
      accessToken: auth.idToken,
      refreshToken: null,
      tokenType: 'Bearer',
      expiresIn: null,
    );

    await StorageManager.instance.saveUserDetails(userResponse);
  }

  Future<void> _registerDevice() async {
    try {
      final payload = await Utils.buildDeviceRegisterPayload();
      if (payload.isEmpty) return;
      final result = await UserRepository.instance.registerDevice(deviceRegister: payload);
      result?.fold(
        (l) => null,
        (visitorToken) async {
          await StorageManager.instance.saveVisitorToken(visitorToken);
          Utils.showMessage('Signed in successfully!');
        },
      );
    } catch (_) {}
  }

  /// Sign out from Google
  Future<void> signOut() async {
    try {
      isLoading.value = true;
      await _googleSignIn.signOut();

      // Clear local session on sign out
      StorageManager.instance.removeUserDetails();
      await StorageManager.instance.clearSession();
      Get.offAllNamed(AppRoutes.loginPage);

      Utils.showMessage('Signed out successfully');
    } catch (error) {
      errorMessage.value = error.toString();
      Utils.showMessage('Failed to sign out: $error');
    } finally {
      isLoading.value = false;
    }
  }

  /// Disconnect from Google (revoke access)
  Future<void> disconnect() async {
    try {
      isLoading.value = true;
      await _googleSignIn.disconnect();

      // Clear local session on disconnect
      StorageManager.instance.removeUserDetails();
      await StorageManager.instance.clearSession();
      Get.offAllNamed(AppRoutes.loginPage);

      Utils.showMessage('Disconnected successfully');
    } catch (error) {
      errorMessage.value = error.toString();
      Utils.showMessage('Failed to disconnect: $error');
    } finally {
      isLoading.value = false;
    }
  }

  /// Convert GoogleSignInException to user-friendly message
  String _getErrorMessage(GoogleSignInException exception) {
    return switch (exception.code) {
      GoogleSignInExceptionCode.canceled => 'Sign in was canceled',
      _ => 'Error: ${exception.description}',
    };
  }

  /// Get all user data as a Map
  Future<Map<String, dynamic>?> getUserData() async {
    if (currentUser.value == null) return null;

    final user = currentUser.value!;
    final auth = await user.authentication;

    return {
      'userId': user.id,
      'email': user.email,
      'displayName': user.displayName,
      'photoUrl': user.photoUrl,
      'accessToken': auth.idToken,
      'idToken': auth.idToken,
    };
  }

  /// Get authentication tokens
  Future<Map<String, String?>?> getAuthTokens() async {
    if (currentUser.value == null) return null;

    final auth = await currentUser.value!.authentication;

    return {
      'accessToken': auth.idToken,
      'idToken': auth.idToken,
    };
  }

  /// Getters for easy access
  bool get isSignedIn => currentUser.value != null;

  String? get displayName => currentUser.value?.displayName;

  String? get email => currentUser.value?.email;

  String? get photoUrl => currentUser.value?.photoUrl;

  String? get userId => currentUser.value?.id;
}
