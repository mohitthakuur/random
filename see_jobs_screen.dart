import 'package:flutter/material.dart';
import '../../../services/api_service.dart';
import '../../../models/project_models.dart';
import 'package:engineerswant/core/widgets/animated_progress_header.dart';

class SeeJobsScreen extends StatefulWidget {
  @override
  _SeeJobsScreenState createState() => _SeeJobsScreenState();
}

class _SeeJobsScreenState extends State<SeeJobsScreen> {
  List<ProjectModel> projects = [];
  bool isLoading = true;
  int currentPage = 1;

  @override
  void initState() {
    super.initState();
    _loadProjects();
  }

  Future<void> _loadProjects() async {
    try {
      final response = await ApiService.getProjectList(page: currentPage);
      if (response['success'] == true && response['data'] != null) {
        setState(() {
          projects = (response['data']['data'] as List)
              .map((json) => ProjectModel.fromJson(json))
              .toList();
          isLoading = false;
        });
      }
    } catch (e) {
      print('Error loading projects: $e');
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;

    return Scaffold(
      backgroundColor: const Color(0xFFFFFDFA),
      body: SafeArea(
        child: Column(
          children: [
            // Progress Header
            _buildProgressHeader(screenWidth),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.only(
                  left: isSmallScreen ? 20 : screenWidth * 0.1,
                  right: isSmallScreen ? 20 : screenWidth * 0.1,
                  top: 16,
                  bottom: 20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Info Banner
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF9EF),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        'Additional info like Location Preferences, Resume, etc. helps us to filter relevant jobs for you.',
                        style: TextStyle(
                          color: Color(0xFF5C5C5C),
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Preferred Location Field (Optional)
                    const Text(
                      'Highest Qualification',
                      style: TextStyle(
                        color: Color(0xFF404040),
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(height: 10),
                    Container(
                      height: 50,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFFCF7),
                        border: Border.all(
                          color: const Color(0xFFC4C4C4),
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const TextField(
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Choose Highest  Qualification',
                          contentPadding: EdgeInsets.symmetric(horizontal: 17, vertical: 12),
                          hintStyle: TextStyle(
                            color: Color(0xFFBBBBBB),
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),

                    // Resume Upload (Optional)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: const [
                        Text(
                          'Resume ',
                          style: TextStyle(
                            color: Color(0xFF404040),
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          '(Optional)',
                          style: TextStyle(
                            color: Color(0xFFBBBBBB),
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Container(
                      width: double.infinity,
                      height: 120,
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        border: Border.all(
                          color: const Color(0xFFC4C4C4),
                          width: 1,
                          style: BorderStyle.solid,
                        ),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.insert_drive_file, size: 42, color: Color(0xFFBBBBBB)),
                            const SizedBox(width: 18),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Upload Your Resume',
                                  style: TextStyle(
                                    color: Color(0xFF404040),
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                const Text(
                                  'Upload PDF or Docx',
                                  style: TextStyle(
                                    color: Color(0xFFBBBBBB),
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(width: 24),
                            OutlinedButton.icon(
                              onPressed: () {
                                // TODO: Implement file picker
                              },
                              icon: const Icon(Icons.upload_file, color: Color(0xFF0C7FF2)),
                              label: const Text(
                                'Upload',
                                style: TextStyle(
                                  color: Color(0xFF0C7FF2),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(color: Color(0xFF0C7FF2)),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Bottom Buttons
            Padding(
              padding: EdgeInsets.only(
                left: isSmallScreen ? 20 : screenWidth * 0.1,
                right: isSmallScreen ? 20 : screenWidth * 0.1,
                bottom: 12,
                top: 0,
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: isSmallScreen ? 2 : 1,
                    child: SizedBox(
                      height: 50,
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Color(0xFF0C7FF2), width: 1),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                        child: const Text(
                          'Back',
                          style: TextStyle(
                            color: Color(0xFF0C7FF2),
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    flex: isSmallScreen ? 3 : 2,
                    child: SizedBox(
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          // Navigate to home screen and clear the navigation stack
                          Navigator.pushNamedAndRemoveUntil(
                              context,
                              '/registration_confirmed',
                                  (route) => false
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0C7FF2),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                        child: const Text(
                          'Next',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressHeader(double screenWidth) {
    return AnimatedProgressHeader(
      currentStep: 4,
      totalSteps: 4,
      stepLabels: const [
        'Education',
        'Experience',
        'Preference',
        'See Jobs',
      ],
    );
  }

  Widget _buildProgressStep(bool isCompleted, {bool isLast = false}) {
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        color: isCompleted ? const Color(0xFF5CE65C) : const Color(0xFFFFFDFA),
        border: Border.all(
          color: const Color(0xFFFFFDFA),
          width: 2,
        ),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: isLast
            ? const Text(
          '4',
          style: TextStyle(
            color: Colors.black,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        )
            : const Icon(Icons.check, color: Colors.white, size: 20),
      ),
    );
  }
}
