import 'package:flutter/material.dart';
import 'individual_kyc_screen.dart';
import 'organisation_kyc_screen.dart';
import '../../home/view/home_screen.dart';

class RegistrationConfirmedScreen extends StatelessWidget {
  final String profileType;

  const RegistrationConfirmedScreen({super.key, required this.profileType});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFDFA),
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 36),
                  // Checkmark Icon in Circle
                  Container(
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFFEEF9F2),
                    ),
                    padding: const EdgeInsets.all(24),
                    child: const Icon(
                      Icons.check,
                      color: Color(0xFF26C281),
                      size: 48,
                    ),
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    'Registration Confirmed\nSuccessfully!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF222B45),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Your account has been created successfully.\nPlease complete your registration by uploading KYC Documents.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: Color(0xFF5C5C5C),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 32),
                  _buildStatusCard(),
                  const SizedBox(height: 24),
                  _buildStepItem(
                    icon: Icons.email_outlined,
                    text: 'Check your phone/email for updates',
                  ),
                  const SizedBox(height: 10),
                  _buildStepItem(
                    icon: Icons.notifications_active_outlined,
                    text: 'You\'ll be notified when approved',
                  ),
                  const SizedBox(height: 10),
                  _buildStepItem(
                    icon: Icons.headset_mic_outlined,
                    text: 'Contact support if you have questions',
                  ),
                  const Spacer(),
                  // Contact Support Button
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        side: const BorderSide(color: Color(0xFFEEEEEE)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        backgroundColor: Colors.white,
                      ),
                      icon: const Icon(
                        Icons.phone,
                        color: Color(0xFF222B45),
                      ),
                      label: const Text(
                        'Contact Support',
                        style: TextStyle(
                          color: Color(0xFF222B45),
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      onPressed: () {
                        // TODO: Implement contact support action
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  // KYC Documents Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0C7FF2),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      icon: const Icon(
                        Icons.upload,
                        color: Colors.white,
                      ),
                      label: const Text(
                        'KYC Documents',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      onPressed: () {
                        // *** IMPLEMENTED CONDITIONAL NAVIGATION ***
                        if (profileType == 'Individual') {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                const IndividualKycScreen()),
                          );
                        } else {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                const OrganisationKycScreen()),
                          );
                        }
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
            // Skip button at the top left corner
            Positioned(
              top: 12,
              left: 16,
              child: TextButton(
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => const HomeScreen()),
                        (route) => false,
                  );
                },
                child: const Text(
                  'Skip',
                  style: TextStyle(
                    color: Color(0xFF0C7FF2),
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            // Logout icon button at the top right
            Positioned(
              top: 12,
              right: 16,
              child: IconButton(
                icon: const Icon(
                  Icons.logout,
                  color: Color(0xFF222B45),
                  size: 28,
                ),
                onPressed: () {
                  // This should likely navigate to a login or home screen
                  // For now, let's pop back to the BuildResumeScreen
                  Navigator.of(context).pop();
                },
                tooltip: 'Logout',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF6ED),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.info,
            color: Color(0xFFF8B64C),
            size: 28,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Waiting for Admin Approval',
                  style: TextStyle(
                    color: Color(0xFF222B45),
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Your registration is under review. You\'ll receive a phone/email notification once your account is approved.',
                  style: TextStyle(
                    color: Color(0xFF5C5C5C),
                    fontSize: 14,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepItem({
    required IconData icon,
    required String text,
  }) {
    return Row(
      children: [
        Icon(
          icon,
          color: const Color(0xFF0C7FF2),
          size: 22,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: Color(0xFF222B45),
              fontSize: 15,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }
}