import 'package:flutter/material.dart';
import '../../kyc/view/registration_confirmed_screen.dart'; // Import the screen

class BuildResumeScreen extends StatefulWidget {
  const BuildResumeScreen({super.key});

  @override
  State<BuildResumeScreen> createState() => _BuildResumeScreenState();
}

class _BuildResumeScreenState extends State<BuildResumeScreen> {
  final _formKey = GlobalKey<FormState>();

  // State variables to hold form data
  String _profileType = "Individual"; // To control the radio buttons
  String? _fullName;
  String? _organisationName;
  String? _email;
  String? _address;
  String? _age;
  String _gender = "Male";

  void _onNext() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      // Navigate to EducationScreen instead
      Navigator.pushNamed(context, '/education');
    }
  }

  Widget _buildLabel(String text, {bool isOptional = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6.0),
      child: Row(
        children: [
          Text(
            text,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: Color(0xFF222222),
            ),
          ),
          if (isOptional)
            const Text(
              ' (Optional)',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: Color(0xFF7C7C7C),
              ),
            ),
        ],
      ),
    );
  }

  InputDecoration _buildInputDecoration(String hintText) {
    return InputDecoration(
      hintText: hintText,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: const BorderSide(color: Color(0xFFC6C6C6)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: const BorderSide(color: Color(0xFFC6C6C6)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: const BorderSide(color: Color(0xFF0C7FF2), width: 2.0),
      ),
      filled: true,
      fillColor: Colors.white,
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFFFFFDFA),
      body: SafeArea(
        child: SingleChildScrollView(
          padding:
          EdgeInsets.symmetric(horizontal: screenWidth * 0.05, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Header
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(top: 10, bottom: 24),
                padding:
                const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFFE7F0FF),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: const [
                    Text(
                      "Let's Build your Profile",
                      style: TextStyle(
                        color: Color(0xFF0C7FF2),
                        fontWeight: FontWeight.w700,
                        fontSize: 18,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      "Enter your details, So that employers can find you easily for a job.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF606060),
                        fontWeight: FontWeight.w400,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Form starts here
              Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Profile Type Selector
                    Row(
                      children: [
                        Radio<String>(
                          value: "Individual",
                          groupValue: _profileType,
                          onChanged: (value) =>
                              setState(() => _profileType = value!),
                          activeColor: const Color(0xFF0C7FF2),
                        ),
                        const Text('Individual', style: TextStyle(fontSize: 16)),
                        const SizedBox(width: 20),
                        Radio<String>(
                          value: "Organisation",
                          groupValue: _profileType,
                          onChanged: (value) =>
                              setState(() => _profileType = value!),
                          activeColor: const Color(0xFF0C7FF2),
                        ),
                        const Text('Organisation',
                            style: TextStyle(fontSize: 16)),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Conditional Fields based on Profile Type
                    if (_profileType == "Individual") ...[
                      _buildLabel('Full Name'),
                      TextFormField(
                        decoration: _buildInputDecoration("Enter Full Name"),
                        validator: (val) =>
                        val == null || val.isEmpty ? "Enter your name" : null,
                        onSaved: (val) => _fullName = val,
                      ),
                      const SizedBox(height: 14),
                    ] else ...[
                      _buildLabel('Organisation Name'),
                      TextFormField(
                        decoration: _buildInputDecoration("Enter Name"),
                        validator: (val) => val == null || val.isEmpty
                            ? "Enter organisation name"
                            : null,
                        onSaved: (val) => _organisationName = val,
                      ),
                      const SizedBox(height: 14),
                      _buildLabel('GSTIN'),
                      TextFormField(
                        decoration:
                        _buildInputDecoration("Enter GSTIN Details "),
                        validator: (val) => val == null || val.isEmpty
                            ? "Enter GSTIN Details"
                            : null,
                        onSaved: (val) => _organisationName = val,
                      ),
                      const SizedBox(height: 14),
                    ],

                    _buildLabel('Email', isOptional: true),
                    TextFormField(
                      decoration: _buildInputDecoration("Enter Email Id"),
                      onSaved: (val) => _email = val,
                      keyboardType: TextInputType.emailAddress,
                      validator: (val) {
                        if (val != null &&
                            val.isNotEmpty &&
                            !val.contains('@')) {
                          return "Enter a valid email";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),

                    _buildLabel('Address'),
                    TextFormField(
                      decoration: _buildInputDecoration("Enter Address"),
                      validator: (val) =>
                      val == null || val.isEmpty ? "Enter your address" : null,
                      onSaved: (val) => _address = val,
                    ),
                    const SizedBox(height: 14),

                    if (_profileType == "Individual") ...[
                      _buildLabel('Age'),
                      TextFormField(
                        decoration: _buildInputDecoration("Enter Your Age"),
                        validator: (val) =>
                        val == null || val.isEmpty ? "Enter your age" : null,
                        onSaved: (val) => _age = val,
                        keyboardType: TextInputType.number,
                      ),
                      const SizedBox(height: 14),
                      _buildLabel('Gender'),
                      Row(
                        children: [
                          Radio<String>(
                            value: "Male",
                            groupValue: _gender,
                            onChanged: (value) => setState(() => _gender = value!),
                            activeColor: const Color(0xFF0C7FF2),
                          ),
                          const Text('Male',
                              style: TextStyle(
                                  fontSize: 15, color: Color(0xFF222222))),
                          const SizedBox(width: 20),
                          Radio<String>(
                            value: "Female",
                            groupValue: _gender,
                            onChanged: (value) => setState(() => _gender = value!),
                            activeColor: const Color(0xFF0C7FF2),
                          ),
                          const Text('Female',
                              style: TextStyle(
                                  fontSize: 15, color: Color(0xFF222222))),
                          Radio<String>(
                            value: "Others",
                            groupValue: _gender,
                            onChanged: (value) => setState(() => _gender = value!),
                            activeColor: const Color(0xFF0C7FF2),
                          ),
                          const Text('Others',
                              style: TextStyle(
                                  fontSize: 15, color: Color(0xFF222222))),
                          const SizedBox(width: 20),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: SizedBox(
          width: double.infinity,
          height: 46,
          child: ElevatedButton(
            onPressed: _onNext,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0C7FF2),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            child: const Text(
              'Next',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ),
    );
  }
}