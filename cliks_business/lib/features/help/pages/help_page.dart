import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../widgets/app_ui_kit.dart';
import '../../../widgets/bento/bento.dart';

class HelpPage extends ConsumerStatefulWidget {
  const HelpPage({super.key});

  @override
  ConsumerState<HelpPage> createState() => _HelpPageState();
}

class _HelpPageState extends ConsumerState<HelpPage> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _explanationController = TextEditingController();
  String _selectedPriority = 'Medium - Performance/Glitch';
  final Set<int> _expandedFaqs = {};

  final List<Map<String, dynamic>> _tickets = [];

  final List<Map<String, String>> _faqs = [
    {
      'question': 'How do I reset my password?',
      'answer':
          "You can reset your password by going to the Profile page, navigating to the 'Security & Access' tab (if available) or clicking 'Forgot Password' on the login screen. Follow the email instructions to create a new one.",
    },
    {
      'question': 'Can I export my financial data?',
      'answer':
          "Yes! Navigate to the 'Profile' page and select the 'Data & Backup' tab. There you will find options to export your data as CSV or JSON format.",
    },
    {
      'question': 'How do I add a new team member?',
      'answer':
          "Team management features are available in the 'People' section under 'Books'. You can invite members via email and assign them roles such as Admin, Editor, or Viewer.",
    },
    {
      'question': 'Is my data secure?',
      'answer':
          'We use industry-standard encryption for all data transmission and storage. Your financial information is never shared with third parties without your explicit consent.',
    },
    {
      'question': 'Can I use the app offline?',
      'answer':
          'Currently, the application requires an active internet connection to sync data in real-time. An offline mode is planned for future updates.',
    },
  ];

  @override
  void dispose() {
    _scrollController.dispose();
    _subjectController.dispose();
    _explanationController.dispose();
    super.dispose();
  }

  void _lodgeTicket() {
    final subject = _subjectController.text.trim();
    final explanation = _explanationController.text.trim();

    if (subject.isEmpty) {
      AppSnackbar.show(
        context,
        'Please enter an issue subject before lodging a ticket.',
        type: SnackType.warning,
      );
      return;
    }

    setState(() {
      _tickets.insert(0, {
        'id': '#TKT-${1000 + _tickets.length}',
        'subject': subject,
        'priority': _selectedPriority,
        'explanation': explanation,
        'date': 'Today',
      });
      _subjectController.clear();
      _explanationController.clear();
    });

    AppSnackbar.show(
      context,
      'Support ticket lodged successfully! Ticket ${_tickets.first['id']} has been created.',
      type: SnackType.success,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMacOS = Theme.of(context).platform == TargetPlatform.macOS;

    return Scaffold(
      primary: false,
      backgroundColor: isMacOS ? const Color(0xFFF8F9FB) : Colors.white,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isMobile = constraints.maxWidth < 900;
            final paddingVal = isMobile ? 16.0 : (isMacOS ? 24.0 : 32.0);
            final sectionGap = isMobile ? 16.0 : 24.0;

            return ScrollConfiguration(
              behavior: ScrollConfiguration.of(context).copyWith(scrollbars: false),
              child: SingleChildScrollView(
                controller: _scrollController,
                primary: false,
                physics: const ClampingScrollPhysics(),
                padding: EdgeInsets.fromLTRB(
                  paddingVal,
                  paddingVal,
                  paddingVal,
                  isMobile ? 28.0 : paddingVal,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (isMacOS) ...[
                      MacOsSoftUiBentoHero(
                        margin: EdgeInsets.zero,
                        title: 'Help & Customer Support Hub',
                        mainValue: '24/7 SLA Support',
                        subtitle:
                            'Access interactive FAQs, documentation guides or lodge priority support tickets',
                        badgeText: 'ENTERPRISE DESK ONLINE',
                        badgeIcon: LucideIcons.lifeBuoy,
                        isMobile: isMobile,
                        chips: [
                          MacOsBentoHeroChip(
                            label: 'Open Support Tickets',
                            value: '${_tickets.length} Active',
                            icon: LucideIcons.ticket,
                            accentColor: const Color(0xFF166534),
                          ),
                          MacOsBentoHeroChip(
                            label: 'Average Response Time',
                            value: '< 15 mins',
                            icon: LucideIcons.clock,
                            accentColor: const Color(0xFF2563EB),
                          ),
                          MacOsBentoHeroChip(
                            label: 'Knowledgebase Articles',
                            value: '${_faqs.length} Guides',
                            icon: LucideIcons.bookOpen,
                            accentColor: const Color(0xFFD97706),
                          ),
                        ],
                      ),
                      SizedBox(height: sectionGap),
                    ] else ...[
                      // Header Pill Badge: HELP CENTER
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFF166534),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Text(
                          'HELP CENTER',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                      SizedBox(height: isMobile ? 10 : 12),

                      // Title
                      Text(
                        'Help & Customer Support',
                        style: TextStyle(
                          fontSize: isMobile ? 24 : 32,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF166534),
                          letterSpacing: -0.5,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 6),

                      // Subtitle
                      Text(
                        'Access common guides or log direct tickets to our dedicated customer support squad.',
                        style: TextStyle(
                          fontSize: isMobile ? 13 : 13.5,
                          color: const Color(0xFF4B5563),
                          height: 1.4,
                        ),
                      ),
                      SizedBox(height: isMobile ? 20 : 32),
                    ],

                    // Responsive layout: stacked on mobile, two-column on desktop
                    if (isMobile)
                      Column(
                        children: [
                          _buildTicketForm(isMobile: true),
                          SizedBox(height: sectionGap),
                          _buildSupportLogCard(isMobile: true),
                          SizedBox(height: sectionGap),
                          _buildFaqCard(isMobile: true),
                          SizedBox(height: sectionGap),
                          _buildDirectSupportCard(isMobile: true),
                        ],
                      )
                    else
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Left Column
                          Expanded(
                            child: Column(
                              children: [
                                _buildTicketForm(isMobile: false),
                                const SizedBox(height: 24),
                                _buildSupportLogCard(isMobile: false),
                              ],
                            ),
                          ),
                          const SizedBox(width: 24),
                          // Right Column
                          Expanded(
                            child: Column(
                              children: [
                                _buildFaqCard(isMobile: false),
                                const SizedBox(height: 24),
                                _buildDirectSupportCard(isMobile: false),
                              ],
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildTicketForm({required bool isMobile}) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 16 : 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(isMobile ? 16 : 20),
        border: Border.all(color: const Color(0xFFE5E7EB), width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: const Color(0xFFDCF2E4),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Center(
                  child: Icon(
                    LucideIcons.messageSquare,
                    color: Color(0xFF166534),
                    size: 16,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Open a Support Ticket',
                  style: TextStyle(
                    fontSize: isMobile ? 16.5 : 18,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF111827),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: isMobile ? 18 : 24),

          // Issue Subject
          const Text(
            'ISSUE SUBJECT',
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.bold,
              color: Color(0xFF6B7280),
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 8),
          NotificationListener<ScrollNotification>(
            onNotification: (_) => true,
            child: TextField(
              controller: _subjectController,
              style: const TextStyle(fontSize: 13.5, color: Color(0xFF111827)),
              decoration: InputDecoration(
                hintText: 'e.g. Invoicing tax breakdown looks wrong',
                hintStyle: const TextStyle(fontSize: 13, color: Color(0xFF9CA3AF)),
                filled: true,
                fillColor: const Color(0xFFF9FAFB),
                contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Color(0xFF166534), width: 1.5),
                ),
              ),
            ),
          ),
          SizedBox(height: isMobile ? 16 : 20),

          // Severity Priority
          const Text(
            'SEVERITY PRIORITY',
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.bold,
              color: Color(0xFF6B7280),
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 8),
          NotificationListener<ScrollNotification>(
            onNotification: (_) => true,
            child: DropdownButtonFormField<String>(
              value: _selectedPriority,
              isExpanded: true,
              icon: const Icon(LucideIcons.chevronDown, color: Color(0xFF166534), size: 16),
              style: const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                color: Color(0xFF166534),
              ),
              decoration: InputDecoration(
                filled: true,
                fillColor: const Color(0xFFF9FAFB),
                contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Color(0xFF166534), width: 1.5),
                ),
              ),
              dropdownColor: Colors.white,
              onChanged: (val) {
                if (val != null) setState(() => _selectedPriority = val);
              },
              items: [
                'Low - General Question',
                'Medium - Performance/Glitch',
                'High - Workflow Blocked',
                'Critical - System Outage',
              ].map((p) {
                return DropdownMenuItem(
                  value: p,
                  child: Text(
                    p,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: p == 'Medium - Performance/Glitch'
                          ? const Color(0xFF166534)
                          : const Color(0xFF111827),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          SizedBox(height: isMobile ? 16 : 20),

          // Detailed Explanation
          const Text(
            'DETAILED EXPLANATION',
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.bold,
              color: Color(0xFF6B7280),
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 8),
          NotificationListener<ScrollNotification>(
            onNotification: (_) => true,
            child: TextField(
              controller: _explanationController,
              maxLines: 4,
              scrollPhysics: const ClampingScrollPhysics(),
              style: const TextStyle(fontSize: 13.5, color: Color(0xFF111827)),
              decoration: InputDecoration(
                hintText:
                    'Please describe exactly what you were doing, what went wrong, and how our support specialists can assist you.',
                hintStyle: const TextStyle(fontSize: 13, color: Color(0xFF9CA3AF), height: 1.4),
                filled: true,
                fillColor: const Color(0xFFF9FAFB),
                contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Color(0xFF166534), width: 1.5),
                ),
              ),
            ),
          ),
          SizedBox(height: isMobile ? 20 : 24),

          // Submit Button
          SizedBox(
            width: double.infinity,
            height: 46,
            child: ElevatedButton.icon(
              onPressed: _lodgeTicket,
              icon: const Icon(LucideIcons.send, size: 16),
              label: const Text(
                'Lodge Support Ticket',
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF047857),
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSupportLogCard({required bool isMobile}) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 16 : 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(isMobile ? 16 : 20),
        border: Border.all(color: const Color(0xFFE5E7EB), width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Center(
                        child: Icon(
                          LucideIcons.activity,
                          color: Color(0xFF64748B),
                          size: 16,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'My Support Log',
                        style: TextStyle(
                          fontSize: isMobile ? 16.5 : 18,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF111827),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${_tickets.length} logged',
                  style: const TextStyle(
                    color: Color(0xFF475569),
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: isMobile ? 20 : 32),
          if (_tickets.isEmpty)
            Padding(
              padding: EdgeInsets.symmetric(vertical: isMobile ? 14 : 20),
              child: const Center(
                child: Text(
                  'No filed tickets detected in your system history.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF94A3B8),
                  ),
                ),
              ),
            )
          else
            Column(
              children: _tickets.map((t) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: const Color(0xFFE5E7EB)),
                  ),
                  child: isMobile
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFDCF2E4),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(
                                    t['id'] ?? '#TKT',
                                    style: const TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF166534),
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFEFF6FF),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: const Text(
                                    'Under Review',
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF2563EB),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              t['subject'] ?? '',
                              style: const TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF1E293B),
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              '${t['priority']} • ${t['date']}',
                              style: const TextStyle(
                                fontSize: 11.5,
                                color: Color(0xFF64748B),
                              ),
                            ),
                          ],
                        )
                      : Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: const Color(0xFFDCF2E4),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                t['id'] ?? '#TKT',
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF166534),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    t['subject'] ?? '',
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF1E293B),
                                    ),
                                  ),
                                  Text(
                                    '${t['priority']} • ${t['date']}',
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: Color(0xFF64748B),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: const Color(0xFFEFF6FF),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: const Text(
                                'Under Review',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF2563EB),
                                ),
                              ),
                            ),
                          ],
                        ),
                );
              }).toList(),
            ),
        ],
      ),
    );
  }

  Widget _buildFaqCard({required bool isMobile}) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 16 : 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(isMobile ? 16 : 20),
        border: Border.all(color: const Color(0xFFE5E7EB), width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: const Color(0xFFDCF2E4),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Center(
                  child: Icon(
                    LucideIcons.helpCircle,
                    color: Color(0xFF166534),
                    size: 16,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Frequently Asked Questions',
                  style: TextStyle(
                    fontSize: isMobile ? 16.5 : 18,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF111827),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: isMobile ? 8 : 16),
          ...List.generate(_faqs.length, (index) {
            final faq = _faqs[index];
            final isLast = index == _faqs.length - 1;
            final isExpanded = _expandedFaqs.contains(index);

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InkWell(
                  onTap: () {
                    setState(() {
                      if (isExpanded) {
                        _expandedFaqs.remove(index);
                      } else {
                        _expandedFaqs.add(index);
                      }
                    });
                  },
                  borderRadius: BorderRadius.circular(8),
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: isMobile ? 13 : 16),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            faq['question']!,
                            style: TextStyle(
                              fontSize: isMobile ? 14 : 14.5,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF1E293B),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        AnimatedRotation(
                          turns: isExpanded ? 0.5 : 0.0,
                          duration: const Duration(milliseconds: 200),
                          child: const Icon(
                            LucideIcons.chevronDown,
                            size: 18,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                AnimatedCrossFade(
                  firstChild: const SizedBox.shrink(),
                  secondChild: Padding(
                    padding: EdgeInsets.only(
                      bottom: isMobile ? 14 : 16,
                      left: 2,
                      right: isMobile ? 4 : 16,
                    ),
                    child: Text(
                      faq['answer']!,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF64748B),
                        height: 1.5,
                      ),
                    ),
                  ),
                  crossFadeState:
                      isExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                  duration: const Duration(milliseconds: 200),
                ),
                if (!isLast)
                  const Divider(height: 1, color: Color(0xFFF1F5F9)),
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _buildDirectSupportCard({required bool isMobile}) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 16 : 24),
      decoration: BoxDecoration(
        color: const Color(0xFF166534),
        borderRadius: BorderRadius.circular(isMobile ? 16 : 20),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -30,
            right: -30,
            child: Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.05),
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Center(
                      child: Icon(
                        LucideIcons.mail,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Direct Support Coordinates',
                      style: TextStyle(
                        fontSize: isMobile ? 16.5 : 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Text(
                'Need instant answers or have specialized billing queries? Get in touch directly via our channels below:',
                style: TextStyle(
                  fontSize: 12.5,
                  color: Colors.white70,
                  height: 1.4,
                ),
              ),
              SizedBox(height: isMobile ? 16 : 20),
              _buildCoordinateTile(
                icon: LucideIcons.mail,
                label: 'EMAIL SUPPORT',
                value: 'support@beta-softnet.com',
              ),
              const SizedBox(height: 12),
              _buildCoordinateTile(
                icon: LucideIcons.globe,
                label: 'OFFICIAL PORTAL',
                value: 'beta-softnet.com',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCoordinateTile({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          Clipboard.setData(ClipboardData(text: value));
          AppSnackbar.show(
            context,
            'Copied $value to clipboard',
            type: SnackType.success,
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
          ),
          child: Row(
            children: [
              Icon(
                icon,
                color: Colors.white70,
                size: 18,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: const TextStyle(
                        fontSize: 9.5,
                        fontWeight: FontWeight.bold,
                        color: Colors.white60,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      value,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(
                LucideIcons.copy,
                color: Colors.white54,
                size: 15,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
