import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/di/injection_container.dart';
import '../../../../core/services/permission_service.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    // Artificial delay for splash effect
    await Future.delayed(const Duration(seconds: 2));

    // Request permissions immediately during launch as requested
    final permissionService = sl<PermissionService>();
    final hasPermission = await permissionService.requestGalleryPermission();

    if (!mounted) return;

    if (hasPermission) {
      final prefs = await SharedPreferences.getInstance();
      final bool seenOnboarding = prefs.getBool('seen_onboarding') ?? false;

      if (!seenOnboarding) {
        context.go('/onboarding');
      } else {
        context.go('/');
      }
    } else {
      // If permission is denied, we still need to handle it.
      // For now, we'll go to the GalleryPage which already handles the "Permission Required" state,
      // but since the user wants it at launch, we might show a dialog or just stay here.
      // Given the requirement, I'll send them to Gallery which will show the "Permission Required" UI if still not granted.
      context.go('/');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.photo_library,
              size: 100,
              color: Colors.white,
            ),
            const SizedBox(height: 24),
            const Text(
              'Gallery Cleaner',
              style: TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
