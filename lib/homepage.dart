import 'package:flutter/material.dart';
import 'package:uijaffazapp/screens/details_screen.dart';
import 'package:uijaffazapp/screens/pizza_detailscreen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final Color primaryGreen = Theme.of(context).primaryColor;

    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: primaryGreen,
        unselectedItemColor: Colors.grey,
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
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const DetailsScreen(),
                          ),
                        );
                      },
                      child: const ProductCard(
                        title: "Classic Burger",
                        rating: "4.0",
                        price: "500",
                        image: 'assets/images/burger2.png',
                      ),
                    ),
                    InkWell(
                      borderRadius: BorderRadius.circular(20),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const DetailsScreen(),
                          ),
                        );
                      },
                      child: const ProductCard(
                        title: "Chicken",
                        rating: "5.0",
                        price: "459",
                        image: 'assets/images/chicken.png',
                      ),
                    ),
                    InkWell(
                      borderRadius: BorderRadius.circular(20),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const DetailsScreen(),
                          ),
                        );
                      },
                      child: const ProductCard(
                        title: "Classic Burger",
                        rating: "4.0",
                        price: "460",
                        image: 'assets/images/burger2.png',
                      ),
                    ),

                    InkWell(
                      borderRadius: BorderRadius.circular(20),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const DetailsScreen(),
                          ),
                        );
                      },
                      child: const ProductCard(
                        title: "Fries",
                        rating: "5.0",
                        price: "600",
                        image: 'assets/images/fries.png',
                      ),
                    ),
                     InkWell(
                      borderRadius: BorderRadius.circular(20),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const DetailsScreen(),
                          ),
                        );
                      },
                      child: const ProductCard(
                        title: "Cheese Burger",
                        rating: "5.0",
                        price: "500",
                        image: 'assets/images/burger1.png',
                      ),
                    ),
                     InkWell(
                      borderRadius: BorderRadius.circular(20),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const DetailsScreen(),
                          ),
                        );
                      },
                      child: const ProductCard(
                        title: "Cheese Burger",
                        rating: "5.0",
                        price: "1000",
                        image: 'assets/images/burger1.png',
                      ),
                    ),
                     InkWell(
                      borderRadius: BorderRadius.circular(20),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const PizzaDetailscreen(),
                          ),
                        );
                      },
                      child: const ProductCard(
                        title: "Crispy Pizza",
                        rating: "5.0",
                        price: "1500",
                        image: 'assets/images/pizza.png',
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

  const ProductCard({
    super.key,
    required this.title,
    required this.rating,
    required this.price,
    required this.image,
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
              Icon(Icons.add, color: primaryGreen),
            ],
          ),
        ],
      ),
    );
  }
}
