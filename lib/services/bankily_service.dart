import 'package:url_launcher/url_launcher.dart';

class BankilyPaymentResult {
  final bool success;
  final String? transactionId;
  final String? errorMessage;
  final String? ussdCode;
  final Map<String, dynamic>? paymentData;

  BankilyPaymentResult({
    required this.success,
    this.transactionId,
    this.errorMessage,
    this.ussdCode,
    this.paymentData,
  });
}

class BankilyService {
  final String merchantId;
  final String merchantCode;

  BankilyService({
    required this.merchantId,
    required this.merchantCode,
  });

  /// Generate USSD code for Bankily payment
  /// Format: *144*MERCHANT_CODE*AMOUNT*REFERENCE#
  String _generateUSSDCode(double amount, String reference) {
    // Remove decimals for USSD code
    final amountStr = amount.toStringAsFixed(0);

    // Generate USSD code for Bankily
    // *144*[MerchantCode]*[Amount]*[Reference]#
    final ussdCode = '*144*$merchantCode*$amountStr*$reference#';

    return ussdCode;
  }

  /// Process payment via Bankily USSD
  Future<BankilyPaymentResult> processPayment({
    required double amount,
    required String customerPhone,
    required String orderReference,
    String? customerName,
  }) async {
    try {
      // Validate phone number (Mauritanian format)
      if (!_isValidMauritaniaPhone(customerPhone)) {
        return BankilyPaymentResult(
          success: false,
          errorMessage: 'Numéro de téléphone mauritanien invalide',
        );
      }

      // Generate unique transaction reference
      final transactionRef = 'CMD${DateTime.now().millisecondsSinceEpoch}';

      // Generate USSD code
      final ussdCode = _generateUSSDCode(amount, transactionRef);

      // Return payment result with USSD code
      return BankilyPaymentResult(
        success: true,
        transactionId: transactionRef,
        ussdCode: ussdCode,
        paymentData: {
          'merchant_id': merchantId,
          'merchant_code': merchantCode,
          'amount': amount,
          'customer_phone': customerPhone,
          'transaction_ref': transactionRef,
          'order_reference': orderReference,
          'ussd_code': ussdCode,
          'timestamp': DateTime.now().toIso8601String(),
        },
      );

    } catch (e) {
      return BankilyPaymentResult(
        success: false,
        errorMessage: 'Erreur Bankily: $e',
      );
    }
  }

  /// Launch USSD dialer with the payment code
  Future<bool> launchUSSDPayment(String ussdCode) async {
    try {
      // Remove any spaces and ensure proper format
      final formattedCode = ussdCode.replaceAll(' ', '');

      // Launch USSD dialer
      final launched = await launchUrl(Uri.parse('tel:$formattedCode'));

      return launched;
    } catch (e) {
      return false;
    }
  }

  /// Validate Mauritania phone number
  bool _isValidMauritaniaPhone(String phone) {
    // Remove any spaces, dashes, or plus signs
    final cleanedPhone = phone.replaceAll(RegExp(r'[\s\-+]'), '');

    // Mauritania phone regex:
    // - Starts with 2, 3, 4 (mobile numbers)
    // - 8 digits total
    final mauritaniaRegex = RegExp(r'^[234]\d{7}$');

    return mauritaniaRegex.hasMatch(cleanedPhone);
  }

  /// Verify payment status (you would implement this with actual Bankily API)
  Future<BankilyPaymentResult> verifyPayment(String transactionId) async {
    try {
      // In a real implementation, you would call Bankily API here
      // to verify if the payment was completed

      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 2));

      // For demo purposes, assume payment is successful
      // In production, you would check actual payment status from Bankily
      return BankilyPaymentResult(
        success: true,
        transactionId: transactionId,
        paymentData: {
          'status': 'completed',
          'verified_at': DateTime.now().toIso8601String(),
        },
      );
    } catch (e) {
      return BankilyPaymentResult(
        success: false,
        errorMessage: 'Erreur de vérification: $e',
      );
    }
  }

  /// Get payment instructions for the user
  Map<String, String> getPaymentInstructions(String ussdCode) {
    return {
      'step1': 'Composez le code USSD:',
      'ussd_code': ussdCode,
      'step2': 'Appuyez sur "Appeler"',
      'step3': 'Suivez les instructions à l\'écran',
      'step4': 'Entrez votre code PIN Bankily',
      'step5': 'Confirmez le montant et le bénéficiaire',
      'step6': 'Validez la transaction',
      'step7': 'Attendez le SMS de confirmation',
      'note': 'Assurez-vous d\'avoir suffisamment de crédit sur votre compte Bankily',
    };
  }
}