import '../models/menu_model.dart';

class MenuData {
  static List<MenuItem> getMenuSahara() {
    return [
      // Pizza
      MenuItem(id: '1', category: "Pizza", name: "Pizza poulet", price: 200),
      MenuItem(id: '2', category: "Pizza", name: "Pizza viande", price: 200),
      MenuItem(id: '3', category: "Pizza", name: "Pizza thon", price: 200),
      MenuItem(id: '4', category: "Pizza", name: "Pizza fromage", price: 200),
      MenuItem(id: '5', category: "Pizza", name: "Pizza mixte", price: 250),

      // Plats
      MenuItem(id: '6', category: "Plats", name: "poulet complet", price: 400),
      MenuItem(id: '7', category: "Plats", name: "1/2 poulet", price: 200),
      MenuItem(id: '8', category: "Plats", name: "1/4 poulet", price: 100),

      // Sandwiches
      MenuItem(id: '9', category: "Sandwiches", name: "Sandwiche viande", price: 70),
      MenuItem(id: '10', category: "Sandwiches", name: "Sandwiche poulet", price: 70),
      MenuItem(id: '11', category: "Sandwiches", name: "Sandwiche Speciale", price: 100),

      // Kebab & Chauarma
      MenuItem(id: '12', category: "Kebab & Chauarma", name: "kebab viande", price: 70),
      MenuItem(id: '13', category: "Kebab & Chauarma", name: "kebab poulet", price: 70),
      MenuItem(id: '14', category: "Kebab & Chauarma", name: "chawarma viande", price: 100),
      MenuItem(id: '15', category: "Kebab & Chauarma", name: "chawarma poulet", price: 100),

      // Tacos
      MenuItem(id: '16', category: "Tacos", name: "tacos poulet", price: 150),
      MenuItem(id: '17', category: "Tacos", name: "tacos viande", price: 150),

      // JUS
      MenuItem(id: '18', category: "JUS", name: "Banane", price: 100),
      MenuItem(id: '19', category: "JUS", name: "Avocat", price: 120),
      MenuItem(id: '20', category: "JUS", name: "Fraise", price: 100),
      MenuItem(id: '21', category: "JUS", name: "Cocktail", price: 100),
    ];
  }
  static List<MenuItem> getOrizaguraMenu() {
    return [
      // SAINDWICHS (Original)
      MenuItem(id: '1', category: "SAINDWICHS", name: "Pizza", price: 200),
      MenuItem(id: '2', category: "SAINDWICHS", name: "Tacos", price: 150),
      MenuItem(id: '3', category: "SAINDWICHS", name: "Burger", price: 150),
      MenuItem(id: '4', category: "SAINDWICHS", name: "Mihala", price: 100),
      MenuItem(id: '5', category: "SAINDWICHS", name: "Bushwich", price: 100),

      // BOSSONS (Original)
      MenuItem(id: '6', category: "BOSSONS", name: "Café nes nes", price: 100),
      MenuItem(id: '7', category: "BOSSONS", name: "Café noir", price: 100),
      MenuItem(id: '8', category: "BOSSONS", name: "Ice café", price: 150),
      MenuItem(id: '9', category: "BOSSONS", name: "Jus avocat", price: 100),
      MenuItem(id: '10', category: "BOSSONS", name: "Jus orange", price: 100),
      MenuItem(id: '11', category: "BOSSONS", name: "Coca", price: 30),
      MenuItem(id: '12', category: "BOSSONS", name: "L'eau", price: 15),

      // LES REPAS (Original)
      MenuItem(id: '13', category: "LES REPAS", name: "Rite bassinet", price: 110),
      MenuItem(id: '14', category: "LES REPAS", name: "Rite poitrine", price: 100),
      MenuItem(id: '15', category: "LES REPAS", name: "Tajine v", price: 300),
      MenuItem(id: '16', category: "LES REPAS", name: "Tajine V", price: 400),
      MenuItem(id: '17', category: "LES REPAS", name: "Poulet", price: 400),
      MenuItem(id: '18', category: "LES REPAS", name: "Couscous", price: 100),
      MenuItem(id: '19', category: "LES REPAS", name: "Fiertre", price: 250),

      // DESSERTS (Original)
      MenuItem(id: '20', category: "DESSERTS", name: "Mille-shake chocolate", price: 100),
      MenuItem(id: '21', category: "DESSERTS", name: "Mille-shake fraise", price: 100),
      MenuItem(id: '22', category: "DESSERTS", name: "Tiramisou", price: 100),
      MenuItem(id: '23', category: "DESSERTS", name: "Salade fruits", price: 100),
    ];
  }
  static List<MenuItem> getSmashMenu() {
    return [
      // Plats
      MenuItem(id: '1', category: "Plats", name: "Poulet Kentucky entier", price: 600),
      MenuItem(id: '2', category: "Plats", name: "Demi-poulet Kentucky", price: 300),
      MenuItem(id: '3', category: "Plats", name: "Poulet entier grillé", price: 400),
      MenuItem(id: '4', category: "Plats", name: "Demi-poulet grillé", price: 200),
      MenuItem(id: '5', category: "Plats", name: "Quart de poulet grillé", price: 100),
      MenuItem(id: '6', category: "Plats", name: "Quart de poulet (portion)", price: 100),
      MenuItem(id: '7', category: "Plats", name: "Assiette de viande maro", price: 100),
      MenuItem(id: '8', category: "Plats", name: "Assiette de pâtes", price: 100),
      MenuItem(id: '9', category: "Plats", name: "Assiette de spaghetti", price: 100),
      MenuItem(id: '10', category: "Plats", name: "Shawarma viande (assiette)", price: 300),
      MenuItem(id: '11', category: "Plats", name: "Shawarma poulet (assiette)", price: 250),
      MenuItem(id: '12', category: "Plats", name: "Assiette Damir Furry", price: 400),
      MenuItem(id: '13', category: "Plats", name: "Poisson grillé", price: 300),


// Salades
      MenuItem(id: '14', category: "Salades", name: "Salade mixte", price: 150),
      MenuItem(id: '15', category: "Salades", name: "Salat Tuh", price: 200),
      MenuItem(id: '16', category: "Salades", name: "ordef", price: 100),
      MenuItem(id: '17', category: "Salades", name: "Salade César", price: 250),

// Pizzas
      MenuItem(id: '18', category: "Pizza", name: "Pizza à la viande", price: 200),
      MenuItem(id: '19', category: "Pizza", name: "Pizza au poulet", price: 200),
      MenuItem(id: '20', category: "Pizza", name: "Pizza craft", price: 300),
      MenuItem(id: '21', category: "Pizza", name: "Pizza Quatre Saisons", price: 300),
      MenuItem(id: '22', category: "Pizza", name: "Pizza aux légumes", price: 200),

// Jus
      MenuItem(id: '23', category: "Jus", name: "Cocktail", price: 150),
      MenuItem(id: '24', category: "Jus", name: "Avocat", price: 150),
      MenuItem(id: '25', category: "Jus", name: "Orange", price: 150),
      MenuItem(id: '26', category: "Jus", name: "Milkshake banane", price: 100),
      MenuItem(id: '27', category: "Jus", name: "Milkshake fraise", price: 100),
      MenuItem(id: '28', category: "Jus", name: "Milkshake mangue", price: 100),

// Boissons
      MenuItem(id: '29', category: "Boissons", name: "Coca", price: 30),
      MenuItem(id: '30', category: "Boissons", name: "Hawaï", price: 30),
      MenuItem(id: '31', category: "Boissons", name: "Fanta", price: 30),
      MenuItem(id: '32', category: "Boissons", name: "Eau", price: 20),

// Sandwichs
      MenuItem(id: '33', category: "Sandwichs", name: "Sandwich chawarma", price: 100),
      MenuItem(id: '34', category: "Sandwichs", name: "Sandwich batini", price: 100),
      MenuItem(id: '35', category: "Sandwichs", name: "Sandwich viande", price: 70),
      MenuItem(id: '36', category: "Sandwichs", name: "Sandwich poulet", price: 70),
      MenuItem(id: '37', category: "Sandwichs", name: "Hamburger", price: 100),

// Café
      MenuItem(id: '38', category: "Café", name: "Cappuccino", price: 100),
      MenuItem(id: '39', category: "Café", name: "Café cacao", price: 100),
      MenuItem(id: '40', category: "Café", name: "Café au lait", price: 70),
      MenuItem(id: '41', category: "Café", name: "Café simple", price: 50),
      MenuItem(id: '42', category: "Café", name: "Lipton", price: 50),
    ];
  }
  static List<MenuItem> getEatery() {
    return [
      // Crêpes
      MenuItem(id: '1', category: "Crêpe", name: "Crêpe aux thon", price: 150),
      MenuItem(id: '2', category: "Crêpe", name: "Crêpe complet", price: 150),
      MenuItem(id: '3', category: "Crêpe", name: "Crêpe suzette", price: 150),
      MenuItem(id: '4', category: "Crêpe", name: "Crêpe Nutella", price: 150),

// Salades
      MenuItem(id: '5', category: "Salades", name: "Salade composée", price: 250),
      MenuItem(id: '6', category: "Salades", name: "Salade Crevettes aux avocats", price: 350),
      MenuItem(id: '7', category: "Salades", name: "Salade de volaille", price: 300),
      MenuItem(id: '8', category: "Salades", name: "Salade César", price: 350),

// Plats (Poulet)
      MenuItem(id: '9', category: "Plats Poulet", name: "Mignonette de poulet", price: 300),
      MenuItem(id: '10', category: "Plats Poulet", name: "Escalope de poulet pané ou grillé", price: 300),
      MenuItem(id: '11', category: "Plats Poulet", name: "Émincé de poulet à la crème", price: 300),
      MenuItem(id: '12', category: "Plats Poulet", name: "Brochette de poulet", price: 300),
      MenuItem(id: '13', category: "Plats Poulet", name: "Brochette mixte", price: 400),
      MenuItem(id: '14', category: "Plats Poulet", name: "KFC", price: 250),
      MenuItem(id: '15', category: "Plats Poulet", name: "Crispy", price: 250),
      MenuItem(id: '16', category: "Plats Poulet", name: "Suprême de volaille", price: 300),
      MenuItem(id: '17', category: "Plats Poulet", name: "Ballotine de poulet", price: 350),
      MenuItem(id: '18', category: "Plats Poulet", name: "Poulet complet grillé", price: 400),
      MenuItem(id: '19', category: "Plats Poulet", name: "Demi poulet grillé", price: 200),
      MenuItem(id: '20', category: "Plats Poulet", name: "Quart de poulet grillé", price: 150),

// Pâtes
      MenuItem(id: '21', category: "Pâtes", name: "Spaghetti bolignaise", price: 200),
      MenuItem(id: '22', category: "Pâtes", name: "Spaghetti carbonara", price: 250),
      MenuItem(id: '23', category: "Pâtes", name: "Spaghetti poulet", price: 200),

// Pizzas
      MenuItem(id: '24', category: "Pizza", name: "Pizza viande", price: 200),
      MenuItem(id: '25', category: "Pizza", name: "Pizza poulet", price: 200),
      MenuItem(id: '26', category: "Pizza", name: "Pizza thon", price: 200),
      MenuItem(id: '27', category: "Pizza", name: "Pizza marguerita", price: 200),
      MenuItem(id: '28', category: "Pizza", name: "Pizza vegetarian", price: 200),
      MenuItem(id: '29', category: "Pizza", name: "Pizza mixte", price: 250),
      MenuItem(id: '30', category: "Pizza", name: "Pizza 3 fromage", price: 200),

// Chawarmas
      MenuItem(id: '31', category: "Chawarma", name: "Chawarma poulet", price: 120),
      MenuItem(id: '32', category: "Chawarma", name: "Chawarma viande", price: 150),
      MenuItem(id: '33', category: "Chawarma", name: "Chawarma mixte", price: 180),

// Plats (Viande)
      MenuItem(id: '34', category: "Plats Viande", name: "Filet de bœuf grillé au sauce choix", price: 450),
      MenuItem(id: '35', category: "Plats Viande", name: "Brochette de bœuf grillé", price: 400),
      MenuItem(id: '36', category: "Plats Viande", name: "Émincé de bœuf à la sauce pili pili", price: 400),
      MenuItem(id: '37', category: "Plats Viande", name: "Plat chawarma viande", price: 350),

// Poissons
      MenuItem(id: '38', category: "Poissons", name: "Filet de capitaine grillé", price: 350),
      MenuItem(id: '39', category: "Poissons", name: "Diane de poisson grillé au sauce mayonnaise", price: 450),
      MenuItem(id: '40', category: "Poissons", name: "Poisson thiof grillé", price: 450),
      MenuItem(id: '41', category: "Poissons", name: "Lotte aux cry / Brochette de lotte", price: 450),
      MenuItem(id: '42', category: "Poissons", name: "Crevettes panés", price: 450),
      MenuItem(id: '43', category: "Poissons", name: "Crevettes grillés", price: 350),
      MenuItem(id: '44', category: "Poissons", name: "Assiette fruits de mer", price: 550),

// Café et Thé
      MenuItem(id: '45', category: "Café & Thé", name: "Nespresso", price: 80),
      MenuItem(id: '46', category: "Café & Thé", name: "Café au lait", price: 80),
      MenuItem(id: '47', category: "Café & Thé", name: "Thé", price: 60),

// Jus
      MenuItem(id: '48', category: "Jus", name: "Jus d'avocat", price: 140),
      MenuItem(id: '49', category: "Jus", name: "Jus de banane", price: 130),
      MenuItem(id: '50', category: "Jus", name: "Jus d'orange", price: 100),
      MenuItem(id: '51', category: "Jus", name: "Milkshake fraise", price: 70),
      MenuItem(id: '52', category: "Jus", name: "Milkshake banane", price: 70),

// Sandwiches
      MenuItem(id: '53', category: "Sandwiches", name: "Sandwiches viande", price: 80),
      MenuItem(id: '54', category: "Sandwiches", name: "Sandwiches poulet", price: 70),
      MenuItem(id: '55', category: "Sandwiches", name: "Kebab", price: 80),

// Tacos
      MenuItem(id: '56', category: "Tacos", name: "Tacos poulet", price: 150),
      MenuItem(id: '57', category: "Tacos", name: "Tacos viande", price: 150),
      MenuItem(id: '58', category: "Tacos", name: "Tacos mixte", price: 180),

// Burgers
      MenuItem(id: '59', category: "Burgers", name: "Hamburger", price: 150),
      MenuItem(id: '60', category: "Burgers", name: "Chicken burger", price: 150),
      MenuItem(id: '61', category: "Burgers", name: "Egg-burger", price: 180),
      MenuItem(id: '62', category: "Burgers", name: "Cheese burger", price: 200),
      MenuItem(id: '63', category: "Burgers", name: "Double burger", price: 250),
    ];
  }
  static List<MenuItem> getCisse() {
    return [
    // Kebab
    MenuItem(id: '1', category: "Kebab", name: "Kebab normal", price: 60),
    MenuItem(id: '2', category: "Kebab", name: "Kebab spécial", price: 70),
    MenuItem(id: '3', category: "Kebab", name: "Kebab fromage", price: 80),
    MenuItem(id: '4', category: "Kebab", name: "Kebab spécial fromage", price: 90),
    MenuItem(id: '5', category: "Kebab", name: "Kebab double", price: 80),
    MenuItem(id: '6', category: "Kebab", name: "Kebab double spécial", price: 90),
    MenuItem(id: '7', category: "Kebab", name: "Kebab double fromage", price: 100),
    MenuItem(id: '8', category: "Kebab", name: "Kebab double spécial fromage", price: 100),
    MenuItem(id: '9', category: "Kebab", name: "Kebab 3 brochettes", price: 90),
    MenuItem(id: '10', category: "Kebab", name: "Kebab 3 brochettes fromage", price: 90),
    MenuItem(id: '11', category: "Kebab", name: "Kebab 3 brochettes spécial", price: 80),
    MenuItem(id: '12', category: "Kebab", name: "Kebab 3 brochettes spécial fromage", price: 100),
    MenuItem(id: '13', category: "Kebab", name: "Kebab", price: 110),

// Poulet
    MenuItem(id: '14', category: "Poulet", name: "Poulet complet", price: 400),
    MenuItem(id: '15', category: "Poulet", name: "Demi-poulet", price: 200),
    MenuItem(id: '16', category: "Poulet", name: "Quart de poulet", price: 100),

// Pizza
    MenuItem(id: '17', category: "Pizza", name: "Pizza", price: 200),
    MenuItem(id: '18', category: "Pizza", name: "Baguette", price: 100),
    MenuItem(id: '19', category: "Pizza", name: "Makloub", price: 100),

// Sandwich
    MenuItem(id: '20', category: "Sandwich", name: "Sandwich normal", price: 60),
    MenuItem(id: '21', category: "Sandwich", name: "Sandwich spécial", price: 70),
    MenuItem(id: '22', category: "Sandwich", name: "Sandwich fromage", price: 80),
    MenuItem(id: '23', category: "Sandwich", name: "Sandwich spécial fromage", price: 80),

// Tacos
    MenuItem(id: '24', category: "Tacos", name: "Tacos viande", price: 130),
    MenuItem(id: '25', category: "Tacos", name: "Tacos poulet", price: 130),
    MenuItem(id: '26', category: "Tacos", name: "Tacos mixte", price: 170),

// Panini
    MenuItem(id: '27', category: "Panini", name: "Panini poulet", price: 100),
    MenuItem(id: '28', category: "Panini", name: "Panini viande", price: 100),
    MenuItem(id: '29', category: "Panini", name: "Plat poisson", price: 100),

// Hamburger
    MenuItem(id: '30', category: "Hamburger", name: "Hamburger simple", price: 80),
    MenuItem(id: '31', category: "Hamburger", name: "Hamburger", price: 100),

// Brochette
    MenuItem(id: '32', category: "Brochette", name: "Brochette poulet", price: 80),
    MenuItem(id: '33', category: "Brochette", name: "Brochette spécial", price: 90),
    MenuItem(id: '34', category: "Brochette", name: "Brochette fromage", price: 110),

// Shawarma
    MenuItem(id: '35', category: "Shawarma", name: "Shawarma normal", price: 100),
    MenuItem(id: '36', category: "Shawarma", name: "Shawarma spécial", price: 90),
    MenuItem(id: '37', category: "Shawarma", name: "Shawarma fromage", price: 120),
    MenuItem(id: '38', category: "Shawarma", name: "Shawarma spécial fromage", price: 130),

// Jus & Boissons
    MenuItem(id: '39', category: "Jus", name: "Jus d’orange", price: 100),
    MenuItem(id: '40', category: "Jus", name: "Jus d’avocat", price: 100),
    MenuItem(id: '41', category: "Jus", name: "Jus de citron", price: 100),
    MenuItem(id: '42', category: "Jus", name: "Jus de cocktail", price: 100),
    MenuItem(id: '43', category: "Jus", name: "Jus de mangue", price: 100),
    MenuItem(id: '44', category: "Jus", name: "Jus Mytek", price: 100),

    MenuItem(id: '45', category: "Boisson", name: "Fanta", price: 30),
    MenuItem(id: '46', category: "Boisson", name: "Hawai", price: 30),
    MenuItem(id: '47', category: "Boisson", name: "Coca", price: 30),
    ];
  }
  static List<MenuItem> getLemneya() {
    return [
      // Sandwichs
      MenuItem(id: '1', category: "Sandwich", name: "Sandwich classique", price: 50),
      MenuItem(id: '2', category: "Sandwich", name: "Kebab", price: 60),
      MenuItem(id: '3', category: "Sandwich", name: "Shawarma", price: 100),

// Poulet
      MenuItem(id: '4', category: "Poulet", name: "Poulet complet", price: 400),
      MenuItem(id: '5', category: "Poulet", name: "1/2-poulet", price: 200),
      MenuItem(id: '6', category: "Poulet", name: "1/4 de poulet", price: 100),

// Jus & Boissons
      MenuItem(id: '7', category: "Jus", name: "Jus de mangue", price: 50),
      MenuItem(id: '8', category: "Jus", name: "Salade de fruits", price: 80),
      MenuItem(id: '9', category: "Jus", name: "Tejmakht", price: 30),
      MenuItem(id: '10', category: "Boissons", name: "Café", price: 50),

// Plats
      MenuItem(id: '11', category: "Plats", name: "Poisson (Lhout)", price: 50),
      MenuItem(id: '12', category: "Plats", name: "Besmeti", price: 100),
      MenuItem(id: '13', category: "Plats", name: "Pizza", price: 200),
      MenuItem(id: '14', category: "Plats", name: "Hamburger", price: 80),
      MenuItem(id: '15', category: "Plats", name: "Kefta", price: 100),
      MenuItem(id: '16', category: "Plats", name: "Frites (Ferire)", price: 150),
      MenuItem(id: '17', category: "Plats", name: "Sol", price: 150),
      MenuItem(id: '18', category: "Plats", name: "Ordef", price: 800),
    ];
  }
  static List<MenuItem> getWise() {
    return [
      // Burgers
      MenuItem(id: '1', category: "Burger", name: "Burger classique", price: 150),
      MenuItem(id: '2', category: "Burger", name: "Burger jumbo", price: 250),

// Shawarma
      MenuItem(id: '3', category: "Shawarma", name: "Shawarma classique", price: 100),
      MenuItem(id: '4', category: "Shawarma", name: "Shawarma petite", price: 100),
      MenuItem(id: '5', category: "Shawarma", name: "Shawarma grande", price: 150),

// Plats
      MenuItem(id: '6', category: "Plats", name: "Crispy", price: 100),
      MenuItem(id: '7', category: "Plats", name: "Kefta", price: 100),

// Tacos
      MenuItem(id: '8', category: "Tacos", name: "Tacos", price: 120),

// Jus & Boissons
      MenuItem(id: '9', category: "Jus", name: "Jus avocat", price: 150),
      MenuItem(id: '10', category: "Jus", name: "Jus mangue", price: 100),
      MenuItem(id: '11', category: "Jus", name: "Cocktail", price: 100),
      MenuItem(id: '12', category: "Jus", name: "Jus banane", price: 100),
      MenuItem(id: '13', category: "Jus", name: "Jus citron", price: 50),
      MenuItem(id: '14', category: "Jus", name: "Jus orange", price: 50),

    ];
  }

  // Get all unique categories
  static List<String> getCategories(List<MenuItem> menuItems) {
    return menuItems.map((item) => item.category).toSet().toList();
  }

  // Get items by category
  static List<MenuItem> getItemsByCategory(List<MenuItem> menuItems, String category) {
    return menuItems.where((item) => item.category == category).toList();
  }
}