import 'package:flutter/material.dart';
import 'package:engineerswant/core/widgets/animated_progress_header.dart';
import '../../../services/api_service.dart';
import '../../../models/project_models.dart';

class EducationScreen extends StatefulWidget {
  const EducationScreen({super.key});

  @override
  State<EducationScreen> createState() => _EducationScreenState();
}

class _EducationScreenState extends State<EducationScreen> {
  String? _youAre;
  String? _selectedExpertise;
  String? _selectedSkill;

  final TextEditingController _expertiseController = TextEditingController(); // Controller for displaying selected expertise
  final TextEditingController _skillController = TextEditingController(); // Controller for displaying selected skill

  final _formKey = GlobalKey<FormState>();

  final List<String> _youAreOptions = [
    'Fresher',
    'Student',
    'Experienced Professional',
  ];

  List<ExpertiseModel> _expertiseOptions = [];
  List<ProjectModel> _skillsOptions = [];
  bool _isLoading = true;
  String? _errorMessage;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  @override
  void dispose() {
    _expertiseController.dispose();
    _skillController.dispose();
    super.dispose();
  }

  Future<void> _fetchData() async {
    if (!mounted) return;

    setState(() {
      _isLoading = true;
      _hasError = false;
      _errorMessage = null;
    });

    try {
      final response = await ApiService.getProjectExperience();

      if (!mounted) return;

      if (response['success'] == true && response['data'] != null) {
        final data = response['data'];

        if (data['experties'] != null && data['projectExperiance'] != null) {
          final List<dynamic> expertiseJson = data['experties'] as List<dynamic>;
          final List<ExpertiseModel> expertise = expertiseJson
              .map((json) {
            try {
              return ExpertiseModel.fromJson(json);
            } catch (e) {
              print('Error parsing expertise: $e');
              return null;
            }
          })
              .where((item) => item != null)
              .cast<ExpertiseModel>()
              .toList();

          final List<dynamic> skillsJson = data['projectExperiance'] as List<dynamic>;
          final List<ProjectModel> skills = skillsJson
              .map((json) {
            try {
              return ProjectModel.fromJson(json);
            } catch (e) {
              print('Error parsing skill: $e');
              return null;
            }
          })
              .where((item) => item != null)
              .cast<ProjectModel>()
              .toList();

          setState(() {
            _expertiseOptions = expertise;
            _skillsOptions = skills;
            _isLoading = false;
            _hasError = false;
            _errorMessage = null;
          });
        } else {
          throw Exception('Invalid data structure received from API');
        }
      } else {
        throw Exception(response['message'] ?? 'Failed to load data');
      }
    } catch (e) {
      print('Error fetching data: $e');

      if (!mounted) return;

      setState(() {
        _isLoading = false;
        _hasError = true;
        _errorMessage = 'Failed to load data: ${e.toString()}';
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${e.toString()}'),
            backgroundColor: Colors.red,
            action: SnackBarAction(
              label: 'Retry',
              textColor: Colors.white,
              onPressed: _fetchData,
            ),
          ),
        );
      }
    }
  }

  Future<void> _retryFetch() async {
    await _fetchData();
  }

  // --- New Function to show Expertise Selection Modal Sheet ---
  void _showExpertiseSelectionSheet() {
    if (_expertiseOptions.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No expertise available to select.')),
      );
      return;
    }

    List<ExpertiseModel> filteredExpertise = List.from(_expertiseOptions);
    TextEditingController searchController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.8,
          minChildSize: 0.5,
          maxChildSize: 0.95,
          expand: false,
          builder: (_, scrollController) {
            return StatefulBuilder(
              builder: (BuildContext context, StateSetter setModalState) {
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: searchController,
                              decoration: InputDecoration(
                                hintText: 'Search Expertise',
                                prefixIcon: const Icon(Icons.search),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8.0),
                                  borderSide: BorderSide.none,
                                ),
                                filled: true,
                                fillColor: Colors.grey[200],
                              ),
                              onChanged: (query) {
                                setModalState(() {
                                  filteredExpertise = _expertiseOptions
                                      .where((expertise) => expertise.name
                                      .toLowerCase()
                                      .contains(query.toLowerCase()))
                                      .toList();
                                });
                              },
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        controller: scrollController,
                        itemCount: filteredExpertise.length,
                        itemBuilder: (context, index) {
                          final expertise = filteredExpertise[index];
                          return ListTile(
                            title: Text(expertise.name),
                            onTap: () {
                              setState(() {
                                _selectedExpertise = expertise.name;
                                _expertiseController.text = expertise.name; // Update the TextField
                              });
                              Navigator.pop(context);
                            },
                          );
                        },
                      ),
                    ),
                  ],
                );
              },
            );
          },
        );
      },
    );
  }

  // --- New Function to show Skill Selection Modal Sheet ---
  void _showSkillSelectionSheet() {
    if (_skillsOptions.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No skills available to select.')),
      );
      return;
    }

    List<ProjectModel> filteredSkills = List.from(_skillsOptions);
    TextEditingController searchController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.8,
          minChildSize: 0.5,
          maxChildSize: 0.95,
          expand: false,
          builder: (_, scrollController) {
            return StatefulBuilder(
              builder: (BuildContext context, StateSetter setModalState) {
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: searchController,
                              decoration: InputDecoration(
                                hintText: 'Search Skills',
                                prefixIcon: const Icon(Icons.search),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8.0),
                                  borderSide: BorderSide.none,
                                ),
                                filled: true,
                                fillColor: Colors.grey[200],
                              ),
                              onChanged: (query) {
                                setModalState(() {
                                  filteredSkills = _skillsOptions
                                      .where((skill) => skill.name
                                      .toLowerCase()
                                      .contains(query.toLowerCase()))
                                      .toList();
                                });
                              },
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        controller: scrollController,
                        itemCount: filteredSkills.length,
                        itemBuilder: (context, index) {
                          final skill = filteredSkills[index];
                          return ListTile(
                            title: Text(skill.name),
                            onTap: () {
                              setState(() {
                                _selectedSkill = skill.name;
                                _skillController.text = skill.name;
                              });
                              Navigator.pop(context);
                            },
                          );
                        },
                      ),
                    ),
                  ],
                );
              },
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFFFFFDFA),
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : _hasError
            ? _buildErrorWidget()
            : _buildMainContent(screenWidth),
      ),
    );
  }

  Widget _buildErrorWidget() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.red,
            ),
            const SizedBox(height: 15),
            const Text(
              'Oops! Something went wrong',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF404040),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _errorMessage ?? 'Unknown error occurred',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF5C5C5C),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _retryFetch,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0C7FF2),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
              child: const Text(
                'Try Again',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMainContent(double screenWidth) {
    return Column(
      children: [
        _buildProgressHeader(screenWidth),
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
                horizontal: screenWidth * 0.05, vertical: 24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel("You Are?"),
                  DropdownButtonFormField<String>(
                    decoration: _buildInputDecoration(),
                    hint: const Text(
                      'Select',
                      style: TextStyle(
                        color: Color(0xFF5C5C5C),
                        fontSize: 16,
                      ),
                    ),
                    value: _youAre,
                    items: _youAreOptions.map((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                    onChanged: (newValue) {
                      setState(() {
                        _youAre = newValue;
                      });
                    },
                    validator: (value) =>
                    value == null ? 'Please select an option' : null,
                  ),
                  const SizedBox(height: 24),
                  _buildLabel("Choose your Expertise"),
                  // Replaced DropdownButtonFormField with TextFormField for Expertise
                  TextFormField(
                    controller: _expertiseController,
                    readOnly: true,
                    decoration: _buildInputDecoration(hintText: 'Select Expertise')
                        .copyWith(
                      suffixIcon: const Icon(Icons.arrow_drop_down),
                    ),
                    onTap: _showExpertiseSelectionSheet, // Open modal sheet on tap
                    validator: (value) =>
                    (_expertiseOptions.isEmpty)
                        ? 'No expertise options available'
                        : (value == null || value.isEmpty)
                        ? 'Please select an expertise'
                        : null,
                  ),
                  const SizedBox(height: 24),
                  _buildLabel("Skills"),
                  TextFormField(
                    controller: _skillController,
                    readOnly: true,
                    decoration: _buildInputDecoration(hintText: 'Choose your Skills')
                        .copyWith(
                      suffixIcon: const Icon(Icons.arrow_drop_down),
                    ),
                    onTap: _showSkillSelectionSheet,
                    validator: (value) =>
                    (_skillsOptions.isEmpty)
                        ? 'No skill options available'
                        : (value == null || value.isEmpty)
                        ? 'Please select a skill'
                        : null,
                  ),
                  const SizedBox(height: 350),
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: SizedBox(
                          height: 50,
                          child: OutlinedButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(
                                color: Color(0xFF0C7FF2),
                                width: 1,
                              ),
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
                        flex: 3,
                        child: SizedBox(
                          height: 50,
                          child: ElevatedButton(
                            onPressed: (_expertiseOptions.isEmpty && _skillsOptions.isEmpty)
                                ? null
                                : () {
                              if (_formKey.currentState!.validate()) {
                                _formKey.currentState!.save();
                                Navigator.pushNamed(
                                    context, '/experience');
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF0C7FF2),
                              disabledBackgroundColor: Colors.grey,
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
                  const SizedBox(height: 21),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: Text(
        label,
        style: const TextStyle(
          color: Color(0xFF404040),
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  InputDecoration _buildInputDecoration({String? hintText}) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: const TextStyle(
        color: Color(0xFF5C5C5C),
        fontSize: 16,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 17, vertical: 15),
      filled: true,
      fillColor: const Color(0xFFFFFCF7),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(color: Color(0xFFC4C4C4), width: 1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(color: Color(0xFFC4C4C4), width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(color: Color(0xFF0C7FF2), width: 2),
      ),
    );
  }

  Widget _buildProgressHeader(double screenWidth) {
    return AnimatedProgressHeader(
      currentStep: 1,
      totalSteps: 4,
      stepLabels: const [
        'Education',
        'Experience',
        'Preference',
        'See Jobs',
      ],
    );
  }
}