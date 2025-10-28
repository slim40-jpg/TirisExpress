import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/order_model.dart';
import '../services/order_service.dart';
import '../widgets/logo_widget.dart';
import '../models/menu_model.dart';
class RestaurantOwnerScreen extends StatefulWidget {
  const RestaurantOwnerScreen({Key? key}) : super(key: key);

  @override
  _RestaurantOwnerScreenState createState() => _RestaurantOwnerScreenState();
}

class _RestaurantOwnerScreenState extends State<RestaurantOwnerScreen> {
  final OrderService _orderService = OrderService();
  final List<String> drivers = ['Livreur 1', 'Livreur 2', 'Livreur 3'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar("Toutes les commandes"),
      body: StreamBuilder<List<CustomerOrder>>(
        stream: _orderService.getAllOrders(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Erreur: ${snapshot.error}'));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final orders = snapshot.data ?? [];

          if (orders.isEmpty) {
            return const Center(child: Text('Aucune commande pour le moment'));
          }

          return ListView.builder(
            itemCount: orders.length,
            itemBuilder: (context, index) {
              final order = orders[index];
              return OrderCard(
                order: order,
                onStatusUpdate: (newStatus) {
                  _orderService.updateOrderStatus(order.id, newStatus);
                },
                onAssignDriver: (driverName) {
                  _orderService.assignOrderToDriver(
                    order.id,
                    'driver_${drivers.indexOf(driverName)}',
                    driverName,
                  );
                },
                onDelete: () {
                  _showDeleteDialog(context, order.id);
                },
                drivers: drivers,
                onViewDetails: () {
                  // Navigate to order details screen
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => OrderDetailsScreen(order: order),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
  void _showDeleteDialog(BuildContext context, String orderId) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Supprimer la commande'),
          content: const Text('Êtes-vous sûr de vouloir supprimer cette commande ? Cette action est irréversible.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Annuler'),
            ),
            TextButton(
              onPressed: () async {
                Navigator.of(context).pop();
                await _orderService.deleteOrder(orderId);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Commande supprimée avec succès')),
                );
              },
              child: const Text('Supprimer', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }
}

class OrderCard extends StatelessWidget {
  final CustomerOrder order;
  final Function(OrderStatus) onStatusUpdate;
  final Function(String) onAssignDriver;
  final VoidCallback onDelete; // Add this line
  final List<String> drivers;
  final VoidCallback onViewDetails;

  const OrderCard({
    Key? key,
    required this.order,
    required this.onStatusUpdate,
    required this.onAssignDriver,
    required this.onDelete, // Add this parameter
    required this.drivers,
    required this.onViewDetails,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8),
      child: InkWell(
        onTap: onViewDetails,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Commande #${order.id}',
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 18)),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: onDelete, // Use the onDelete callback here
                        tooltip: 'Supprimer la commande',
                      ),
                      Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey[600]),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text('Client: ${order.customerName}'),
              Text('Téléphone: ${order.customerPhone}'),
              Text('Total: ${order.totalPrice + 60} MRU'),
              Text('Statut: ${_getStatusText(order.status)}'),
              const SizedBox(height: 8),
              Text('Adresse: ${order.deliveryLocation.address}'),
              const SizedBox(height: 16),

              // Status update buttons
              if (order.status.index < OrderStatus.delivered.index)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Changer le statut:',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    Wrap(
                      spacing: 8,
                      children: [
                        for (final status in OrderStatus.values)
                          if (status.index > order.status.index &&
                              status.index <= OrderStatus.ready.index)
                            ElevatedButton(
                              onPressed: () => onStatusUpdate(status),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 8),
                              ),
                              child: Text(_getStatusText(status)),
                            ),
                      ],
                    ),
                  ],
                ),

              // Driver assignment
              if (order.status == OrderStatus.ready)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),
                    const Text('Assigner à un livreur:',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    Wrap(
                      spacing: 8,
                      children: [
                        for (final driver in drivers)
                          ElevatedButton(
                            onPressed: () => onAssignDriver(driver),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 8),
                            ),
                            child: Text(driver),
                          ),
                      ],
                    ),
                  ],
                ),

              // Driver info
              if (order.driverName != null)
                Text('Livreur: ${order.driverName}'),

              // Add delete button at the bottom too
              const SizedBox(height: 16),
              Align(
                alignment: Alignment.centerRight,
                child: ElevatedButton.icon(
                  onPressed: onDelete, // Use the onDelete callback here
                  icon: const Icon(Icons.delete, size: 18),
                  label: const Text('Supprimer'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getStatusText(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return 'En attente';
      case OrderStatus.confirmed:
        return 'Confirmée';
      case OrderStatus.preparing:
        return 'En préparation';
      case OrderStatus.ready:
        return 'Prête';
      case OrderStatus.assignedToDriver:
        return 'Assignée au livreur';
      case OrderStatus.pickedUp:
        return 'Récupérée';
      case OrderStatus.delivered:
        return 'Livrée';
      case OrderStatus.cancelled:
        return 'Annulée';
      default:
        return 'Inconnu';
    }
  }
}

class OrderDetailsScreen extends StatelessWidget {
  final CustomerOrder order;

  const OrderDetailsScreen({Key? key, required this.order}) : super(key: key);

  void _openMap(double lat, double lng) async {
    final Uri url = Uri.parse(
        'https://www.google.com/maps/search/?api=1&query=$lat,$lng');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Détails de la commande #${order.id}'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Order Information
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Informations de commande',
                        style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 16),
                    _buildDetailRow('Client', order.customerName),
                    _buildDetailRow('Téléphone', order.customerPhone),
                    _buildDetailRow('Total', '${order.totalPrice + 60} MRU'),
                    _buildDetailRow('Méthode de paiement', order.paymentMethod),
                    _buildDetailRow('Statut', _getStatusText(order.status)),
                    _buildDetailRow('Heure de commande',
                        '${order.orderTime.day}/${order.orderTime.month}/${order.orderTime.year} ${order.orderTime.hour}:${order.orderTime.minute.toString().padLeft(2, '0')}'),
                    if (order.driverName != null)
                      _buildDetailRow('Livreur', order.driverName!),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Articles commandés
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.shopping_basket, color: Colors.orange[700]),
                        const SizedBox(width: 8),
                        Text('Articles commandés',
                            style: Theme.of(context).textTheme.titleLarge),
                      ],
                    ),
                    const SizedBox(height: 16),

                    if (order.items.isEmpty)
                      const Center(
                        child: Text('Aucun article dans cette commande',
                            style: TextStyle(color: Colors.grey, fontSize: 16)),
                      ),

                    if (order.items.isNotEmpty)
                      Column(
                        children: [
                          ...order.items.map((item) => _buildOrderItem(item)).toList(),
                          const SizedBox(height: 16),
                          const Divider(thickness: 1.5),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Total commande:',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                      color: Colors.grey[800])),
                              Text('${order.totalPrice + 60} MRU',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                      color: Colors.green[700])),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Nombre d\'articles:',
                                  style: TextStyle(color: Colors.grey[600])),
                              Text(
                                '${order.items.fold(0, (sum, item) => sum + item.quantity)}',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.blue[700]),
                              ),
                            ],
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Delivery Location
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.location_on, color: Colors.red[600]),
                        const SizedBox(width: 8),
                        Text('Adresse de livraison',
                            style: Theme.of(context).textTheme.titleLarge),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.home, size: 20, color: Colors.grey[600]),
                        const SizedBox(width: 8),
                        Expanded(child: Text(order.deliveryLocation.address)),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          _openMap(
                            order.deliveryLocation.latitude,
                            order.deliveryLocation.longitude,
                          );
                        },
                        icon: const Icon(Icons.map, size: 20),
                        label: const Text('Ouvrir dans Google Maps'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue[50],
                          foregroundColor: Colors.blue[700],
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Restaurant Information
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.restaurant, color: Colors.green[600]),
                        const SizedBox(width: 8),
                        Text('Restaurant',
                            style: Theme.of(context).textTheme.titleLarge),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _buildDetailRow('Nom', order.restaurant.name),
                    _buildDetailRow('ID', order.restaurant.id),
                    if (order.restaurant.imageUrl != null)
                      _buildDetailRow('Image', order.restaurant.imageUrl!),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Notes de la commande
            if (order.notes != null && order.notes!.isNotEmpty)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.note, color: Colors.purple[600]),
                          const SizedBox(width: 8),
                          Text('Notes spéciales',
                              style: Theme.of(context).textTheme.titleLarge),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.purple[50],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          order.notes!,
                          style: TextStyle(
                            color: Colors.purple[800],
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderItem(MenuItem item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Row(
        children: [
          // Icône de l'article
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: _getCategoryColor(item.category),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              _getCategoryIcon(item.category),
              color: Colors.white,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),

          // Détails de l'article
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  'Catégorie: ${item.category}',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Prix unitaire: ${item.price} MRU',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),

          // Quantité et sous-total
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  '×${item.quantity}',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.blue[700],
                    fontSize: 14,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${item.price * item.quantity} MRU',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.green[700],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              '$label :',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                color: Colors.grey[700],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper methods for category styling
  Color _getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'pizza':
        return Colors.orange[700]!;
      case 'burger':
        return Colors.red[600]!;
      case 'tacos':
        return Colors.green[600]!;
      case 'salad':
        return Colors.lightGreen[400]!;
      case 'drink':
        return Colors.blue[600]!;
      case 'dessert':
        return Colors.purple[600]!;
      default:
        return Colors.grey[600]!;
    }
  }

  IconData _getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'pizza':
        return Icons.local_pizza;
      case 'burger':
        return Icons.fastfood;
      case 'tacos':
        return Icons.restaurant;
      case 'salad':
        return Icons.eco;
      case 'drink':
        return Icons.local_drink;
      case 'dessert':
        return Icons.cake;
      default:
        return Icons.restaurant_menu;
    }
  }

  String _getStatusText(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return 'En attente';
      case OrderStatus.confirmed:
        return 'Confirmée';
      case OrderStatus.preparing:
        return 'En préparation';
      case OrderStatus.ready:
        return 'Prête';
      case OrderStatus.assignedToDriver:
        return 'Assignée au livreur';
      case OrderStatus.pickedUp:
        return 'Récupérée';
      case OrderStatus.delivered:
        return 'Livrée';
      case OrderStatus.cancelled:
        return 'Annulée';
      default:
        return 'Inconnu';
    }
  }
}