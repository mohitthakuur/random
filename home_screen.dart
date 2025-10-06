import 'package:flutter/material.dart';
import '../../../services/api_service.dart';
import 'package:flutter/services.dart';
import 'payment_screen.dart';
import 'document_screen.dart';
import 'profile_screen.dart';

// --- DATA MODELS ---

/// Model for an assigned work item.
class AssignedWork {
  final String workType;
  final String urgency;
  final Color urgencyBgColor;
  final Color urgencyTextColor;
  final String clientName;
  final String clientType;
  final String addressLine1;
  final String addressLine2;
  final String date;
  final String time;
  final String description;
  final String estimatedPayment;

  AssignedWork({
    required this.workType,
    required this.urgency,
    required this.urgencyBgColor,
    required this.urgencyTextColor,
    required this.clientName,
    required this.clientType,
    required this.addressLine1,
    required this.addressLine2,
    required this.date,
    required this.time,
    required this.description,
    required this.estimatedPayment,
  });
}

/// Model for a completed work item.
class CompletedWork {
  final String title;
  final String date;
  final String location;
  final double rating;
  final String amount;

  CompletedWork({
    required this.title,
    required this.date,
    required this.location,
    required this.rating,
    required this.amount,
  });
}


// --- MAIN APPLICATION ---

void main() {
  runApp(const FigmaToCodeApp());
}

class FigmaToCodeApp extends StatelessWidget {
  const FigmaToCodeApp({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor:  Colors.white,
        primaryColor:  Colors.white,
        fontFamily: 'Poppins',
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Colors.white),
          bodyMedium: TextStyle(color: Colors.white),
        ),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0C7FF2)),
      ),
      home: const HomeScreen(),
    );
  }
}

// --- HOME SCREEN WIDGET ---

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Map<String, dynamic>? homeData;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadHomeData();
  }

  Future<void> _loadHomeData() async {
    try {
      final response = await ApiService.getHomeApi();
      if (response['success'] == true) {
        setState(() {
          homeData = response['data'];
          isLoading = false;
        });
      }
    } catch (e) {
      print('Error loading home data: $e');
      setState(() {
        isLoading = false;
      });
    }
  }
  int _bottomNavIndex = 0;
  int _selectedTabIndex = 0;

  // --- DUMMY DATA ---
  final List<AssignedWork> assignedWorks = [
    AssignedWork(
        workType: 'Electrical Maintenance',
        urgency: 'Urgent',
        urgencyBgColor: const Color(0xFFDBEAFE),
        urgencyTextColor: const Color(0xFF2563EB),
        clientName: 'TechSolutions Inc.',
        clientType: 'Corporate Client',
        addressLine1: '123 Business Park, Floor 5',
        addressLine2: 'Downtown, New York, NY 10001',
        date: 'July 25, 2025',
        time: '9:00 AM - 12:00 PM',
        description: 'Fix electrical issues in conference rooms and replace damaged outlets.',
        estimatedPayment: '₹3,200'),
    AssignedWork(
        workType: 'HVAC Repair',
        urgency: 'Standard',
        urgencyBgColor: const Color(0xFFEFF6FF),
        urgencyTextColor: const Color(0xFFA16207),
        clientName: 'Mr. Johnson',
        clientType: 'Residential Client',
        addressLine1: '456 Maple Avenue',
        addressLine2: 'Brooklyn, NY 11201',
        date: 'July 26, 2025',
        time: '2:00 PM - 4:00 PM',
        description: 'Air conditioning unit not cooling properly. Needs diagnostic.',
        estimatedPayment: '₹1,900'),
  ];

  final List<CompletedWork> completedWorks = [
    CompletedWork(
        title: 'Electrical Wiring Inspection',
        date: 'May 15, 2025',
        location: 'Downtown, City Center',
        rating: 4.7,
        amount: '₹1,850'),
    CompletedWork(
        title: 'Network Installation',
        date: 'Apr 28, 2025',
        location: 'Tech Park, West Wing',
        rating: 4.4,
        amount: '₹2,400'),
    CompletedWork(
        title: 'HVAC System Upgrade',
        date: 'Apr 10, 2025',
        location: 'Office Complex, Delhi, DL',
        rating: 4.2,
        amount: '₹3,200'),
  ];

  void _onNavItemTapped(int index) {
    setState(() {
      _bottomNavIndex = index;
      // Optionally reset tab on main screen, or keep as-is
    });
  }

  void _onTabTapped(int index) {
    setState(() {
      _selectedTabIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Use IndexedStack to keep state between screens
    return Scaffold(
      body: IndexedStack(
        index: _bottomNavIndex,
        children: [
          _buildMainWorkScreen(),
          const PaymentScreen(),
          const DocumentScreen(),
          const ProfileScreen(),
        ],
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
      // Show FAB only on "Completed Work" tab of main screen
      floatingActionButton: _bottomNavIndex == 0 && _selectedTabIndex == 1
          ? FloatingActionButton(
        onPressed: () {},
        backgroundColor: Theme.of(context).primaryColor,
        child: const Icon(Icons.arrow_downward, color: Colors.white),
      )
          : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  Widget _buildMainWorkScreen() {
    return SafeArea(
      child: Column(
        children: [
          _buildAppBar(),
          _buildWorkTabs(),
          Expanded(
            child: IndexedStack(
              index: _selectedTabIndex,
              children: [
                _buildAssignedWorkList(),
                _buildCompletedWorkList(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- BUILD METHODS for UI components ---

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 1,
      shadowColor: Colors.black12,
      automaticallyImplyLeading: false,
      title: Image.asset(
        'assets/logo.png', // Your logo asset path
        height: 24,
        errorBuilder: (context, error, stackTrace) => const Text(
          'engineerswant',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications_none_outlined, color: Color(0xFF7C7C7C)),
          onPressed: () {},
        ),
        IconButton(
          icon: const Icon(Icons.share_outlined, color: Color(0xFF7C7C7C)),
          onPressed: () {},
        ),
        const SizedBox(width: 16),
      ],
    );
  }

  Widget _buildWorkTabs() {
    return Container(
      padding: const EdgeInsets.only(top: 8),
      color: Colors.white,
      child: Row(
        children: [
          _buildTabItem("Assigned Work", 0),
          _buildTabItem("Completed Work", 1),
        ],
      ),
    );
  }

  Widget _buildTabItem(String title, int index) {
    final bool isSelected = _selectedTabIndex == index;
    final theme = Theme.of(context);
    return Expanded(
      child: GestureDetector(
        onTap: () => _onTabTapped(index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border(
              bottom: BorderSide(
                color: isSelected ? theme.primaryColor : Colors.transparent,
                width: 2.5,
              ),
            ),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isSelected ? theme.primaryColor : const Color(0xFF5C5C5C),
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAssignedWorkList() {
    return ListView.separated(
      padding: const EdgeInsets.all(16.0),
      itemCount: assignedWorks.length,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        return _AssignedWorkCard(work: assignedWorks[index]);
      },
    );
  }

  Widget _buildCompletedWorkList() {
    return ListView.separated(
      padding: const EdgeInsets.all(16.0),
      itemCount: completedWorks.length,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        return _CompletedWorkCard(work: completedWorks[index]);
      },
    );
  }

  Widget _buildBottomNavigationBar() {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: _bottomNavIndex,
      onTap: _onNavItemTapped,
      selectedItemColor: Theme.of(context).primaryColor,
      unselectedItemColor: const Color(0xFF7C7C7C),
      selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
      unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w400, fontSize: 12),
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.work_outline), label: 'Work'),
        BottomNavigationBarItem(icon: Icon(Icons.payments_outlined), label: 'Payments'),
        BottomNavigationBarItem(icon: Icon(Icons.description_outlined), label: 'Documents'),
        BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
      ],
    );
  }
}

// --- WIDGETS for the UI cards ---

class _AssignedWorkCard extends StatelessWidget {
  final AssignedWork work;
  const _AssignedWorkCard({required this.work});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: const BoxDecoration(
              color: Color(0xFFEFF6FF),
              borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(work.workType, style: const TextStyle(color: Color(0xFF1F2937), fontSize: 16, fontWeight: FontWeight.w600)),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: work.urgencyBgColor, borderRadius: BorderRadius.circular(20)),
                  child: Text(work.urgency, style: TextStyle(color: work.urgencyTextColor, fontSize: 12, fontWeight: FontWeight.w500)),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _InfoRow(icon: Icons.business_center, title: work.clientName, subtitle: work.clientType),
                const SizedBox(height: 12),
                _InfoRow(icon: Icons.location_on, title: work.addressLine1, subtitle: work.addressLine2),
                const SizedBox(height: 12),
                _InfoRow(icon: Icons.calendar_today, title: work.date, subtitle: work.time),
                const SizedBox(height: 16),
                Text(work.description, style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 14)),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: const Color(0xFFF0FDF4), borderRadius: BorderRadius.circular(8)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Estimated Payment', style: TextStyle(color: Color(0xFF404040), fontSize: 14)),
                      Text(work.estimatedPayment, style: const TextStyle(color: Color(0xFF1F2937), fontSize: 16, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(child: _ActionButton(label: 'Accept', backgroundColor: const Color(0xFF0C7FF2), textColor: Colors.white, onTap: () {})),
                    const SizedBox(width: 12),
                    Expanded(child: _ActionButton(label: 'Decline', backgroundColor: const Color(0xFFE5E7EB), textColor: const Color(0xFF505050), onTap: () {})),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CompletedWorkCard extends StatelessWidget {
  final CompletedWork work;
  const _CompletedWorkCard({required this.work});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: Text(work.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.black87))),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(color: const Color(0xFFDCFCE7), borderRadius: BorderRadius.circular(20)),
                  child: const Text('Completed', style: TextStyle(color: Color(0xFF166534), fontSize: 12, fontWeight: FontWeight.w500)),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _CardInfoRow(icon: Icons.calendar_today_outlined, text: work.date),
            const SizedBox(height: 8),
            _CardInfoRow(icon: Icons.location_on_outlined, text: work.location),
            const SizedBox(height: 8),
            _CardInfoRow(icon: Icons.star_outline, text: '${work.rating}/5'),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text.rich(
                  TextSpan(
                    text: 'Amount: ',
                    style: const TextStyle(fontSize: 16, color: Colors.black54),
                    children: [TextSpan(text: work.amount, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black87))],
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text('View Details', style: TextStyle(color: Theme.of(context).primaryColor, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CardInfoRow extends StatelessWidget {
  final IconData icon;
  final String text;
  const _CardInfoRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.grey.shade600, size: 18),
        const SizedBox(width: 8),
        Text(text, style: TextStyle(fontSize: 14, color: Colors.grey.shade700)),
      ],
    );
  }
}


class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  const _InfoRow({required this.icon, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: theme.primaryColor, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500, fontSize: 15)),
              const SizedBox(height: 2),
              Text(subtitle, style: theme.textTheme.bodyMedium?.copyWith(fontSize: 13)),
            ],
          ),
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String label;
  final Color backgroundColor;
  final Color textColor;
  final VoidCallback onTap;

  const _ActionButton({required this.label, required this.backgroundColor, required this.textColor, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: textColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        padding: const EdgeInsets.symmetric(vertical: 12),
        elevation: 0,
      ),
      onPressed: onTap,
      child: Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
    );
  }
}