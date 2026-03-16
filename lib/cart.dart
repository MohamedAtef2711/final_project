import 'package:flutter/material.dart';
import 'home.dart';
import 'category.dart';
import 'profile.dart';
import 'notification.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {

  int q1 = 1;
  int q2 = 1;
  int q3 = 1;
  int q4 = 1;

  double price1 = 20.99;
  double price2 = 27.12;
  double price3 = 60.12;
  double price4 = 30.99;

  double shipping = 30;

  double get subTotal => (q1 * price1) + (q2 * price2) + (q3 * price3) + (q4 * price4);
  double get total => subTotal + shipping;

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("My Cart"),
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
        child: Column(
          children: [

            cartItem(
              "Regular Fit Slogan",
              price1,
              "assets/images/book1.png",
              q1,
              () {
                setState(() {
                  q1++;
                });
              },
              () {
                if(q1 > 1){
                  setState(() {
                    q1--;
                  });
                }
              },
            ),

            cartItem(
              "Where Are You",
              price2,
              "assets/images/book2.png",
              q2,
              () {
                setState(() {
                  q2++;
                });
              },
              () {
                if(q2 > 1){
                  setState(() {
                    q2--;
                  });
                }
              },
            ),
              cartItem(
              "The Da Vinci Code",
              price3,
              "assets/images/book4.png",
              q3,
              () {
                setState(() {
                  q3++;
                });
              },
              () {
                if(q3 > 1){
                  setState(() {
                    q3--;
                  });
                }
              },
            ),
              cartItem(
              "Bright Young",
              price4,
              "assets/images/book5.png",
              q4,
              () {
                setState(() {
                  q4++;
                });
              },
              () {
                if(q4 > 1){
                  setState(() {
                    q4--;
                  });
                }
              },
            ),

            const Spacer(),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Sub-total"),
                Text("\$${subTotal.toStringAsFixed(2)}"),
              ],
            ),

            const SizedBox(height:10),

            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("VAT (%)"),
                Text("\$0.00"),
              ],
            ),

            const SizedBox(height:10),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Shipping fee"),
                Text("\$$shipping"),
              ],
            ),

            const Divider(height:30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Total",style: TextStyle(fontWeight: FontWeight.bold)),
                Text("\$${total.toStringAsFixed(2)}",
                    style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),

            const SizedBox(height:20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: (){},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical:16),
                ),
                child: const Text("Go To Checkout",
                style: TextStyle(
                        color: Colors.white
                    ),
                ),
              ),
            )

          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF5A57AB),
        unselectedItemColor: Colors.grey,
        currentIndex: 2,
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

  Widget cartItem(String title,double price,String image,int qty,VoidCallback add,VoidCallback remove){

    return Padding(
      padding: const EdgeInsets.only(bottom:20),
      child: Row(
        children: [

          Image.asset(image,height:70,width:70),

          const SizedBox(width:12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title),
                Text("\$${price.toString()}"),
              ],
            ),
          ),

          Row(
            children: [
              IconButton(
                onPressed: remove,
                icon: const Icon(Icons.remove),
              ),

              Text(qty.toString()),

              IconButton(
                onPressed: add,
                icon: const Icon(Icons.add),
              ),
            ],
          )

        ],
      ),
    );
  }
}