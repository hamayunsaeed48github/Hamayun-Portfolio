import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../../theme/app_theme.dart';
import 'js_proposal_common_widgets.dart';

class JsProposalDeleteAccountPage extends StatefulWidget {
  const JsProposalDeleteAccountPage({super.key});

  @override
  State<JsProposalDeleteAccountPage> createState() => _JsProposalDeleteAccountPageState();
}

class _JsProposalDeleteAccountPageState extends State<JsProposalDeleteAccountPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailC = TextEditingController();
  final _userIdC = TextEditingController();
  final _notesC = TextEditingController();

  String _selectedReason = 'No longer using the app';
  bool _confirmedCheckbox = false;
  bool _submitting = false;
  bool _submittedSuccess = false;
  String? _requestId;
  DateTime? _lastSubmitTime;

  final List<String> _reasons = [
    'No longer using the app',
    'Privacy or data security concerns',
    'Created a duplicate account',
    'Switching to another tool',
    'Technical issues or bugs',
    'Other reason',
  ];

  @override
  void dispose() {
    _emailC.dispose();
    _userIdC.dispose();
    _notesC.dispose();
    super.dispose();
  }

  Future<void> _submitDeletionRequest() async {
    if (!_formKey.currentState!.validate()) return;

    if (!_confirmedCheckbox) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please confirm the account deletion checkbox to proceed.'),
          backgroundColor: AppColors.warning,
        ),
      );
      return;
    }

    // Anti-spam 10s cooldown
    if (_lastSubmitTime != null &&
        DateTime.now().difference(_lastSubmitTime!).inSeconds < 10) {
      final remaining = 10 - DateTime.now().difference(_lastSubmitTime!).inSeconds;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please wait $remaining seconds before submitting another request.'),
          backgroundColor: AppColors.warning,
        ),
      );
      return;
    }

    setState(() => _submitting = true);
    _lastSubmitTime = DateTime.now();

    final email = _emailC.text.trim();
    final userId = _userIdC.text.trim();
    final notes = _notesC.text.trim();
    final reqId = 'DEL-${DateTime.now().millisecondsSinceEpoch.toString().substring(5)}';

    final messageBody = '''
[ACCOUNT DELETION REQUEST]
Product: JS Proposal AI
Request ID: $reqId
Submitted Date: ${DateTime.now().toIso8601String()}

Registered Email: $email
User ID / Handle: ${userId.isEmpty ? 'Not Provided' : userId}
Reason for Deletion: $_selectedReason
Additional Notes: ${notes.isEmpty ? 'None' : notes}

User Confirmation: Checkbox Verified (Confirmed permanent account & data removal).
Please process account & data purge within 24-48 hours.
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
            'title': '[JS Proposal AI - Account Deletion Request]',
            'from_name': email,
            'from_email': email,
            'subject': '[JS Proposal AI] Account Deletion Request ($reqId)',
            'message': messageBody,
            'name': email,
            'email': email,
          }
        }),
      );

      if (!mounted) return;

      if (response.statusCode == 200) {
        setState(() {
          _submittedSuccess = true;
          _requestId = reqId;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Account deletion request submitted successfully.'),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Submission failed (${response.statusCode}): ${response.body}'),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 6),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error submitting request: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _submitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < kBreakpoint;

    return Title(
      title: 'Account Deletion Request — JS Proposal AI',
      color: AppColors.sand,
      child: Scaffold(
        backgroundColor: AppColors.ink,
        appBar: const JsProposalHeader(),
        body: SingleChildScrollView(
          child: Column(
            children: [
              // Banner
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
                      text: 'USER DATA RIGHTS & GOOGLE PLAY COMPLIANCE',
                      icon: Icons.delete_outline,
                    ),
                    const SizedBox(height: 14),
                    Text('Account Deletion Request', style: isMobile ? AppText.h2.copyWith(fontSize: 28) : AppText.h2),
                    const SizedBox(height: 10),
                    Text(
                      'Request permanent deletion of your JS Proposal AI account and associated personal data.',
                      style: AppText.body,
                    ),
                  ],
                ),
              ),

              // Content Body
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
                  child: _submittedSuccess ? _buildSuccessCard() : _buildFormCard(isMobile),
                ),
              ),

              JsProposalFooter(isMobile: isMobile),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFormCard(bool isMobile) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Information Box
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.surfaceLight,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.info_outline, color: AppColors.sand, size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text('What happens when your account is deleted?', style: AppText.bodyStrong),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  '• Deleted Data: Your account credentials, registered email, profile details, and cloud-synced template preferences will be permanently removed.\n'
                  '• Local Data: Any draft proposals stored locally on your device can be cleared by uninstalling the app or clearing local app cache.\n'
                  '• Timeline: Account deletion requests are verified and processed within 24 to 48 hours.',
                  style: AppText.small.copyWith(height: 1.6),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          Text('Submit Account Deletion Request', style: AppText.h3),
          const SizedBox(height: 20),

          // Email Field
          Text('Registered Email Address *', style: AppText.bodyStrong.copyWith(fontSize: 14)),
          const SizedBox(height: 8),
          TextFormField(
            controller: _emailC,
            keyboardType: TextInputType.emailAddress,
            style: AppText.bodyStrong,
            decoration: _inputDec('Enter registered account email', Icons.email_outlined),
            validator: (val) {
              if (val == null || val.trim().isEmpty) return 'Please enter your registered email address';
              final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
              if (!emailRegex.hasMatch(val.trim())) return 'Please enter a valid email address';
              return null;
            },
          ),
          const SizedBox(height: 20),

          // User ID Field (Optional)
          Text('User ID or Handle (Optional)', style: AppText.bodyStrong.copyWith(fontSize: 14)),
          const SizedBox(height: 8),
          TextFormField(
            controller: _userIdC,
            style: AppText.bodyStrong,
            decoration: _inputDec('Optional Firebase User ID or handle', Icons.badge_outlined),
          ),
          const SizedBox(height: 20),

          // Reason Dropdown
          Text('Reason for Account Deletion *', style: AppText.bodyStrong.copyWith(fontSize: 14)),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            initialValue: _selectedReason,
            dropdownColor: AppColors.surfaceCard,
            style: AppText.bodyStrong,
            decoration: _inputDec('Select reason', Icons.list_alt_rounded),
            items: _reasons.map((r) => DropdownMenuItem(value: r, child: Text(r, style: AppText.bodyStrong.copyWith(fontSize: 14)))).toList(),
            onChanged: (val) {
              if (val != null) setState(() => _selectedReason = val);
            },
          ),
          const SizedBox(height: 20),

          // Additional Notes Field
          Text('Additional Details or Notes (Optional)', style: AppText.bodyStrong.copyWith(fontSize: 14)),
          const SizedBox(height: 8),
          TextFormField(
            controller: _notesC,
            maxLines: 3,
            style: AppText.bodyStrong,
            decoration: _inputDec('Provide any additional feedback or details...', Icons.notes_outlined),
          ),
          const SizedBox(height: 24),

          // Confirmation Checkbox
          Material(
            color: Colors.transparent,
            child: CheckboxListTile(
              value: _confirmedCheckbox,
              activeColor: AppColors.sand,
              checkColor: AppColors.ink,
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              title: Text(
                'I confirm that I want to delete my account and understand that associated account data will be permanently removed.',
                style: AppText.small.copyWith(color: AppColors.paper, fontSize: 13),
              ),
              onChanged: (val) => setState(() => _confirmedCheckbox = val ?? false),
            ),
          ),
          const SizedBox(height: 28),

          // Submit Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _submitting ? null : _submitDeletionRequest,
              icon: _submitting
                  ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.ink))
                  : const Icon(Icons.delete_forever),
              label: Text(_submitting ? 'Submitting Request...' : 'Confirm Account Deletion Request'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.warning,
                foregroundColor: AppColors.ink,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                textStyle: AppText.button,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSuccessCard() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: const BoxDecoration(
            color: AppColors.success,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.check, color: AppColors.ink, size: 40),
        ),
        const SizedBox(height: 24),
        Text('Deletion Request Submitted', style: AppText.h3),
        const SizedBox(height: 12),
        Text(
          'Your account deletion request has been logged and sent to our support team.',
          style: AppText.body,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.surfaceLight,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            children: [
              Text('Request Reference ID', style: AppText.small),
              const SizedBox(height: 4),
              SelectableText(
                _requestId ?? 'DEL-CONFIRMED',
                style: AppText.mono.copyWith(fontSize: 16, color: AppColors.sand, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Text(
                'A confirmation email will be dispatched to ${_emailC.text.trim()} once the account purge is completed (within 24-48 hours).',
                style: AppText.small,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        const SizedBox(height: 32),
        ElevatedButton.icon(
          onPressed: () {
            setState(() {
              _submittedSuccess = false;
              _emailC.clear();
              _userIdC.clear();
              _notesC.clear();
              _confirmedCheckbox = false;
            });
          },
          icon: const Icon(Icons.refresh),
          label: const Text('Submit Another Request'),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.sand,
            foregroundColor: AppColors.ink,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          ),
        ),
      ],
    );
  }

  InputDecoration _inputDec(String hint, IconData icon) {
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
