import 'package:flutter/material.dart';
import 'preference_screen.dart'; // adjust path as needed
import 'package:engineerswant/core/widgets/animated_progress_header.dart';

class ExperienceScreen extends StatefulWidget {
  const ExperienceScreen({super.key});

  @override
  State<ExperienceScreen> createState() => _ExperienceScreenState();
}

class _ExperienceScreenState extends State<ExperienceScreen> {
  bool? _hasExperience;
  String? _totalExperienceValue; // "Total experience" dropdown
  String? _experienceUnit; // "Day/Month/Year" dropdown

  final List<String> _experienceUnits = ['Day', 'Month', 'Year'];

  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    super.dispose();
  }

  void _resetExperienceFields() {
    _totalExperienceValue = null;
    _experienceUnit = null;
  }

  void _onExperienceSelected(bool? value) {
    setState(() {
      _hasExperience = value;
      if (value == false) {
        _resetExperienceFields();
        // Immediately go to preference screen
        Future.delayed(const Duration(milliseconds: 100), () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => PreferenceScreen()),
          );
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFFFFFDFA),
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: const Color(0xFF0C7FF2),
        elevation: 0,
        automaticallyImplyLeading: false,
        toolbarHeight: 0,
      ),
      bottomNavigationBar: _hasExperience == true
          ? Container(
        color: Colors.white,
        padding: EdgeInsets.only(
          left: screenWidth * 0.05,
          right: screenWidth * 0.05,
          bottom: MediaQuery.of(context).viewInsets.bottom > 0
              ? MediaQuery.of(context).viewInsets.bottom
              : 20,
          top: 10,
        ),
        child: _buildBottomButtons(context),
      )
          : null,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                _buildProgressHeader(screenWidth),
                Expanded(
                  child: Scrollbar(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.05,
                        vertical: 16,
                      ),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Info Banner
                            if (_hasExperience == null || _hasExperience == true)
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFFF9EF),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Center(
                                  child: Text(
                                    _hasExperience == null
                                        ? 'Let us know about your work experience'
                                        : _hasExperience!
                                        ? 'Providing your experience details helps employers understand your professional background better'
                                        : '',
                                    style: const TextStyle(
                                      color: Color(0xFF5C5C5C),
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                            const SizedBox(height: 30),

                            // First question: Do you have work experience?
                            if (_hasExperience == null) ...[
                              const Text(
                                'Do you have any work experience?',
                                style: TextStyle(
                                  color: Color(0xFF404040),
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 20),
                              Row(
                                children: [
                                  Expanded(
                                    child: _buildRadioButton(
                                      value: true,
                                      label: 'Yes',
                                      isSelected: _hasExperience == true,
                                      onChanged: _onExperienceSelected,
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: _buildRadioButton(
                                      value: false,
                                      label: 'No',
                                      isSelected: _hasExperience == false,
                                      onChanged: _onExperienceSelected,
                                    ),
                                  ),
                                ],
                              ),
                            ],

                            // If user has experience, show only the required fields
                            if (_hasExperience == true) ...[
                              const SizedBox(height: 20),
                              const Text(
                                'Total experience',
                                style: TextStyle(
                                  color: Color(0xFF404040),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  Expanded(
                                    child: _buildDropdownField(
                                      label: '',
                                      hint: '0',
                                      value: _totalExperienceValue,
                                      items: List<String>.generate(31, (i) => i.toString()),
                                      onChanged: (val) => setState(() => _totalExperienceValue = val),
                                      validator: (val) {
                                        if (val == null || val.isEmpty) {
                                          return 'Please select total experience';
                                        }
                                        return null;
                                      },
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: _buildDropdownField(
                                      label: '',
                                      hint: 'Day',
                                      value: _experienceUnit,
                                      items: _experienceUnits,
                                      onChanged: (val) => setState(() => _experienceUnit = val),
                                      validator: (val) {
                                        if (val == null || val.isEmpty) {
                                          return 'Please select unit';
                                        }
                                        return null;
                                      },
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 25),
                              const Text(
                                'Any Past Project',
                                style: TextStyle(
                                  color: Color(0xFF404040),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 10),
                              GestureDetector(
                                onTap: () {
                                  // TODO: Implement logic to choose past projects, e.g., navigate to a new screen or show a dialog
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('Choose Past Projects functionality to be implemented')),
                                  );
                                },
                                child: Container(
                                  height: 50,
                                  padding: const EdgeInsets.symmetric(horizontal: 17),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFFFCF7),
                                    border: Border.all(color: const Color(0xFFC4C4C4)),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: const Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          'Choose Past Projects',
                                          style: TextStyle(
                                            color: Color(0xFFBBBBBB),
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                      Icon(Icons.arrow_drop_down, color: Color(0xFFBBBBBB)),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(height: 25),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRadioButton({
    required bool value,
    required String label,
    required bool isSelected,
    required ValueChanged<bool?> onChanged,
  }) {
    return RadioListTile<bool>(
      value: value,
      groupValue: _hasExperience,
      onChanged: (val) {
        onChanged(val);
      },
      contentPadding: EdgeInsets.zero,
      title: Text(
        label,
        style: const TextStyle(
          color: Color(0xFF404040),
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
      activeColor: const Color(0xFF0C7FF2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      dense: true,
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String hint,
    required List<String> items,
    required String? value,
    required ValueChanged<String?> onChanged,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label.isNotEmpty) ...[
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF404040),
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
        ],
        Container(
          height: 50,
          padding: const EdgeInsets.symmetric(horizontal: 17),
          decoration: BoxDecoration(
            color: const Color(0xFFFFFCF7),
            border: Border.all(color: const Color(0xFFC4C4C4)),
            borderRadius: BorderRadius.circular(4),
          ),
          child: DropdownButtonFormField<String>(
            value: value,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(
                color: Color(0xFFBBBBBB),
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
              border: InputBorder.none,
              isDense: true,
              contentPadding: EdgeInsets.zero,
            ),
            items: items.map((String val) {
              return DropdownMenuItem<String>(
                value: val,
                child: Text(val),
              );
            }).toList(),
            onChanged: onChanged,
            validator: validator,
            isExpanded: true,
          ),
        ),
      ],
    );
  }

  Widget _buildBottomButtons(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: SizedBox(
            height: 50,
            child: OutlinedButton(
              onPressed: () {
                setState(() {
                  _hasExperience = null;
                  _resetExperienceFields();
                });
              },
              style: OutlinedButton.styleFrom(
                backgroundColor: Colors.white,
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
                  fontSize: 18,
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
              onPressed: () {
                if (_totalExperienceValue == null || _experienceUnit == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('Please select total experience and unit')),
                  );
                } else if (!_formKey.currentState!.validate()) {
                  // Do nothing, validation will show errors
                } else {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => PreferenceScreen()),
                  );
                }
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
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProgressHeader(double screenWidth) {
    int currentStep;
    if (_hasExperience == null) {
      currentStep = 2;
    } else if (_hasExperience == true) {
      currentStep = 2;
    } else {
      currentStep = 3;
    }

    return AnimatedProgressHeader(
      currentStep: currentStep,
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