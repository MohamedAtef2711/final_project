import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  PageController controller = PageController();
  int page = 0;

  Future<void> finishOnboarding() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool("seenOnboarding", true);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => Login()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [

            Align(
              alignment: Alignment.topLeft,
              child: TextButton(
                onPressed: () {
                  finishOnboarding();
                },
                child: Text("Skip"),
              ),
            ),

            Expanded(
              child: PageView(
                controller: controller,
                onPageChanged: (i) {
                  setState(() {
                    page = i;
                  });
                },
                children: [
                  _page1(),
                  _page2(),
                  _page3(),
                ],
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                3,
                (index) => Container(
                  margin: EdgeInsets.all(4),
                  width: page == index ? 10 : 6,
                  height: page == index ? 10 : 6,
                  decoration: BoxDecoration(
                    color: page == index
                        ? Colors.deepPurple
                        : Colors.grey,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),

            SizedBox(height: 30),

            Padding(
              padding: EdgeInsets.all(20),
              child: SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {

                    if (page < 2) {
                      controller.nextPage(
                        duration: Duration(milliseconds: 400),
                        curve: Curves.easeIn,
                      );
                    } else {
                      finishOnboarding();
                    }

                  },
                  child: Text(
                    page == 2 ? "Get Started" : "Continue",
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _page1() {
    return Padding(
      padding: EdgeInsets.all(20),
      child: Column(
        children: [

          Image.asset("assets/images/on1.png", height: 320, width: 320),

          SizedBox(height: 40),

          Text(
            "Now reading books will be easier",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700 ,height: 1.35),
          ),

          SizedBox(height: 15),

          Text(
            "Discover new worlds, join a vibrant reading community. Start your reading adventure effortlessly with us.",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey, fontSize: 16,fontWeight: FontWeight.w400 ,height: 1.5),
          ),

        ],
      ),
    );
  }

  Widget _page2() {
    return Padding(
      padding: EdgeInsets.all(20),
      child: Column(
        children: [

          Image.asset("assets/images/on2.png", height: 320, width: 320),

          SizedBox(height: 40),

          Text(
            "Your Bookish Soulmate Awaits",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700 ,height: 1.35),
          ),

          SizedBox(height: 15),

          Text(
            "Let us be your guide to the perfect read. Discover books tailored to your tastes for a truly rewarding experience.",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey, fontSize: 16,fontWeight: FontWeight.w400 ,height: 1.5),
          ),

        ],
      ),
    );
  }

  Widget _page3() {
    return Padding(
      padding: EdgeInsets.all(20),
      child: Column(
        children: [

          Image.asset("assets/images/on3.png", height: 320, width: 320),

          SizedBox(height: 40),

          Text(
            "Start Your Adventure",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700 ,height: 1.35),
          ),

          SizedBox(height: 15),

          Text(
            "Ready to embark on a quest for inspiration and knowledge? Your adventure begins now. Let's go!",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey, fontSize: 16,fontWeight: FontWeight.w400 ,height: 1.5),
          ),

        ],
      ),
    );
  }
}