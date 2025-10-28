import 'package:flutter/material.dart';
import '../services/bankily_service.dart';
import '../models/order_model.dart';

class BankilyPaymentScreen extends StatefulWidget {
  final CustomerOrder order;
  final double totalAmount;
  final BankilyService bankilyService;

  const BankilyPaymentScreen({
    Key? key,
    required this.order,
    required this.totalAmount,
    required this.bankilyService,
  }) : super(key: key);

  @override
  _BankilyPaymentScreenState createState() => _BankilyPaymentScreenState();
}

class _BankilyPaymentScreenState extends State<BankilyPaymentScreen> {
  bool _isProcessing = false;
  bool _paymentInitiated = false;
  bool _paymentVerified = false;
  String? _ussdCode;
  String? _transactionId;
  Map<String, String>? _instructions;

  @override
  void initState() {
    super.initState();
    _initiatePayment();
  }

  void _initiatePayment() async {
    setState(() {
      _isProcessing = true;
    });

    try {
      // Process payment with Bankily
      final result = await widget.bankilyService.processPayment(
        amount: widget.totalAmount,
        customerPhone: widget.order.customerPhone,
        orderReference: widget.order.id,
        customerName: widget.order.customerName,
      );

      setState(() {
        _isProcessing = false;
      });

      if (result.success) {
        setState(() {
          _paymentInitiated = true;
          _ussdCode = result.ussdCode;
          _transactionId = result.transactionId;
          _instructions = widget.bankilyService.getPaymentInstructions(result.ussdCode!);
        });
      } else {
        _showError(result.errorMessage ?? 'Erreur lors de l\'initialisation du paiement');
      }
    } catch (e) {
      setState(() {
        _isProcessing = false;
      });
      _showError('Erreur: $e');
    }
  }

  void _launchUSSD() async {
    if (_ussdCode == null) return;

    setState(() {
      _isProcessing = true;
    });

    try {
      final launched = await widget.bankilyService.launchUSSDPayment(_ussdCode!);

      setState(() {
        _isProcessing = false;
      });

      if (!launched) {
        _showError('Impossible de lancer l\'application téléphone');
      }
    } catch (e) {
      setState(() {
        _isProcessing = false;
      });
      _showError('Erreur: $e');
    }
  }

  void _verifyPayment() async {
    if (_transactionId == null) return;

    setState(() {
      _isProcessing = true;
    });

    try {
      final result = await widget.bankilyService.verifyPayment(_transactionId!);

      setState(() {
        _isProcessing = false;
      });

      if (result.success) {
        setState(() {
          _paymentVerified = true;
        });

        // Return success to previous screen
        Navigator.pop(context, true);
      } else {
        _showError(result.errorMessage ?? 'Paiement non vérifié. Réessayez.');
      }
    } catch (e) {
      setState(() {
        _isProcessing = false;
      });
      _showError('Erreur de vérification: $e');
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Paiement Bankily'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Order Summary
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Récapitulatif de commande',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 12),
                    Text('Commande: #${widget.order.id}'),
                    Text('Montant: ${widget.totalAmount} MRU'),
                    Text('Client: ${widget.order.customerName}'),
                    Text('Téléphone: ${widget.order.customerPhone}'),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24),

            // Payment Status
            if (_isProcessing) ...[
              Center(
                child: Column(
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 16),
                    Text('Traitement en cours...'),
                  ],
                ),
              ),
            ] else if (_paymentInitiated && !_paymentVerified) ...[
              _buildPaymentInstructions(),
            ] else if (_paymentVerified) ...[
              _buildPaymentSuccess(),
            ],

            Spacer(),

            // Action Buttons
            if (_paymentInitiated && !_paymentVerified) ...[
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pop(context, false);
                      },
                      child: Text('Annuler'),
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _verifyPayment,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                      ),
                      child: Text('J\'ai Payé'),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentInstructions() {
    if (_instructions == null || _ussdCode == null) return SizedBox();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Instructions de Paiement Bankily',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 20),

        // USSD Code Card
        Card(
          color: Colors.blue[50],
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Text(
                  _instructions!['step1']!,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.blue),
                  ),
                  child: Text(
                    _ussdCode!,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _launchUSSD,
                    icon: Icon(Icons.phone),
                    label: Text('Composer le Code USSD'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 20),

        // Step by Step Instructions
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Étapes à suivre:',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 12),
                _buildInstructionStep(2, _instructions!['step2']!),
                _buildInstructionStep(3, _instructions!['step3']!),
                _buildInstructionStep(4, _instructions!['step4']!),
                _buildInstructionStep(5, _instructions!['step5']!),
                _buildInstructionStep(6, _instructions!['step6']!),
                _buildInstructionStep(7, _instructions!['step7']!),
                SizedBox(height: 12),
                Text(
                  _instructions!['note']!,
                  style: TextStyle(
                    fontStyle: FontStyle.italic,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInstructionStep(int stepNumber, String instruction) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: Colors.blue,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                stepNumber.toString(),
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              instruction,
              style: TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentSuccess() {
    return Card(
      color: Colors.green[50],
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Icon(Icons.check_circle, color: Colors.green, size: 64),
            SizedBox(height: 16),
            Text(
              'Paiement Réussi!',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            SizedBox(height: 12),
            Text('Votre paiement a été confirmé avec succès.'),
            Text('Transaction: $_transactionId'),
          ],
        ),
      ),
    );
  }
}