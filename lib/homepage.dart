import 'package:bloodapp/number.dart';
import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final List<Map<String, String>> welcomeItem = [
    {
      'picture': 'assets/savelife.jpg',
      'title': 'We Save Lives',
      'desc': 'Connecting blood donors with recipients',
    },
    {
      'picture': 'assets/savelife.jpg',
      'title': 'Find Blood',
      'desc': 'We match and connect with nearby donors',
    },
    {
      'picture': 'assets/savelife.jpg',
      'title': 'Forever Free',
      'desc': 'You do not have to pay for anything',
    },
  ];

  int index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 40),
              SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Container(
                      child: Image.asset(
                        welcomeItem[index]['picture'] ?? 'assets/savelife.jpg',
                        height: 150,
                      ),
                    ),
                    Container(
                      child: Text(
                        welcomeItem[index]['title'] ?? '',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.normal,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Container(
                      child: Text(
                        welcomeItem[index]['desc'] ?? '',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.normal,
                          color: Colors.black54,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 80),
              Row(
                mainAxisAlignment: index == 2
                    ? MainAxisAlignment.center
                    : MainAxisAlignment.spaceEvenly,
                children: [
                  index == 2
                      ? const SizedBox()
                      : Row(
                          children: [
                            Container(
                              margin: const EdgeInsets.only(right: 5),
                              height: 8,
                              width: 8,
                              decoration: BoxDecoration(
                                color: index == 0
                                    ? Colors.redAccent
                                    : Colors.grey.shade300,
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.only(right: 5),
                              height: 8,
                              width: 8,
                              decoration: BoxDecoration(
                                color: index == 1
                                    ? Colors.redAccent
                                    : Colors.grey.shade300,
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                            Container(
                              height: 8,
                              width: 8,
                              decoration: BoxDecoration(
                                color: index == 2
                                    ? Colors.redAccent
                                    : Colors.grey.shade300,
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                          ],
                        ),
                ],
              ),
              const SizedBox(height: 50),
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Numberpage()),
                  );
                },
                child: Container(
                  height: 45,
                  width: 250,
                  decoration: BoxDecoration(
                    color: Colors.redAccent,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  padding: const EdgeInsets.only(top: 11),
                  child: const Text(
                    'Continue with number',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.w300,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
