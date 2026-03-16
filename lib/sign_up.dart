import 'package:flutter/material.dart';
import 'login.dart';

class SignUp extends StatefulWidget {
  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  TextEditingController emailController = TextEditingController();  
  TextEditingController passwordController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  bool m = true;

  GlobalKey<FormState> Key = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(left: 25, right: 25 , bottom: 25, top: 50),
        child: Form(  
          key: Key,
        child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children:[
              IconButton(onPressed: (){Navigator.pop(context);}, icon: Icon(Icons.arrow_back)),
              SizedBox(height: 20),
              Text( 
                "Sign Up 👋",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 40,
                ),
              ),
              Text( 
                "Create account and choose favorite menus",   
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.grey,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 40),
              TextFormField(
                validator: (value)=> value!.trim().isNotEmpty ? null : "Name is required",
                controller: nameController,
                decoration: InputDecoration(
                  hintText: "Name",
                prefixIcon: Icon(Icons.person),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: Colors.black,
                    width: 1,

                  ),
                ),
                disabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: Colors.grey,
                    width: 1,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: Colors.green,
                    width: 1,
                  ),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: Colors.red,
                    width: 1,
                  ),
                ),

              )
              ),
              SizedBox(height: 20),
              TextFormField(
                validator: (value)=> value!.isValidEmail() ? null : "Not a valid email",
                controller: emailController,
                decoration: InputDecoration(
                  hintText: "Email",
                prefixIcon: Icon(Icons.email),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: Colors.black,
                    width: 1,

                  ),
                ),
                disabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: Colors.grey,
                    width: 1,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: Colors.green,
                    width: 1,
                  ),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: Colors.red,
                    width: 1,
                  ),
                ),

              )
              ),
              SizedBox(height: 20),
              TextFormField(
                validator: (value) => value!.length >= 8 ? null : "Password must be at least 8 characters",
                controller: passwordController,
                decoration: InputDecoration(
                  suffixIcon: IconButton(onPressed: () {
                    setState(() {
                      m = !m;
                    });
                  }, icon: m ? Icon(Icons.visibility_off_outlined) : Icon(Icons.visibility)),
                  hintText: "Password",
                  prefixIcon: Icon(Icons.password),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: Colors.black,
                    width: 1,

                  ),
                ),
                disabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: Colors.grey,
                    width: 1,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: Colors.green,
                    width: 1,
                  ),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: Colors.red,
                    width: 1,
                  ),
                ),

              ),
              obscureText: m ? true : false,
              ),
              SizedBox(height: 10),
              MaterialButton(
                color: Colors.deepPurple,
                 shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                 ),
                 height: 50,
                 minWidth: double.infinity,
                onPressed: () {
                  if(Key.currentState!.validate()){
                  Navigator.pop(context);
                  }
                },
                 child: Text("Register",style: TextStyle(color: Colors.white),
                 ),
              ),
              SizedBox(height: 20),
               Row(
                children: [
                  Expanded(child: Divider()),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Text("or Social Media Login"),
                  ),
                  Expanded(child: Divider()),
                ],
              ),

              SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  CircleAvatar(
                    radius: 25,
                    backgroundColor: Colors.grey.shade200,
                    child: Text("G"),
                  ),

                  SizedBox(width: 20),

                  CircleAvatar(
                    radius: 25,
                    backgroundColor: Colors.grey.shade200,
                    child: Icon(Icons.facebook, color: Colors.blue),
                  ),

                  SizedBox(width: 20),

                  CircleAvatar(
                    radius: 25,
                    backgroundColor: Colors.grey.shade200,
                    child: Icon(Icons.apple),
                  ),
                ],
              ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Already have an account?"),
                    TextButton(onPressed: (){Navigator.push(context,MaterialPageRoute(builder: (context) => Login(),),);}, child: Text("Sign in", style: TextStyle(color: Colors.deepPurple),)),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
  

}
extension EmailValidator on String { 
  bool isValidEmail() { 
  return RegExp( r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$') .hasMatch(this); 
 } 
}
