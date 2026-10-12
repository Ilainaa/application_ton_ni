import 'package:firebase_auth/firebase_auth.dart';

/// Single source of truth for administrator account configuration
const String kAdminEmail = 'admintoilet0012@gmail.com';

/// Helper function to check if the current user has admin privileges
bool checkIsAdmin(User? user) {
  if (user == null || user.email == null) return false;
  return user.email!.toLowerCase().trim() == kAdminEmail.toLowerCase().trim();
}
