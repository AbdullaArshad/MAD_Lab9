import 'package:flutter/material.dart';
import '../widgets/card_item.dart';
import '../widgets/grid_item.dart';
import '../widgets/stack_item.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  final String imageUrl =
      'https://upload.wikimedia.org/wikipedia/commons/thumb/e/e4/Hot_air_balloon_1.jpg/800px-Hot_air_balloon_1.jpg';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Flutter Layout Demo")),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text("Sliver AppBar"),
              background: Image.network(imageUrl, fit: BoxFit.cover),
            ),
          ),

          // Cards (Sliver List)
          SliverList(
            delegate: SliverChildBuilderDelegate(
                  (context, index) {
                return CardItem(
                  imageUrl: imageUrl,
                  title: "Card Item #$index",
                );
              },
              childCount: 5,
            ),
          ),

          // Grid (Sliver Grid)
          SliverPadding(
            padding: const EdgeInsets.all(10),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                    (context, index) {
                  return GridItem(imageUrl: imageUrl);
                },
                childCount: 6,
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 1,
              ),
            ),
          ),

          // Stack Example
          SliverToBoxAdapter(
            child: StackItem(imageUrl: imageUrl),
          ),

          // Simple List
          SliverList(
            delegate: SliverChildListDelegate(
              List.generate(
                5,
                    (index) => ListTile(
                  leading: const Icon(Icons.label),
                  title: Text("ListTile Item #$index"),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
