import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  // Pass in user data via constructor or provider for true flexibility
  final String name;
  final String email;
  final String phone;
  final String userType;
  final String avatarImage; // Can be a network URL or asset.
  final String address;
  final int age;
  final String gender;
  final String state;
  final String district;
  final String city;

  const ProfileScreen({
    super.key,
    this.name = "John Doe",
    this.email = "johndoe@example.com",
    this.phone = "+1 234 567 8901",
    this.userType = "Individual",
    this.avatarImage = "", // e.g. "assets/images/avatar.png"
    this.address = "123 Main Street, Apt 4B, New York, NY 10001",
    this.age = 32,
    this.gender = "Male",
    this.state = "New York",
    this.district = "Manhattan",
    this.city = "New York City",
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFDFA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: const Text(
          'Profile',
          style: TextStyle(
            color: Color(0xFF404040),
            fontSize: 20,
            fontFamily: 'Roboto',
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor: const Color(0xFFFFFCF7),
            radius: 18,
            child: Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 18),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(
              backgroundColor: const Color(0xFFFFFCF7),
              radius: 18,
              child: Icon(Icons.edit, color: Colors.black, size: 18),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        children: [
          // Profile Header Card
          Container(
            margin: const EdgeInsets.only(top: 16, bottom: 12),
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 17),
            decoration: BoxDecoration(
              color: const Color(0xFFFFFCF7),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFF3F4F6)),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x0C000000),
                  blurRadius: 2,
                  offset: Offset(0, 1),
                )
              ],
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundColor: const Color(0xFFDEEEFF),
                  backgroundImage: (avatarImage.isNotEmpty) ? AssetImage(avatarImage) as ImageProvider : null,
                  child: avatarImage.isEmpty
                      ? Text(
                    name.isNotEmpty ? name[0] : '?',
                    style: const TextStyle(
                      color: Color(0xFF0C7FF2),
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  )
                      : null,
                ),
                const SizedBox(width: 18),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              name,
                              style: const TextStyle(
                                color: Color(0xFF404040),
                                fontSize: 20,
                                fontFamily: 'Roboto',
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 4),
                            decoration: BoxDecoration(
                              color: const Color(0xFFDEEEFF),
                              borderRadius: BorderRadius.circular(100),
                            ),
                            child: Text(
                              userType,
                              style: const TextStyle(
                                color: Color(0xFF0C7FF2),
                                fontSize: 12,
                                fontFamily: 'Roboto',
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        email,
                        style: const TextStyle(
                          color: Color(0xFF7C7C7C),
                          fontSize: 14,
                          fontFamily: 'Roboto',
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        phone,
                        style: const TextStyle(
                          color: Color(0xFF7C7C7C),
                          fontSize: 14,
                          fontFamily: 'Roboto',
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Tabs
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 50,
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: Color(0xFF0C7FF2), width: 2.5),
                    ),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    "Basic Details",
                    style: TextStyle(
                      color: Color(0xFF0C7FF2),
                      fontSize: 16,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  height: 50,
                  alignment: Alignment.center,
                  child: const Text(
                    "Technical Details",
                    style: TextStyle(
                      color: Color(0xFF5C5C5C),
                      fontSize: 16,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Contact Information Card
          ProfileSectionCard(
            title: "Contact Information",
            children: [
              InfoRow(
                icon: Icons.phone,
                label: "Phone Number",
                value: phone,
              ),
              InfoRow(
                icon: Icons.email,
                label: "Email Address",
                value: email,
              ),
              InfoRow(
                icon: Icons.location_on,
                label: "Address",
                value: address,
                multiline: true,
              ),
            ],
          ),
          // Personal Information Card
          ProfileSectionCard(
            title: "Personal Information",
            children: [
              Row(
                children: [
                  Expanded(
                    child: InfoRow(
                      icon: Icons.cake,
                      label: "Age",
                      value: "$age years",
                    ),
                  ),
                  Expanded(
                    child: InfoRow(
                      icon: Icons.person,
                      label: "Gender",
                      value: gender,
                    ),
                  ),
                ],
              ),
            ],
          ),
          // Preferred Service Area Card
          ProfileSectionCard(
            title: "Preferred Service Area",
            children: [
              InfoRow(
                icon: Icons.map,
                label: "State",
                value: state,
              ),
              InfoRow(
                icon: Icons.pin_drop,
                label: "District",
                value: district,
              ),
              InfoRow(
                icon: Icons.location_city,
                label: "City",
                value: city,
              ),
            ],
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class ProfileSectionCard extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const ProfileSectionCard({super.key, required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 20),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFDFA),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF3F4F6)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0C000000),
            blurRadius: 2,
            offset: Offset(0, 1),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF404040),
                    fontSize: 18,
                    fontFamily: 'Roboto',
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const Icon(Icons.edit, size: 18, color: Color(0xFF7C7C7C)),
            ],
          ),
          const SizedBox(height: 18),
          ...children,
        ],
      ),
    );
  }
}

class InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool multiline;
  const InfoRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    this.multiline = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: multiline ? CrossAxisAlignment.start : CrossAxisAlignment.center,
        children: [
          Icon(icon, size: 20, color: const Color(0xFF0C7FF2)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: Color(0xFF7C7C7C),
                    fontSize: 14,
                    fontFamily: 'Roboto',
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    color: Color(0xFF404040),
                    fontSize: 16,
                    fontFamily: 'Roboto',
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}