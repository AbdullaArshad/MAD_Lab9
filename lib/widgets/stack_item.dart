import 'package:flutter/material.dart';

class StackItem extends StatelessWidget {
  final String imageUrl;

  const StackItem({Key? key, required this.imageUrl}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: Stack(
        children: [
          Image.network(imageUrl, width: double.infinity, fit: BoxFit.cover),
          Container(color: Colors.black.withOpacity(0.3)),
          const Positioned(
            bottom: 10,
            left: 10,
            child: Text(
              "Stack Example",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const Positioned(
            top: 10,
            right: 10,
            child: Icon(Icons.star, color: Colors.yellow, size: 30),
          ),
        ],
      ),
    );
  }
}
