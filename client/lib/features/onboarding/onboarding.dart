import 'package:client/routes/generated_routes.dart';
import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Stack(
            children: [
              VxArc(
                  arcType: VxArcType.convex,
                  height: 65,
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Color.fromARGB(109, 215, 46, 34),
                    ),
                    height: 440,
                    width: MediaQuery.of(context).size.width,
                  )),
              VxArc(
                  arcType: VxArcType.convex,
                  height: 55,
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Color.fromARGB(255, 215, 46, 34),
                      // image: DecorationImage(
                      //     image: AssetImage(
                      //   "assets/default/burger.png",
                      // ))
                    ),
                    // padding: EdgeInsets.all(230),
                    height: 400,
                    width: MediaQuery.of(context).size.width,
                    child: Padding(
                      padding: const EdgeInsets.all(60),
                      child: Image.asset(
                        "assets/default/burger.png",
                        height: 40,
                        width: 40,
                      ),
                    ),
                  )),
            ],
          ),
          const SizedBox(
            height: 30,
          ),
          const Text(
            "Make Your Day With Food",
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          const SizedBox(
            height: 30,
          ),
          Container(
            padding: const EdgeInsets.all(40),
            height: 150,
            width: 150,
            decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(150)),
                color: Colors.blue),
            child: InkWell(
              child: Container(
                // padding: const EdgeInsets.all(60),
                height: 100,
                width: 100,
                decoration: const BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(150)),
                    color: Colors.red),
                child: const Icon(
                  Icons.arrow_forward,
                  size: 50,
                ),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  GeneratedRoute().onGeneratedRoute(
                    const RouteSettings(name: '/'),
                  ),
                );
                // Navigator.push();
              },
            ),
          )
        ],
      ),
    );
  }
}
