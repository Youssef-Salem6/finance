import 'package:flutter/material.dart';

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Image(
            image: NetworkImage(
                "https://image.civitai.com/xG1nkqKTMzGDvpLrqFT7WA/5cfd5fca-8180-4a0c-a039-5f2a53f762b6/original=true,quality=90/efe0cdbf6e8d928d2792827450536c33798a638ce1fef6e91f231006b4f0dbdf.jpeg"),
            width: 300,
            height: 400,
          ),
          Container(
            width: 400,
            height: 100,
            decoration: BoxDecoration(
                color: Colors.pink,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.black)),
            child: Center(
              child: Text(
                "My name is salem",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
