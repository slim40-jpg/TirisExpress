import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import '../models/location_model.dart';
import '../models/menu_model.dart';
import '../models/restaurant_model.dart';
import '../services/order_service.dart';
import '../models/order_model.dart';
import 'map_screen.dart';
import '../widgets/logo_widget.dart';

class ConfirmationOrderScreen extends StatefulWidget {
  final List<MenuItem> cartItems;
  final int totalPrice;
  final Restaurant restaurant;

  const ConfirmationOrderScreen({
    Key? key,
    required this.cartItems,
    required this.totalPrice,
    required this.restaurant,
  }) : super(key: key);

  @override
  _ConfirmationOrderScreenState createState() => _ConfirmationOrderScreenState();
}

class _ConfirmationOrderScreenState extends State<ConfirmationOrderScreen> {
  UserLocation? _selectedLocation;
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  String _selectedPaymentMethod = 'Espèces';
  final _formKey = GlobalKey<FormState>();
  final OrderService _orderService = OrderService();
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    // Set default location
    _selectedLocation = UserLocation(
      latitude: 35.8256,
      longitude: 10.6084,
      address: "Technopôle de Sousse, cité Hammam Maarou, Route ceinture de Sahloul, 4002, Tunisie",
    );
  }

  void _openMapScreen() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MapScreen(
          onLocationSelected: (UserLocation location) {
            setState(() {
              _selectedLocation = location; // Update selected location
            });
          },
        ),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar("Confirmation de commandes"),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Informations personnelles',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16),
              Expanded(
                child: ListView(
                  children: [
                    // Name field
                    TextFormField(
                      controller: _nameController,
                      decoration: InputDecoration(
                        labelText: 'Nom complet',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.person),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Veuillez entrer votre nom';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 16),
                    TextFormField(
                      controller: _phoneController,
                      decoration: InputDecoration(
                        labelText: 'Numéro de téléphone',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.phone),
                      ),
                      keyboardType: TextInputType.phone,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Veuillez entrer votre numéro de téléphone (رقم هاتفك)';
                        }

                        // Mauritanian phone regex: 8 digits starting with 2, 5, 6, or 7
                        final mauritaniaPhoneRegex = RegExp(r'^[234]\d{7}$');

                        if (!mauritaniaPhoneRegex.hasMatch(value)) {
                          return 'Numéro de téléphone mauritanien invalide';
                        }

                        return null;
                      },
                    ),

                    SizedBox(height: 20),

                    // Order items
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Articles commandés',
                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: 12),
                            ...widget.cartItems.map((item) => Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '${item.name} x${item.quantity}',
                                    style: TextStyle(fontSize: 16),
                                  ),
                                  Text(
                                    '${item.price * item.quantity} MRU',
                                    style: TextStyle(fontSize: 16),
                                  ),
                                ],
                              ),
                            )).toList(),
                            Divider(height: 24),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Total: (مع خدمة التوصيل ) + 60 MRU',
                                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  '${widget.totalPrice + 60} MRU',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.orange,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 20),

                    // Delivery address section
                    Text(
                      'Adresse de livraison (مكانك)',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 12),
                    GestureDetector(
                      onTap: _openMapScreen,
                      child: Container(
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                _selectedLocation?.address ?? "Tap to select location",
                                style: TextStyle(fontSize: 14),
                              ),
                            ),
                            Icon(Icons.location_on, color: Colors.orange),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 24),

                    // Payment method
                    Text(
                      'Méthode de paiement (طريقة الدفع)',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 12),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: DropdownButton<String>(
                        value: _selectedPaymentMethod,
                        isExpanded: true,
                        underline: SizedBox(),
                        items: <String>['Espèces', 'Carte bancaire', 'PayPal']
                            .map<DropdownMenuItem<String>>((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value),
                          );
                        }).toList(),
                        onChanged: (String? newValue) {
                          setState(() {
                            _selectedPaymentMethod = newValue!;
                          });
                        },
                      ),
                    ),
                    SizedBox(height: 24),

                    // Additional notes
                    Text(
                      'Notes supplémentaires (optionnel)',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 12),
                    TextField(
                      controller: _notesController,
                      maxLines: 3,
                      decoration: InputDecoration(
                        hintText: 'Instructions spéciales, détails de livraison, etc.',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    SizedBox(height: 30),

                    // Confirm order button
                    _isSubmitting
                        ? Center(child: CircularProgressIndicator())
                        : ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          _placeOrder();
                        }
                      },
                      child: Text(
                        'Confirmer la commande',
                        style: TextStyle(fontSize: 18),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        minimumSize: Size(double.infinity, 50),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _placeOrder() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isSubmitting = true;
      });

      try {
        // Create order ID
        String orderId = DateTime.now().millisecondsSinceEpoch.toString();

        // Create order object
        CustomerOrder order = CustomerOrder(
          id: orderId,
          customerName: _nameController.text,
          customerPhone: _phoneController.text,
          items: widget.cartItems,
          totalPrice: widget.totalPrice,
          restaurant: widget.restaurant,
          deliveryLocation: _selectedLocation!,
          paymentMethod: _selectedPaymentMethod,
          notes: _notesController.text.isNotEmpty ? _notesController.text : null,
          orderTime: DateTime.now(),
          status: OrderStatus.pending,
        );

        // Send order to database
        await _orderService.createOrder(order);

        setState(() {
          _isSubmitting = false;
        });

        // Show success message
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text('Commande confirmée'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Votre commande a été passée avec succès!'),
                  SizedBox(height: 10),
                  Text('Numéro de commande: #$orderId'),
                  SizedBox(height: 10),
                  Text('Nom: ${_nameController.text}'),
                  Text('Téléphone: ${_phoneController.text}'),
                  SizedBox(height: 10),
                  Text('Livraison à: ${_selectedLocation!.address}'),
                  SizedBox(height: 10),
                  Text('Price: ${widget.totalPrice + 60} MRU'),

                ],
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    // Clear the cart and go back to home
                    Navigator.popUntil(context, (route) => route.isFirst);
                  },
                  child: Text('OK'),
                ),
              ],
            );
          },
        );
      } catch (e) {
        setState(() {
          _isSubmitting = false;
        });

        // Show error message
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text('Erreur'),
              content: Text('Une erreur s\'est produite lors de la commande: $e'),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text('OK'),
                ),
              ],
            );
          },
        );
      }
    }
  }
}