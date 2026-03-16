import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'notification.dart';
import 'category.dart';
import 'cart.dart';
import 'profile.dart';
class home extends StatefulWidget {
  @override
  State<home> createState() => _homeState();
}

class _homeState extends State<home> {
  int current = 0;
  final List<Map<String, String>> promoItems = [
    {"title": "Special Offer", "discount": "Discount 25%", "image": "assets/images/image1.png"},
    {"title": "Special Offer", "discount": "Discount 50%", "image": "assets/images/book1.png"},
    {"title": "Special Offer", "discount": "Buy 1 Get 1", "image": "assets/images/book2.png"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const Icon(Icons.search, color: Colors.black),
        title: const Text("Home", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.black),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => notification()));
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildCarouselBanner(),
            const SizedBox(height: 24),
            _sectionHeader("Top of Week"),
            SizedBox(
              height: 230,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _bookItem(context, "The Kite Runner", "14.99", "assets/images/book1.png"),
                  _bookItem(context, "The Subtle Art", "20.99", "assets/images/book2.png"),
                  _bookItem(context, "The Art of War", "14.99", "assets/images/book3.jpg"),
                  _bookItem(context, "The Kite Runner", "24.99", "assets/images/book4.png"),
                  _bookItem(context, "The Subtle Art", "25.99", "assets/images/book5.png"),
                ],
              ),
            ),

            const SizedBox(height: 24),
            _sectionHeader("Best Vendors"),
            SizedBox(
              height: 80,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _vendorItem("assets/images/vendor1.png"),
                  _vendorItem("assets/images/vendor2.png"),
                  _vendorItem("assets/images/vendor3.png"),
                  _vendorItem("assets/images/vendor2.png"),
                  _vendorItem("assets/images/vendor1.png"),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            _sectionHeader("Authors"),
            SizedBox(
              height: 120,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _authorItem("John Freeman", "assets/images/author1.png"),
                  _authorItem("Richard Perston", "assets/images/author2.png"),
                  _authorItem("Abraham", "assets/images/author3.png"),
                  _authorItem("John Freeman", "assets/images/author1.png"),
                  _authorItem("Richard Perston", "assets/images/author2.png"),
                  _authorItem("Abraham", "assets/images/author3.png"),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
  type: BottomNavigationBarType.fixed,
  selectedItemColor: const Color(0xFF5A57AB),
  unselectedItemColor: Colors.grey,
  currentIndex: 0, 
  onTap: (index) {
    if(index == 0) Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => home()));
    if(index == 1) Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => CategoryScreen()));
    if(index == 2) Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => CartScreen()));
    if(index == 3) Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => ProfileScreen()));
  },
  items: const [
    BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: "Home"),
    BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: "Category"),
    BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined), label: "Cart"),
    BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: "Profile"),
  ],
),
    );
  }
  Widget _buildCarouselBanner() {
    return Column(
      children: [
        CarouselSlider(
          options: CarouselOptions(
            height: 160,
            viewportFraction: 1.0,
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 3),
            onPageChanged: (index, reason) {
              setState(() {
                current = index;
              });
            },
          ),
          items: promoItems.map((item) {
            return Container(
              width: MediaQuery.of(context).size.width,
              margin: const EdgeInsets.symmetric(horizontal: 0),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFF2F2F7),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(item['title']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                        Text(item['discount']!, style: TextStyle(color: Colors.grey[600])),
                        const SizedBox(height: 12),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF5A57AB),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                          child: const Text("Order Now", style: TextStyle(color: Colors.white)),
                        )
                      ],
                    ),
                  ),
                  Image.asset(
                    item['image']!,
                    height: 100,
                    errorBuilder: (context, error, stackTrace) => const Icon(Icons.book, size: 100),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: promoItems.asMap().entries.map((entry) {
            return Container(
              width: 8.0,
              height: 8.0,
              margin: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 4.0),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF5A57AB).withOpacity(current == entry.key ? 0.9 : 0.2),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
  Widget _sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          TextButton(onPressed: () {}, child: const Text("See all", style: TextStyle(color: Color(0xFF5A57AB)))),
        ],
      ),
    );
  }

  Widget _bookItem(BuildContext context, String title, String price, String imagePath) {
    return GestureDetector(
      onTap: () => _showBookDetails(context, title, price, imagePath),
      child: Container(
        width: 130,
        margin: const EdgeInsets.only(right: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(imagePath, height: 170, width: 130, fit: BoxFit.cover, 
                errorBuilder: (context, error, stackTrace) => Container(color: Colors.grey[300], height: 170)),
            ),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(fontWeight: FontWeight.w600), maxLines: 1, overflow: TextOverflow.ellipsis),
            Text("\$$price", style: const TextStyle(color: Color(0xFF5A57AB), fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _authorItem(String name, String imagePath) {
    return Padding(
      padding: const EdgeInsets.only(right: 20),
      child: Column(
        children: [
          CircleAvatar(
            radius: 40,
            backgroundColor: Colors.grey[200],
            backgroundImage: AssetImage(imagePath),
          ),
          const SizedBox(height: 8),
          Text(name, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
          const Text("Writer", style: TextStyle(fontSize: 10, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _vendorItem(String imagePath) {
    return Padding(
      padding: const EdgeInsets.only(right: 20),
      child: SizedBox(
        width: 70, 
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                border: Border.all(color: Colors.grey[200]!),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5, offset: const Offset(0, 2)),
                ],
              ),
              child: ClipOval(
                child: Image.asset(
                  imagePath,
                  height: 45, width: 45, fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.business, size: 30),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showBookDetails(BuildContext context, String title, String price, String imagePath) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.85,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Container(width: 40, height: 5, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10)))),
            const SizedBox(height: 20),
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(imagePath, height: 280, fit: BoxFit.contain),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: Text(title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold))),
                const Icon(Icons.favorite_border, color: Color(0xFF5A57AB)),
              ],
            ),
            const Text("Good Day", style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 12),
            Text(
              "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Viverra dignissim ac ab, Nich et sed ac, eget malesuada.",
              style: TextStyle(color: Colors.grey[600], height: 1.5),
            ),
            const SizedBox(height: 20),
            const Text("Review", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            Row(
              children: [
                ...List.generate(4, (index) => const Icon(Icons.star, color: Colors.amber, size: 20)),
                const Icon(Icons.star_border, color: Colors.amber, size: 20),
                const Text(" (4.0)", style: TextStyle(color: Colors.grey)),
              ],
            ),
            const Spacer(),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(color: const Color(0xFFF2F2F7), borderRadius: BorderRadius.circular(12)),
                  child: Row(
                    children: [
                      IconButton(icon: const Icon(Icons.remove, size: 20), onPressed: () {}),
                      const Text("1", style: TextStyle(fontWeight: FontWeight.bold)),
                      IconButton(icon: const Icon(Icons.add, size: 20), onPressed: () {}),
                    ],
                  ),
                ),
                const SizedBox(width: 20),
                Text("\$$price", style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF5A57AB))),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF5A57AB),
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    ),
                    child: const Text("Continue shopping", style: TextStyle(fontSize: 16, color: Colors.white)),
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text("View cart", style: TextStyle(color: Color(0xFF5A57AB), fontWeight: FontWeight.bold)),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}