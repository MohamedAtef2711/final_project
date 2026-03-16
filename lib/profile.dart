import 'package:flutter/material.dart';
import 'package:second_project/login.dart';
import 'cart.dart';
import 'home.dart';
import 'category.dart';
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Profile"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(

          children: [

            Row(
              children: [

                const CircleAvatar(
                  radius:30,
                  backgroundImage: AssetImage("assets/images/profile.png"),
                ),

                const SizedBox(width:12),

                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Mohamed Atef",
                        style: TextStyle(
                            fontWeight: FontWeight.bold
                        )),
                    Text("01023645581"
                        ,style: TextStyle(
                            color: Colors.grey
                        ),
                    ),
                  ],
                ),

                const Spacer(),

                TextButton(
                  onPressed: (){
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => Login()));
                  },
                  child: const Text("logout"
                      ,style: TextStyle(
                          color: Colors.red
                      ),
                  ),
                ),

              ],
            ),

            const SizedBox(height:30),

            menuItem(Icons.person,"My Account"),
            menuItem(Icons.location_on,"Address"),
            menuItem(Icons.local_offer,"Offers & Promos"),
            menuItem(Icons.favorite,"Your Favorites"),
            menuItem(Icons.history,"Order History"),
            menuItem(Icons.help,"Help Center"),

          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
  type: BottomNavigationBarType.fixed,
  selectedItemColor: const Color(0xFF5A57AB),
  unselectedItemColor: Colors.grey,
  currentIndex: 3, 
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

  Widget menuItem(IconData icon,String text){

    return ListTile(

      leading: Icon(icon,color: const Color(0xFF5A57AB)),

      title: Text(text),

      trailing: const Icon(Icons.arrow_forward_ios,size:16),

    );
  }
}