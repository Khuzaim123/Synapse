import 'package:mailer/mailer.dart';
import 'package:mailer/smtp_server.dart';

class EmailService {
  // TODO: Replace with your actual SMTP credentials when provided
  static const String _smtpUser = 'khuzaimadnana@gmail.com';
  static const String _smtpPassword =
      'fqlm opzj rbpl omec'; // App Password, NOT regular password
  static const String _smtpHost = 'smtp.gmail.com';

  static Future<bool> sendOtpEmail({
    required String recipientEmail,
    required String otp,
  }) async {
    // Configure the SMTP server
    final smtpServer = SmtpServer(
      _smtpHost,
      username: _smtpUser,
      password: _smtpPassword,
      port: 465, // Typically 465 for SSL, 587 for TLS
      ssl: true,
    );

    // Create the HTML email content
    final message =
        Message()
          ..from = const Address(_smtpUser, 'Synapse AI')
          ..recipients.add(recipientEmail)
          ..subject = 'Your Synapse Verification Code: $otp'
          ..html = '''
        <div style="font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto; padding: 20px; border: 1px solid #eee; border-radius: 10px;">
          <h2 style="color: #6366F1; text-align: center;">Welcome to Synapse</h2>
          <p style="font-size: 16px; color: #333;">Your email verification code is:</p>
          <div style="background-color: #F3F4F6; padding: 20px; text-align: center; border-radius: 8px; margin: 20px 0;">
            <h1 style="margin: 0; letter-spacing: 5px; color: #111827; font-size: 32px;">$otp</h1>
          </div>
          <p style="font-size: 14px; color: #666; text-align: center;">
            This code will expire in 1 minute. Do not share this code with anyone.
          </p>
        </div>
      ''';

    try {
      await send(message, smtpServer);
      return true; // Email sent successfully
    } catch (e) {
      print('SMTP Error: $e'); // For debugging
      return false; // Failed to send
    }
  }
}
