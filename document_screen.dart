import 'package:flutter/material.dart';

// Dummy data for uploaded and required documents
final uploadedDocs = [
  {
    "title": "Engineering License",
    "type": "PDF",
    "icon": Icons.picture_as_pdf_rounded,
    "iconColor": Color(0xFF2196F3),
    "bgColor": Color(0xFFE3F2FD),
    "size": "2.4 MB",
    "uploaded": "Uploaded 2 weeks ago",
  },
  {
    "title": "ID Proof",
    "type": "JPG",
    "icon": Icons.image_rounded,
    "iconColor": Color(0xFF0288D1),
    "bgColor": Color(0xFFE0F7FA),
    "size": "1.1 MB",
    "uploaded": "Uploaded 1 month ago",
  },
  {
    "title": "Resume",
    "type": "DOCX",
    "icon": Icons.description_rounded,
    "iconColor": Color(0xFF1976D2),
    "bgColor": Color(0xFFEEF2FF),
    "size": "780 KB",
    "uploaded": "Uploaded 2 months ago",
  },
];

final requiredDocs = [
  {
    "title": "Professional Certification",
    "desc": "Upload your professional engineering certification",
  },
  {
    "title": "Address Proof",
    "desc": "Upload a utility bill or any valid address proof",
  },
  {
    "title": "Insurance Certificate",
    "desc": "Upload your professional liability insurance",
  },
];

class DocumentScreen extends StatelessWidget {
  const DocumentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFDFA),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(56),
        child: Container(
          color: Colors.transparent,
          padding: const EdgeInsets.only(left: 22, right: 18, top: 15, bottom: 7),
          child: Row(
            children: [
              const Text(
                'Documents',
                style: TextStyle(
                  color: Color(0xFF222B45),
                  fontSize: 22,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () {},
                child: Container(
                  width: 34,
                  height: 34,
                  decoration: const BoxDecoration(
                    color: Color(0xFF0C7FF2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.add, color: Colors.white, size: 22),
                ),
              ),
            ],
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
        children: [
          // Uploaded Documents Section
          const SizedBox(height: 10),
          _SectionHeader(
            title: "Uploaded Documents",
            action: "View All",
            onTap: () {},
            actionColor: const Color(0xFF0C7FF2),
          ),
          const SizedBox(height: 10),
          ...uploadedDocs.map((doc) => _UploadedDocCard(doc: doc)).toList(),
          const SizedBox(height: 30),
          // Required Documents Section
          _SectionHeader(
            title: "Required Documents",
            action: "${requiredDocs.length} pending",
            onTap: () {},
            actionColor: const Color(0xFF7C7C7C),
          ),
          const SizedBox(height: 10),
          ...requiredDocs.map((doc) => _RequiredDocCard(doc: doc)).toList(),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String action;
  final VoidCallback onTap;
  final Color? actionColor;
  const _SectionHeader({
    required this.title,
    required this.action,
    required this.onTap,
    this.actionColor,
  });
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(title,
            style: const TextStyle(
                color: Color(0xFF222B45),
                fontSize: 18,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w700)),
        const Spacer(),
        GestureDetector(
          onTap: onTap,
          child: Text(
            action,
            style: TextStyle(
              color: actionColor ?? const Color(0xFF0C7FF2),
              fontSize: 13,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }
}

class _UploadedDocCard extends StatelessWidget {
  final Map<String, dynamic> doc;
  const _UploadedDocCard({required this.doc});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(9),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFF6F6F6),
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 13),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // File Icon
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: doc['bgColor'] as Color? ?? const Color(0xFFE3F2FD),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(doc['icon'] as IconData? ?? Icons.insert_drive_file, color: doc['iconColor'] as Color? ?? Color(0xFF2196F3), size: 24),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    doc['title'] ?? '',
                    style: const TextStyle(
                      color: Color(0xFF222B45),
                      fontSize: 16,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    "${doc['type'] ?? ''} • ${doc['size'] ?? ''} • ${doc['uploaded'] ?? ''}",
                    style: const TextStyle(
                      color: Color(0xFF7C7C7C),
                      fontSize: 12,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 7),
            IconButton(
              icon: const Icon(Icons.download_rounded, color: Color(0xFF7C7C7C), size: 22),
              onPressed: () {},
              splashRadius: 20,
              tooltip: "Download",
            ),
          ],
        ),
      ),
    );
  }
}

class _RequiredDocCard extends StatelessWidget {
  final Map<String, dynamic> doc;
  const _RequiredDocCard({required this.doc});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(9),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFF6F6F6),
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  doc['title'] ?? '',
                  style: const TextStyle(
                    color: Color(0xFF222B45),
                    fontSize: 16,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF6C3),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Required',
                  style: TextStyle(
                    color: Color(0xFFA16207),
                    fontSize: 12,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            doc['desc'] ?? '',
            style: const TextStyle(
              color: Color(0xFF7C7C7C),
              fontSize: 13,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 13),
          SizedBox(
            width: double.infinity,
            height: 44,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0C7FF2),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(7),
                ),
                elevation: 0,
              ),
              icon: const Icon(Icons.upload, color: Colors.white, size: 19),
              label: const Text(
                'Upload Document',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w600,
                ),
              ),
              onPressed: () {},
            ),
          ),
        ],
      ),
    );
  }
}