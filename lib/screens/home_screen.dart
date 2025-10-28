import 'package:flutter/material.dart';
import 'restaurants_screen.dart';
import 'store_screen.dart';
import 'pharmacy_screen.dart';
import 'pastry_screen.dart';

class MyHomePage extends StatelessWidget {
  final String username;
  final String language;
  const MyHomePage({super.key, required this.username , required this.language});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            // Navigate back to LoginPage
            Navigator.pop(context);
          },
        ),
        title: Row(
          children: [
            Image.asset(
              'assets/images/logo.jpg',
              height: 30,
              fit: BoxFit.contain,
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.cake),
            onPressed: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => PastryScreen()));
            },
          ),
          IconButton(
            icon: Icon(Icons.kitchen),
            onPressed: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => RestaurantsPage()));
            },
          ),
          IconButton(
            icon: Icon(Icons.store),
            onPressed: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => StoreScreen()));
            },
          ),
          IconButton(
            icon: Icon(Icons.local_pharmacy),
            onPressed: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => PharmacyScreen()));
            },
          ),
        ],
      ),
      body: HomeContent(username: username , language: language),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class HomeContent extends StatelessWidget {
  final String username;
  final String language; // Add this

  const HomeContent({super.key, required this.username, required this.language});

  @override
  Widget build(BuildContext context) {
    final isArabic = language == 'Arabic';

    return Center(
      child: Container(
        padding: EdgeInsets.all(20),
        margin: EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.orange.shade200, Colors.orange.shade400],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.orange.withOpacity(0.4),
              blurRadius: 15,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              isArabic ? "مرحبا، $username! 👋" : "Welcome, $username! 👋",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 15),
            Text(
              isArabic
                  ? "هذه هي منصتك الشخصية للتوصيل! 🍰🍴🏪💊\n\nاستخدم الأزرار أعلاه لاستكشاف خدماتنا:\n- الحلويات والمعجنات\n- المطاعم والوجبات\n- المتاجر للبقالة واللوازم\n- الصيدليات لاحتياجاتك الصحية\n\nنضمن وصول طلباتك بسرعة وأمان!"
                  : "This is your personalized delivery hub! 🍰🍴🏪💊\n\nUse the buttons above to explore our services:\n- Pastries and sweets\n- Restaurants and meals\n- Stores for groceries and essentials\n- Pharmacies for your healthcare needs\n\nWe make sure your orders reach you quickly and safely!",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.white.withOpacity(0.9),
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
