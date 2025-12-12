import 'package:flutter/material.dart';

class CardItem extends StatelessWidget {
  final String imageUrl;
  final String title;

  const CardItem({
    Key? key,
    required this.imageUrl,
    required this.title,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10),
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            imageUrl,   // NOW USING PASSED IMAGE
            width: 60,
            height: 60,
            fit: BoxFit.cover,
          ),
        ),
        title: Text(title),      // USING TITLE
        subtitle: const Text("This is a styled card item."),
      ),
    );
  }
}
