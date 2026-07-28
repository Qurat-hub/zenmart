import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../services/auth_service.dart';
import '../../widgets/primary_button.dart';
import '../role_router.dart';

/// Verifies a phone number via Firebase's OTP (SMS code) flow after signup.
/// Links the phone to the existing email session and navigates to [RoleRouter].
class OtpVerificationScreen extends StatefulWidget {
  final String phoneNumber;

  const OtpVerificationScreen({
    super.key,
    required this.phoneNumber,
  });

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final AuthService _authService = AuthService();
  final List<TextEditingController> _controllers =
      List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());

  String? _verificationId;
  bool _isSending = true;
  bool _isVerifying = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _sendCode();
  }

  Future<void> _sendCode() async {
    setState(() {
      _isSending = true;
      _error = null;
    });
    try {
      await _authService.sendOtp(
        phoneNumber: widget.phoneNumber,
        onCodeSent: (id) => setState(() {
          _verificationId = id;
          _isSending = false;
        }),
        onError: (e) => setState(() {
          _error = e.message ?? 'Failed to send code';
          _isSending = false;
        }),
      );
    } catch (e) {
      setState(() {
        _error = 'Failed to send code. You can skip this step for now.';
        _isSending = false;
      });
    }
  }

  Future<void> _verifyCode() async {
    if (_verificationId == null) return;
    final code = _controllers.map((c) => c.text).join();
    if (code.length != 6) {
      setState(() => _error = 'Enter the full 6-digit code');
      return;
    }

    setState(() {
      _isVerifying = true;
      _error = null;
    });

    try {
      await _authService.linkPhoneOtp(
        verificationId: _verificationId!,
        smsCode: code,
      );
      if (mounted) _goToDashboard();
    } on FirebaseAuthException catch (e) {
      setState(() => _error = e.message ?? 'Invalid code');
    } finally {
      if (mounted) setState(() => _isVerifying = false);
    }
  }

  void _goToDashboard() {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const RoleRouter()),
      (route) => false,
    );
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Verify Phone Number')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.sms_outlined, size: 56),
              const SizedBox(height: 16),
              Text(
                'Enter verification code',
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text('Sent to ${widget.phoneNumber}'),
              const SizedBox(height: 28),
              if (_isSending)
                const Center(child: CircularProgressIndicator())
              else
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(6, (i) => _otpBox(i)),
                ),
              if (_error != null) ...[
                const SizedBox(height: 12),
                Text(_error!, style: const TextStyle(color: Colors.red)),
              ],
              const SizedBox(height: 28),
              PrimaryButton(
                label: 'Verify',
                isLoading: _isVerifying,
                onPressed: _verificationId == null ? null : _verifyCode,
              ),
              const SizedBox(height: 12),
              Center(
                child: TextButton(
                  onPressed: _isSending ? null : _sendCode,
                  child: const Text('Resend Code'),
                ),
              ),
              Center(
                child: TextButton(
                  onPressed: _goToDashboard,
                  child: const Text('Skip for now'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _otpBox(int index) {
    return SizedBox(
      width: 44,
      child: TextField(
        controller: _controllers[index],
        focusNode: _focusNodes[index],
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        style: const TextStyle(fontSize: 20),
        decoration: const InputDecoration(counterText: ''),
        onChanged: (value) {
          if (value.isNotEmpty && index < 5) {
            _focusNodes[index + 1].requestFocus();
          } else if (value.isEmpty && index > 0) {
            _focusNodes[index - 1].requestFocus();
          }
        },
      ),
    );
  }
}
