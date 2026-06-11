import 'package:flutter/material.dart';

class TabNavigation extends StatelessWidget {
  const TabNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: SafeArea(
        child: Column(
          children: [
            Container(
              color: Colors.green,
              child: const TabBar(
                labelColor: Colors.white,
                indicatorColor: Colors.white,
                tabs: [
                  Tab(text: "All"),
                  Tab(text: "Unread"),
                  Tab(text: "Groups"),
                  Tab(text: "Favourites"),
                ],
              ),
            ),

            Expanded(
              child: TabBarView(
                children: [
                  ListView.builder(
                    itemCount: 20,
                    itemBuilder: (context, index) {
                      return ListTile(
                        leading: CircleAvatar(
                          child: Text("${index + 1}"),
                        ),
                        title: Text("User ${index + 1}"),
                        subtitle: const Text("Hello!"),
                      );
                    },
                  ),

                  const Center(child: Text("Unread Messages")),
                  const Center(child: Text("Groups")),
                  const Center(child: Text("Favourites")),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}