import 'package:my_travaly_screening_task/my_travaly.dart';

class ProfileController extends GetxController {
  final Rx<User?> user = Rx<User?>(null);
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadUserProfile();
  }

  /// Load user profile from storage
  Future<void> loadUserProfile() async {
    try {
      isLoading.value = true;
      final userResponse = StorageManager.instance.getUserDetails();
      if (userResponse != null && userResponse.user != null) {
        user.value = userResponse.user;
        printWrapped('User loaded: ${user.value?.name}');
      }
    } catch (e) {
      printWrapped('Error loading user profile: $e');
      Utils.showMessage('Failed to load user profile');
    } finally {
      isLoading.value = false;
    }
  }

  /// Sign out user
  Future<void> signOut() async {
    try {
      // Ask for confirmation using app utility dialog
      final confirmed = await _confirmSignOut();
      if (!confirmed) return;

      isLoading.value = true;

      // Initialize Google Sign In and sign out
      final GoogleSignIn googleSignIn = GoogleSignIn.instance;
      await googleSignIn.signOut();

      // Clear local session
      StorageManager.instance.removeUserDetails();
      await StorageManager.instance.clearSession();
      
      // Navigate to login page
      Get.offAllNamed(AppRoutes.loginPage);
    } catch (error) {
      printWrapped('Error signing out: $error');
      Utils.showMessage('Failed to sign out: $error');
    } finally {
      isLoading.value = false;
    }
  }

  /// Confirm sign out via app utility dialog
  Future<bool> _confirmSignOut() async {
    final completer = Completer<bool>();
    Utils.showDoubleActionDialog(
      title: 'Sign Out',
      content: 'Are you sure you want to sign out?',
      cancelButtonText: 'Cancel',
      okButtonText: 'Sign Out',
      onCancelPressed: () => completer.complete(false),
      onOkPressed: () => completer.complete(true),
    );
    return completer.future;
  }

  /// Format date for display
  String? formatDate(String? dateString) {
    if (dateString == null || dateString.isEmpty) return null;
    try {
      final date = DateTime.parse(dateString);
      return DateFormat('MMM dd, yyyy').format(date);
    } catch (e) {
      return dateString;
    }
  }

  /// Get user initial letters for avatar
  String getUserInitials() {
    if (user.value?.name == null) return 'U';
    final names = user.value!.name!.split(' ');
    if (names.length >= 2) {
      return '${names[0][0]}${names[1][0]}'.toUpperCase();
    }
    return user.value!.name![0].toUpperCase();
  }
}

