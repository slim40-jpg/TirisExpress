import 'package:flutter/material.dart';
import '../models/menu_model.dart';
import '../models/restaurant_model.dart';
import 'confirmation_order.dart';
import '../widgets/logo_widget.dart';
class CartScreen extends StatelessWidget {
  final List<MenuItem> cartItems;
  final int totalPrice;
  final Restaurant restaurant;
  final VoidCallback onUpdate;
  final int deliveryFee = 60;

  const CartScreen({
    Key? key,
    required this.cartItems,
    required this.totalPrice,
    required this.restaurant,
    required this.onUpdate,


  }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar('Panier - ${restaurant.name}'),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                final item = cartItems[index];
                return ListTile(
                  title: Text(item.name),
                  subtitle: Text('${item.price} MRU x ${item.quantity}'),
                  trailing: Text('${item.price * item.quantity} MRU'),
                );
              },
            ),
          ),
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Sous-total:',
                      style: TextStyle(fontSize: 16),
                    ),
                    Text(
                      '$totalPrice MRU',
                      style: TextStyle(fontSize: 16),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Frais de livraison:',
                      style: TextStyle(fontSize: 16),
                    ),
                    Text(
                      restaurant.deliveryFee,
                      style: TextStyle(fontSize: 16),
                    ),
                  ],
                ),
                Divider(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total:',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '${totalPrice + deliveryFee} MRU',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.orange[700],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.all(16),
            child: ElevatedButton(
              onPressed: () {
                /* Handle order placement
                ScaffoldMessenger.of(context).showSnackBar(
                 SnackBar(
                    content: Text('Commande passée avec succès!'),
                  ),

                );

                 */
                Navigator.push(context, MaterialPageRoute(builder: (context) => ConfirmationOrderScreen(cartItems: cartItems,totalPrice: totalPrice, restaurant: restaurant)),);
              },
              child: Text('Informations Personnelles'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                minimumSize: Size(double.infinity, 50),
              ),
            ),
          ),
        ],
      ),
    );
  }
}