import 'package:flutter/material.dart';
import 'package:uijaffazapp/screens/chicken_detailscreen.dart';
import 'package:uijaffazapp/screens/details_screen.dart';
import 'package:uijaffazapp/screens/fries_detailscreen.dart';
import 'package:uijaffazapp/screens/login.dart';
import 'package:uijaffazapp/screens/my_order_screen.dart';
import 'package:uijaffazapp/screens/pizza_detailscreen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<CartItem> cartItems = [];
  void logout() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }
  Widget buildLogoutButton() {
    return IconButton(
      onPressed: logout,
      icon: const Icon(Icons.logout),
    );
  }

  void addToCart(CartItem item) {
    final index = cartItems.indexWhere((e) => e.title == item.title);

    setState(() {
      if (index >= 0) {
        cartItems[index].quantity++;
      } else {
        cartItems.add(item);
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    final Color primaryGreen = Theme.of(context).primaryColor;

    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: primaryGreen,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          if (index == 2) {
            // 🛒 Cart icon index
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => MyOrderScreen(cartItems: cartItems),
              ),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.receipt_long), label: ''),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            label: '',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: ''),
        ],
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// 🔝 HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Icon(Icons.tune),
                  const CircleAvatar(
                    radius: 18,
                    backgroundImage: AssetImage('assets/images/profile.png'),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              const Text(
                "Hi Mr. Micheal King,",
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 4),
              const Text(
                "Welcome Back!",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 16),

              /// 🔍 SEARCH BAR
              Container(
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.search),

                    hintText: "Search here...",
                    border: InputBorder.none,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              /// 🍔 CATEGORY TITLE
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Food Category",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "See All",
                    style: TextStyle(
                      color: primaryGreen,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              SizedBox(
                height: 30,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    CategoryChip(
                      title: "burger",
                      style: TextStyle(color: Color.fromARGB(255, 236, 104, 4)),
                    ),
                    CategoryChip(
                      title: "Fries",
                      style: TextStyle(color: Color.fromARGB(255, 224, 89, 6)),
                    ),
                    CategoryChip(
                      title: "Pizza",
                      style: TextStyle(color: Color.fromARGB(255, 238, 128, 3)),
                    ),
                    CategoryChip(
                      title: "Chicken",
                      style: TextStyle(color: Color.fromARGB(255, 231, 126, 5)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                "Popular",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 12),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 13,
                  crossAxisSpacing: 13,
                  childAspectRatio: 0.72,
                  children: [
                    InkWell(
                      borderRadius: BorderRadius.circular(20),

                      /// 👉 CARD TAP → DETAILS SCREEN
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const PizzaDetailscreen(),
                          ),
                        );
                      },

                      child: ProductCard(
                        title: "Crispy Pizza",
                        rating: "5.0",
                        price: "1500",
                        image: 'assets/images/pizza.png',

                        /// ➕ PLUS BUTTON ACTION
                        onAdd: () {
                          addToCart(
                            CartItem(
                              title: "Crispy Pizza",
                              image: 'assets/images/pizza.png',
                              price: 1500, // double
                            ),
                          );

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  MyOrderScreen(cartItems: cartItems),
                            ),
                          );
                        },
                      ),
                    ),

                    InkWell(
                      borderRadius: BorderRadius.circular(20),

                      /// 👉 CARD TAP → DETAILS SCREEN
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const DetailsScreen(),
                          ),
                        );
                      },

                      child: ProductCard(
                        title: "Crispy burger",
                        rating: "5.0",
                        price: "1500",
                        image: 'assets/images/burger1.png',

                        /// ➕ PLUS BUTTON ACTION
                        onAdd: () {
                          addToCart(
                            CartItem(
                              title: "Crispy burger",
                              image: 'assets/images/burger1.png',
                              price: 1500, // double
                            ),
                          );

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  MyOrderScreen(cartItems: cartItems),
                            ),
                          );
                        },
                      ),
                    ),

                    InkWell(
                      borderRadius: BorderRadius.circular(20),

                      /// 👉 CARD TAP → DETAILS SCREEN
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const PizzaDetailscreen(),
                          ),
                        );
                      },

                      child: ProductCard(
                        title: "Crispy Pizza",
                        rating: "5.0",
                        price: "1500",
                        image: 'assets/images/pizza.png',

                        /// ➕ PLUS BUTTON ACTION
                        onAdd: () {
                          addToCart(
                            CartItem(
                              title: "Crispy Pizza",
                              image: 'assets/images/pizza.png',
                              price: 1500, // double
                            ),
                          );

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  MyOrderScreen(cartItems: cartItems),
                            ),
                          );
                        },
                      ),
                    ),

                    InkWell(
                      borderRadius: BorderRadius.circular(20),

                      /// 👉 CARD TAP → DETAILS SCREEN
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const DetailsScreen(),
                          ),
                        );
                      },

                      child: ProductCard(
                        title: "Crispy 2 burger",
                        rating: "5.0",
                        price: "1500",
                        image: 'assets/images/burger2.png',

                        /// ➕ PLUS BUTTON ACTION
                        onAdd: () {
                          addToCart(
                            CartItem(
                              title: "Crispy 2 burger",
                              image: 'assets/images/burger2.png',
                              price: 1500, // double
                            ),
                          );

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  MyOrderScreen(cartItems: cartItems),
                            ),
                          );
                        },
                      ),
                    ),

                    InkWell(
                      borderRadius: BorderRadius.circular(20),

                      /// 👉 CARD TAP → DETAILS SCREEN
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ChickenDetailscreen(),
                          ),
                        );
                      },

                      child: ProductCard(
                        title: "Chicken",
                        rating: "5.0",
                        price: "1500",
                        image: 'assets/images/chicken.png',

                        /// ➕ PLUS BUTTON ACTION
                        onAdd: () {
                          addToCart(
                            CartItem(
                              title: "Crispy Pizza",
                              image: 'assets/images/pizza.png',
                              price: 1500, // double
                            ),
                          );

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  MyOrderScreen(cartItems: cartItems),
                            ),
                          );
                        },
                      ),
                    ),

                    InkWell(
                      borderRadius: BorderRadius.circular(20),

                      /// 👉 CARD TAP → DETAILS SCREEN
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const FriesDetailscreen(),
                          ),
                        );
                      },

                      child: ProductCard(
                        title: "Crispy Fries",
                        rating: "5.0",
                        price: "1500",
                        image: 'assets/images/fries.png',

                        /// ➕ PLUS BUTTON ACTION
                        onAdd: () {
                          addToCart(
                            CartItem(
                              title: "Crispy Fries",
                              image: 'assets/images/fries.png',
                              price: 1500, // double
                            ),
                          );

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  MyOrderScreen(cartItems: cartItems),
                            ),
                          );
                        },
                      ),
                    ),

                    InkWell(
                      borderRadius: BorderRadius.circular(20),

                      /// 👉 CARD TAP → DETAILS SCREEN
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const PizzaDetailscreen(),
                          ),
                        );
                      },

                      child: ProductCard(
                        title: "Crispy Pizza",
                        rating: "5.0",
                        price: "1500",
                        image: 'assets/images/pizza.png',

                        /// ➕ PLUS BUTTON ACTION
                        onAdd: () {
                          addToCart(
                            CartItem(
                              title: "Crispy Pizza",
                              image: 'assets/images/pizza.png',
                              price: 1500, // double
                            ),
                          );

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  MyOrderScreen(cartItems: cartItems),
                            ),
                          );
                        },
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
}

class CategoryChip extends StatelessWidget {
  final String title;
  final TextStyle? style;

  const CategoryChip({super.key, required this.title, this.style});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      alignment: Alignment.center,
      child: Text(title, style: style ?? const TextStyle(color: Colors.green)),
    );
  }
}

class ProductCard extends StatelessWidget {
  final String title;
  final String rating;
  final String price;
  final String image;
  final VoidCallback onAdd;

  const ProductCard({
    super.key,
    required this.title,
    required this.rating,
    required this.price,
    required this.image,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    final Color primaryGreen = Theme.of(context).primaryColor;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Expanded(child: Center(child: Image.asset(image))),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.star, color: primaryGreen, size: 16),
              const SizedBox(width: 4),
              Text(rating),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(price, style: const TextStyle(fontWeight: FontWeight.bold)),
              InkWell(
                onTap: () {
                  CartItem(
                    title: "Cheese Burger",
                    image: "assets/images/burger1.png",
                    price: 2.55,
                  );

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MyOrderScreen(cartItems: []),
                    ),
                  );
                },
                child: Icon(Icons.add),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
