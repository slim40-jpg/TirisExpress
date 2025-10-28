// screens/menu_screen.dart
import 'package:flutter/material.dart';
import '../models/restaurant_model.dart';
import '../models/menu_model.dart';
import '../data/menu_data.dart';
import './card_screen.dart';
import '../data/restaurant_data.dart';

class MenuScreen extends StatefulWidget {
  final Restaurant restaurant;

  const MenuScreen({Key? key, required this.restaurant}) : super(key: key);

  @override
  _MenuScreenState createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  List<MenuItem> menuItems = [];
  List<String> categories = [];

  @override
  void initState() {
    super.initState();
    // Load menu items based on restaurant ID
    menuItems = _getMenuForRestaurant(widget.restaurant.id);
    categories = MenuData.getCategories(menuItems);
  }

  List<MenuItem> _getMenuForRestaurant(String restaurantId) {
    // In a real app, you would fetch this from a database or API
    // For now, we'll return all menu items for Sahara, and empty for others
    if (restaurantId == 'sahara') {
      return MenuData.getMenuSahara();
    }
    if (restaurantId == 'Orizagura') {
      return MenuData.getOrizaguraMenu();
    }
    if (restaurantId == "smashfood") {
      return MenuData.getSmashMenu();
    }
    if (restaurantId == "mane") {
      return MenuData.getEatery();
    }
    if (restaurantId == "cisse") {
      return MenuData.getCisse();
    }
    if (restaurantId == "lemneya") {
      return MenuData.getLemneya();
    }
    if (restaurantId == "wise") {
      return MenuData.getWise();
    }
    else {
      // Return empty menu for other restaurants (you can add specific menus later)
      return [];
    }
  }

  void _addToCart(MenuItem item) {
    setState(() {
      item.quantity++;
    });
  }

  void _removeFromCart(MenuItem item) {
    setState(() {
      if (item.quantity > 0) {
        item.quantity--;
      }
    });
  }

  int getCartItemCount() {
    return menuItems.fold(0, (sum, item) => sum + item.quantity);
  }

  List<MenuItem> getCartItems() {
    return menuItems.where((item) => item.quantity > 0).toList();
  }

  int getTotalPrice() {
    return getCartItems().fold(0, (sum, item) => sum + (item.price * item.quantity));
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.restaurant.name),
        backgroundColor: Colors.orange,
        actions: [
          Stack(
            children: [
              IconButton(
                icon: Icon(Icons.shopping_cart),
                onPressed: () {
                  if (getCartItemCount() > 0) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CartScreen(
                          cartItems: getCartItems(),
                          totalPrice: getTotalPrice(),
                          restaurant: widget.restaurant,
                          onUpdate: () => setState(() {}),
                        ),
                      ),
                    );
                  }
                },
              ),
              if (getCartItemCount() > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    constraints: BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: Text(
                      getCartItemCount().toString(),
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: menuItems.isEmpty
          ? Center(
        child: Text(
          "Menu non disponible pour le moment",
          style: TextStyle(fontSize: 18),
        ),
      )
          : Column(
        children: [
          // Restaurant info header
          Container(
            padding: EdgeInsets.all(16),
            color: Colors.grey[100],
            child: Row(
              children: [
                // Restaurant image
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    image: DecorationImage(
                      image: AssetImage(widget.restaurant.imageUrl),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.restaurant.name,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      /*SizedBox(height: 4),
                      Text(
                        ' ${widget.restaurant.deliveryTimeMin} min',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                      */

                      SizedBox(height: 4),
                      Text(
                        'Livraison: ${widget.restaurant.deliveryFee}',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Menu items
          Expanded(
            child: ListView.builder(
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                final itemsInCategory = MenuData.getItemsByCategory(menuItems, category);

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.all(16),
                      child: Text(
                        category,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.orange[700],
                        ),
                      ),
                    ),
                    ...itemsInCategory.map((item) => MenuItemCard(
                      item: item,
                      onAdd: () => _addToCart(item),
                      onRemove: () => _removeFromCart(item),
                    )).toList(),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class MenuItemCard extends StatelessWidget {
  final MenuItem item;
  final VoidCallback onAdd;
  final VoidCallback onRemove;

  const MenuItemCard({
    Key? key,
    required this.item,
    required this.onAdd,
    required this.onRemove,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '${item.price} MRU',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[700],
                    ),
                  ),
                ],
              ),
            ),
            Row(
              children: [
                if (item.quantity > 0) ...[
                  IconButton(
                    icon: Icon(Icons.remove),
                    onPressed: onRemove,
                  ),
                  Text(
                    item.quantity.toString(),
                    style: TextStyle(fontSize: 18),
                  ),
                ],
                IconButton(
                  icon: Icon(Icons.add),
                  onPressed: onAdd,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}