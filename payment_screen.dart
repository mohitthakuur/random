import 'package:flutter/material.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  // Dummy transaction data
  final List<Map<String, dynamic>> transactions = [
    {
      "title": "Structural Design Project",
      "date": "May 25, 2023",
      "amount": "+ ₹8,500",
      "status": "Completed",
      "amountColor": Color(0xFF16A34A),
    },
    {
      "title": "Highway Assessment",
      "date": "May 18, 2023",
      "amount": "+ ₹12,800",
      "status": "Completed",
      "amountColor": Color(0xFF16A34A),
    },
    {
      "title": "Electrical System Audit",
      "date": "May 10, 2023",
      "amount": "+ ₹7,200",
      "status": "Completed",
      "amountColor": Color(0xFF16A34A),
    },
    {
      "title": "Withdrawal to Bank",
      "date": "May 05, 2023",
      "amount": "- ₹15,000",
      "status": "Processed",
      "amountColor": Color(0xFFEF4444),
    },
    {
      "title": "Water Treatment Project",
      "date": "Apr 28, 2023",
      "amount": "+ ₹9,500",
      "status": "Completed",
      "amountColor": Color(0xFF16A34A),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFDFA),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(56),
        child: AppBar(
          backgroundColor: Colors.white,
          elevation: 1,
          leadingWidth: 130,
          leading: Padding(
            padding: const EdgeInsets.only(left: 18, right: 6, top: 3, bottom: 3),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Image.asset(
                'assets/images/logo.png',
                height: 30,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => const Text(
                  'engineers',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    fontFamily: 'Poppins',
                    fontSize: 18,
                    height: 1,
                    letterSpacing: 0.1,
                  ),
                ),
              ),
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
            const SizedBox(width: 10),
          ],
        ),
      ),
      body: Column(
        children: [
          // Tab bar
          Row(
            children: [
              _PaymentTabButton(
                text: 'Transactions',
                selected: true,
                onTap: () {},
              ),
              _PaymentTabButton(
                text: 'Wallet',
                selected: false,
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Navigate to Wallet tab')),
                  );
                },
              ),
            ],
          ),
          // Stats cards
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            child: Row(
              children: [
                Expanded(
                  child: _StatCard(
                    label: 'Total Earned',
                    value: '₹45,250',
                    color: const Color(0xFFEFF6FF),
                    valueColor: const Color(0xFF0C7FF2),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _StatCard(
                    label: 'This Month',
                    value: '₹12,800',
                    color: const Color(0xFFF0FDF4),
                    valueColor: const Color(0xFF16A34A),
                  ),
                ),
              ],
            ),
          ),
          // Recent Transactions header
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
            child: Row(
              children: [
                const Text(
                  'Recent Transactions',
                  style: TextStyle(
                    color: Color(0xFF374151),
                    fontSize: 14,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Spacer(),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.filter_alt_outlined, size: 18, color: Color(0xFF4B5563)),
                  label: const Text(
                    'Filter',
                    style: TextStyle(
                      color: Color(0xFF4B5563),
                      fontSize: 14,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFF4B5563),
                    padding: EdgeInsets.zero,
                  ),
                ),
              ],
            ),
          ),
          // Transaction list
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
              itemCount: transactions.length,
              separatorBuilder: (_, __) => const SizedBox(height: 13),
              itemBuilder: (context, index) {
                final tx = transactions[index];
                return _TransactionCard(
                  title: tx['title'],
                  date: tx['date'],
                  amount: tx['amount'],
                  status: tx['status'],
                  amountColor: tx['amountColor'],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// --- Payment Tab Bar ---
class _PaymentTabButton extends StatelessWidget {
  final String text;
  final bool selected;
  final VoidCallback onTap;
  const _PaymentTabButton({
    required this.text,
    required this.selected,
    required this.onTap,
  });
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 50,
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border(
              bottom: BorderSide(
                color: selected ? const Color(0xFF0C7FF2) : Colors.transparent,
                width: 2.5,
              ),
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            text,
            style: TextStyle(
              color: selected ? const Color(0xFF0C7FF2) : const Color(0xFF5C5C5C),
              fontSize: 16,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}

// --- Stat Card ---
class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final Color valueColor;
  const _StatCard({
    required this.label,
    required this.value,
    required this.color,
    required this.valueColor,
  });
  @override
  Widget build(BuildContext context) {
    // REMOVE height, let content + padding decide size to avoid 1px overflow
    return IntrinsicHeight(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 11),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: const TextStyle(
                color: Color(0xFF6B7280),
                fontSize: 14,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              value,
              style: TextStyle(
                color: valueColor,
                fontSize: 18,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- Transaction Card ---
class _TransactionCard extends StatelessWidget {
  final String title;
  final String date;
  final String amount;
  final String status;
  final Color amountColor;
  const _TransactionCard({
    required this.title,
    required this.date,
    required this.amount,
    required this.status,
    required this.amountColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFDFA),
        border: Border.all(color: const Color(0xFFF3F4F6), width: 1),
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0C000000),
            blurRadius: 2,
            offset: Offset(0, 0),
            spreadRadius: 0,
          )
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFFDBEAFE),
              borderRadius: BorderRadius.circular(9999),
            ),
            child: const Icon(Icons.account_balance_wallet, color: Color(0xFF0C7FF2), size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  date,
                  style: const TextStyle(
                    color: Color(0xFF6B7280),
                    fontSize: 12,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                amount,
                style: TextStyle(
                  color: amountColor,
                  fontSize: 16,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                status,
                style: const TextStyle(
                  color: Color(0xFF6B7280),
                  fontSize: 12,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}