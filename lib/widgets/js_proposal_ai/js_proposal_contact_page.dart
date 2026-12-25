import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../../theme/app_theme.dart';
import 'js_proposal_common_widgets.dart';

class JsProposalContactPage extends StatefulWidget {
  const JsProposalContactPage({super.key});

  @override
  State<JsProposalContactPage> createState() => _JsProposalContactPageState();
}

class _JsProposalContactPageState extends State<JsProposalContactPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameC = TextEditingController();
  final _emailC = TextEditingController();
  final _subC = TextEditingController();
  final _msgC = TextEditingController();

  String _selectedCategory = 'Technical Support';
  bool _sending = false;
  DateTime? _lastSubmitTime;

  final List<String> _categories = [
    'Technical Support',
    'General Inquiry',
    'App Feedback',
    'Bug Report',
    'Account Deletion',
    'Other',
  ];

  @override
  void dispose() {
    _nameC.dispose();
    _emailC.dispose();
    _subC.dispose();
    _msgC.dispose();
    super.dispose();
  }

  Future<void> _submitSupportForm() async {
    if (!_formKey.currentState!.validate()) return;

    // Anti-spam 10s cooldown rate limiting
    if (_lastSubmitTime != null &&
        DateTime.now().difference(_lastSubmitTime!).inSeconds < 10) {
      final remaining = 10 - DateTime.now().difference(_lastSubmitTime!).inSeconds;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please wait $remaining seconds before sending another message.'),
          backgroundColor: AppColors.warning,
        ),
      );
      return;
    }

    final name = _nameC.text.trim();
    final email = _emailC.text.trim();
    final subject = _subC.text.trim();
    final message = _msgC.text.trim();

    setState(() => _sending = true);
    _lastSubmitTime = DateTime.now();

    final formattedTitle = '[JS Proposal AI - $_selectedCategory] $subject';
    final formattedMessage = '''
Category: $_selectedCategory
Product: JS Proposal AI Support
From: $name ($email)

Message:
$message
''';

    try {
      final response = await http.post(
        Uri.parse('https://api.emailjs.com/api/v1.0/email/send'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'service_id': 'service_y86zxix',
          'template_id': 'template_4saj04v',
          'user_id': 'hG_ZvIeQA7f3qZWTx',
          'template_params': {
            'title': formattedTitle,
            'from_name': name,
            'from_email': email,
            'subject': subject,
            'message': formattedMessage,
            'name': name,
            'email': email,
          }
        }),
      );

      if (!mounted) return;

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Support message sent successfully! Our team will respond shortly.'),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 4),
          ),
        );
        _nameC.clear();
        _emailC.clear();
        _subC.clear();
        _msgC.clear();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to send message (${response.statusCode}): ${response.body}'),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 6),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error sending support request: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _sending = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < kBreakpoint;

    return Title(
      title: 'Customer Support — JS Proposal AI',
      color: AppColors.sand,
      child: Scaffold(
        backgroundColor: AppColors.ink,
        appBar: const JsProposalHeader(),
        body: SingleChildScrollView(
          child: Column(
            children: [
              // Header Banner
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 24 : 80,
                  vertical: isMobile ? 40 : 60,
                ),
                color: AppColors.surface,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const JsProposalSectionBadge(
                      text: 'CUSTOMER SUPPORT & INQUIRIES',
                      icon: Icons.support_agent_outlined,
                    ),
                    const SizedBox(height: 14),
                    Text('Get in Touch', style: isMobile ? AppText.h2.copyWith(fontSize: 28) : AppText.h2),
                    const SizedBox(height: 10),
                    Text(
                      'Have a question, need assistance, or facing an issue with JS Proposal AI? Send us a message and our support team will get back to you.',
                      style: AppText.body,
                    ),
                  ],
                ),
              ),

              // Form Section
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 20 : 80,
                  vertical: isMobile ? 32 : 60,
                ),
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 850),
                  padding: EdgeInsets.all(isMobile ? 24 : 40),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceCard,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Contact Support Team', style: AppText.h3),
                        const SizedBox(height: 20),

                        // Name & Email
                        isMobile
                            ? Column(
                                children: [
                                  _buildTextField('Full Name *', _nameC, 'Enter your name', Icons.person_outline),
                                  const SizedBox(height: 16),
                                  _buildEmailField(),
                                ],
                              )
                            : Row(
                                children: [
                                  Expanded(child: _buildTextField('Full Name *', _nameC, 'Enter your name', Icons.person_outline)),
                                  const SizedBox(width: 16),
                                  Expanded(child: _buildEmailField()),
                                ],
                              ),
                        const SizedBox(height: 20),

                        // Category Dropdown
                        Text('Inquiry Category *', style: AppText.bodyStrong.copyWith(fontSize: 14)),
                        const SizedBox(height: 8),
                        DropdownButtonFormField<String>(
                          initialValue: _selectedCategory,
                          dropdownColor: AppColors.surfaceCard,
                          style: AppText.bodyStrong,
                          decoration: _dec('Select inquiry category', Icons.category_outlined),
                          items: _categories.map((c) => DropdownMenuItem(value: c, child: Text(c, style: AppText.bodyStrong.copyWith(fontSize: 14)))).toList(),
                          onChanged: (val) {
                            if (val != null) setState(() => _selectedCategory = val);
                          },
                        ),
                        const SizedBox(height: 20),

                        // Subject Field
                        _buildTextField('Subject *', _subC, 'Brief subject description', Icons.subject_rounded),
                        const SizedBox(height: 20),

                        // Message Field
                        Text('Your Message *', style: AppText.bodyStrong.copyWith(fontSize: 14)),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: _msgC,
                          maxLines: 5,
                          style: AppText.bodyStrong,
                          decoration: _dec('Describe your inquiry or issue in detail...', Icons.message_outlined),
                          validator: (val) {
                            if (val == null || val.trim().isEmpty) return 'Please enter your message';
                            if (val.trim().length < 10) return 'Message must be at least 10 characters long';
                            return null;
                          },
                        ),
                        const SizedBox(height: 28),

                        // Submit Button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: _sending ? null : _submitSupportForm,
                            icon: _sending
                                ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2.2, color: AppColors.ink))
                                : const Icon(Icons.send_rounded),
                            label: Text(_sending ? 'Sending Message...' : 'Send Support Message'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.sand,
                              foregroundColor: AppColors.ink,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              textStyle: AppText.button,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              JsProposalFooter(isMobile: isMobile),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller, String hint, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppText.bodyStrong.copyWith(fontSize: 14)),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          style: AppText.bodyStrong,
          decoration: _dec(hint, icon),
          validator: (val) => (val == null || val.trim().isEmpty) ? 'This field is required' : null,
        ),
      ],
    );
  }

  Widget _buildEmailField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Email Address *', style: AppText.bodyStrong.copyWith(fontSize: 14)),
        const SizedBox(height: 8),
        TextFormField(
          controller: _emailC,
          keyboardType: TextInputType.emailAddress,
          style: AppText.bodyStrong,
          decoration: _dec('Enter your email address', Icons.email_outlined),
          validator: (val) {
            if (val == null || val.trim().isEmpty) return 'Please enter your email address';
            final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
            if (!emailRegex.hasMatch(val.trim())) return 'Please enter a valid email address';
            return null;
          },
        ),
      ],
    );
  }

  InputDecoration _dec(String hint, IconData icon) {
    return InputDecoration(
      hintText: hint,
      hintStyle: AppText.body.copyWith(fontSize: 13.5, color: AppColors.mist),
      prefixIcon: Icon(icon, color: AppColors.mist, size: 18),
      filled: true,
      fillColor: AppColors.surface,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AppColors.border)),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AppColors.border)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AppColors.sand, width: 1.5)),
    );
  }
}
