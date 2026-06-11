import 'package:app_links/app_links.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart%20';
import 'package:practice/ProfilePage.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  late AppLinks appLinks;

  @override
  void initState() {
    super.initState();

    appLinks = AppLinks();

    appLinks.uriLinkStream.listen((uri) {
      print("URI RECEIVED = $uri");

      if (uri.path == '/profile') {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProfilePage(),
          ),
        );
      }
    });
  }

  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar
          (title: Text("Home"),
        ),
        body: Center(child: Column
            (
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Home Page"),

              SizedBox(height: 20),

              ElevatedButton
                (onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) =>
                          ProfilePage(),),
                  );
                },
                child: Text("Open Profile"),
              ),
            ],
          ),
        ),
      );
  }
}