import 'package:flutter/material.dart';

class TabNavigation extends StatelessWidget {
  const TabNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          Container(
            color: Colors.green,
            child: const TabBar(
              indicatorColor: Colors.white,
              labelColor: Colors.white,
              tabs: [
                Tab(text: "Chats"),
                Tab(text: "Status"),
                Tab(text: "Calls"),
              ],
            ),
          ),

          Expanded(
            child: TabBarView(
              children: [
                ListView.builder(
                  itemCount: 15,
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: CircleAvatar(
                        child: Text("${index + 1}"),
                      ),
                      title: Text("User ${index + 1}"),
                      subtitle: const Text("Hello! How are you?"),
                      trailing: const Text("10:30 AM"),
                    );
                  },
                ),

                const Center(
                  child: Text(
                    "Status Updates",
                    style: TextStyle(fontSize: 24),
                  ),
                ),

                const Center(
                  child: Text(
                    "Call History",
                    style: TextStyle(fontSize: 24),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}