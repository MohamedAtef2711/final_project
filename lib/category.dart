import 'package:flutter/material.dart';
import 'cart.dart';
import 'home.dart';
import 'profile.dart';
import 'notification.dart';
class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const Icon(Icons.search,color: Colors.black),
        title: const Text(
          "Category",
          style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
          actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.black),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => notification()),
              );
            },
          )
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: GridView.count(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 0.75,

          children: [

            bookItem("The Da Vinci Code","\$19.99","assets/images/book4.png"),
            bookItem("Carrie Fisher","\$27.12","assets/images/book5.png"),
            bookItem("The Good Sister","\$27.12","assets/images/book6.png"),
            bookItem("The Waiting","\$27.12","assets/images/book7.png"),
            bookItem("Where Are You","\$27.12","assets/images/book8.png"),
            bookItem("Bright Young","\$20.99","assets/images/book9.png"),

          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
  type: BottomNavigationBarType.fixed,
  selectedItemColor: const Color(0xFF5A57AB),
  unselectedItemColor: Colors.grey,
  currentIndex: 1, 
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

  Widget bookItem(String title,String price,String image){

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [

        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(image,height:150,width:double.infinity,fit:BoxFit.cover),
        ),

        const SizedBox(height:8),

        Text(title,
            style: const TextStyle(
                fontWeight: FontWeight.w600
            )
        ),

        Text(price,
            style: const TextStyle(
                color: Color(0xFF5A57AB),
                fontWeight: FontWeight.bold
            )
        )

      ],
    );
  }
}
