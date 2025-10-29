import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:finance/constant/colors.dart';
import 'package:finance/main.dart';
import 'package:finance/pages/homePage.dart';
import 'package:finance/tools/CustomButton.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  PageController pageController = PageController();
  int currentIndex = 0;
  List<OnBordingCard> cards = [
    OnBordingCard(
      image: "assets/images/money1.gif",
      text: "Are you waste your money !",
      color: kMainGreen,
    ),
    const OnBordingCard(
      image: "assets/images/money2.gif",
      text: "We will help you to organize your money",
      color: Color(0xfff6b0c9),
    ),
    const OnBordingCard(
      image: "assets/images/money3.gif",
      text: "We will help you to save your money",
      color: Color(0xffadd427),
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          TextButton(
              onPressed: () {
                pref.setBool("newUser", false);
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const Homepage(),
                  ),
                  (route) => false,
                );
              },
              child: const Text("Skip")),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              width: double.maxFinite,
              height: 370,
              child: PageView.builder(
                onPageChanged: (value) {
                  setState(() {
                    currentIndex = value;
                  });
                },
                controller: pageController,
                itemCount: cards.length,
                itemBuilder: (context, index) {
                  return cards[index];
                },
              ),
            ),
            const Gap(100),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                    currentIndex == 0
                        ? CupertinoIcons.money_dollar_circle_fill
                        : CupertinoIcons.money_dollar_circle,
                    size: currentIndex == 0 ? 45 : 25,
                    color: currentIndex == 0 ? Colors.yellow : kDark),
                const Gap(10),
                Icon(
                    currentIndex == 1
                        ? CupertinoIcons.money_dollar_circle_fill
                        : CupertinoIcons.money_dollar_circle,
                    size: currentIndex == 1 ? 45 : 25,
                    color: currentIndex == 1 ? Colors.yellow : kDark),
                const Gap(10),
                Icon(
                    currentIndex == 2
                        ? CupertinoIcons.money_dollar_circle_fill
                        : CupertinoIcons.money_dollar_circle,
                    size: currentIndex == 2 ? 45 : 25,
                    color: currentIndex == 2 ? Colors.yellow : kDark),
              ],
            ),
            const Gap(40),
            // ignore: unrelated_type_equality_checks
            GestureDetector(
              onTap: () {
                if (currentIndex + 1 == cards.length) {
                  pref.setBool("newUser", false);

                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const Homepage(),
                    ),
                    (route) => false,
                  );
                } else {
                  pageController.nextPage(
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.bounceInOut);
                }
              },
              child: CustomButton(
                  name: currentIndex + 1 == cards.length ? "Finish" : "Next",
                  color: Colors.yellow.withOpacity(0.7)),
            ),
            const Gap(40),
          ],
        ),
      ),
    );
  }
}

class OnBordingCard extends StatefulWidget {
  const OnBordingCard(
      {super.key,
      required this.image,
      required this.text,
      required this.color});
  final String image, text;
  final Color color;

  @override
  State<OnBordingCard> createState() => _OnBordingCardState();
}

class _OnBordingCardState extends State<OnBordingCard> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image(
              image: AssetImage(widget.image),
              height: 300,
              width: 300,
            ),
            const Gap(30),
            DefaultTextStyle(
              style: TextStyle(fontSize: 20, color: widget.color),
              child: AnimatedTextKit(
                isRepeatingAnimation: false,
                animatedTexts: [
                  TypewriterAnimatedText(
                    widget.text,
                    speed: const Duration(milliseconds: 40),
                  ),
                ],
              ),
            )
          ],
        ),
      ],
    );
  }
}
