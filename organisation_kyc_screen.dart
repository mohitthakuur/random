import 'package:flutter/material.dart';

class OrganisationKycScreen extends StatelessWidget {
  const OrganisationKycScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('KYC Documents (Organisation)'),
        backgroundColor: const Color(0xFFFFFDFA),
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF222B45)),
        titleTextStyle: const TextStyle(
            color: Color(0xFF222B45),
            fontSize: 20,
            fontWeight: FontWeight.bold),
      ),
      backgroundColor: const Color(0xFFFFFDFA),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSelfieSection(),
            const SizedBox(height: 24),
            // PAN Card Section
            _buildKycSection(
              title: 'PAN Card',
              hintText: 'PAN Card No.',
              isRequired: true,
            ),
            const SizedBox(height: 24),
            // GSTIN Section
            _buildKycSection(
              title: 'GSTIN',
              hintText: 'GST Identification Number',
              isRequired: true,
            ),
            const SizedBox(height: 24),
            // Trade License Section
            _buildKycSection(
              title: 'Trade License',
              hintText: 'Trade License No.',
              isOptional: true,
            ),
            const SizedBox(height: 24),
            _buildBankDetailsSection(), // Bank Account Details Section
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // TODO: Implement Continue logic
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0C7FF2),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
                child: const Text(
                  'Continue',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSelfieSection() {
    return Center(
      child: Column(
        children: [
          const CircleAvatar(
            radius: 40,
            backgroundColor: Color(0xFFE0E0E0),
            child: Icon(Icons.person, size: 50, color: Colors.white),
          ),
          TextButton.icon(
            icon: const Icon(Icons.camera_alt, color: Color(0xFF0C7FF2)),
            label: const Text(
              'Add Selfie',
              style: TextStyle(color: Color(0xFF0C7FF2)),
            ),
            onPressed: () {
              // TODO: Implement Selfie Upload
            },
          ),
        ],
      ),
    );
  }

  Widget _buildKycSection({
    required String title,
    required String hintText,
    bool isRequired = false,
    bool isOptional = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(title,
                style: const TextStyle(
                    fontSize: 16, fontWeight: FontWeight.w600)),
            const Spacer(),
            if (isRequired)
              const Text('Required',
                  style: TextStyle(color: Colors.red, fontSize: 13)),
            if (isOptional)
              const Text('Optional',
                  style: TextStyle(color: Colors.grey, fontSize: 13)),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          'Enter your $title details also upload the supporting document.',
          style: const TextStyle(color: Colors.grey, fontSize: 14),
        ),
        const SizedBox(height: 12),
        TextFormField(
          decoration: InputDecoration(
            hintText: hintText,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),
            suffixIcon: Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: ElevatedButton.icon(
                onPressed: () {
                  // TODO: Implement Upload
                },
                icon: const Icon(Icons.upload, size: 16),
                label: const Text('Upload'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0C7FF2),
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBankDetailsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Text('Bank Account Details',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            Spacer(),
            Text('Required', style: TextStyle(color: Colors.red, fontSize: 13)),
          ],
        ),
        const SizedBox(height: 8),
        const Text(
          'Enter your Bank Account details also upload the Passbook.',
          style: TextStyle(color: Colors.grey, fontSize: 14),
        ),
        const SizedBox(height: 12),
        const Text('Account Number'),
        TextFormField(decoration: const InputDecoration(hintText: 'Enter Account Number')),
        const SizedBox(height: 12),
        const Text('IFSC Code'),
        TextFormField(decoration: const InputDecoration(hintText: 'Enter IFSC Code')),
        const SizedBox(height: 12),
        const Text('Bank Name'),
        TextFormField(decoration: const InputDecoration(hintText: 'Enter Your Bank Name')),
        const SizedBox(height: 12),
        const Text('Account Holder Name'),
        TextFormField(
            decoration:
            const InputDecoration(hintText: 'Enter Account Holder Name')),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            icon: const Icon(Icons.upload_file),
            label: const Text('Upload Passbook'),
            onPressed: () {
              // TODO: Implement Passbook upload
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0C7FF2),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        ),
      ],
    );
  }
}// TODO Implement this library.