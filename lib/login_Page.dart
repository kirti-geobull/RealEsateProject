// import 'package:flutter/material.dart';
//
// void main() {
//   runApp(LoginPage());
// }
//
// class LoginPage extends StatelessWidget {
//   // const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Login Page',
//       theme: ThemeData(
//         colorScheme: .fromSeed(seedColor: Colors.deepPurple),
//       ),
//       home:  MyHomePage(),
//     );
//   }
// }
//
// class MyHomePage extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//       appBar: AppBar(
//
//         title: Text("Login Page"),
//       ),
//       body: Center(
//         child:  Container(
//           width: 300,
//           height: 300,
//           decoration:BoxDecoration( color: Colors.cyanAccent,borderRadius: BorderRadius.circular(10),border: Border.all()),
//           child:Column(
//             children: [
//
//               Padding(
//                 padding: const EdgeInsets.all(15),
//                 child: CircleAvatar(
//                   backgroundImage: AssetImage('assets/images/icon.png' ),
//                 ),
//               ),
//               Text("Login Page", style: TextStyle(fontSize: 22, color: Colors.black),),
//
//               Padding(padding: const EdgeInsets.all(8.0),
//                 child: TextField(decoration: InputDecoration(
//                   labelText: "Enter User Name",
//                   hintText: "Name",
//                   border: OutlineInputBorder(),
//                 ),
//                 ),
//               ),
//               Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: TextField(decoration:InputDecoration(
//                     labelText:"Enter Password" ,
//                     hintText: "password",
//                     border: OutlineInputBorder()
//                 ),),
//               ),
//               Padding(
//                 padding: const EdgeInsets.all(18),
//                 child: ElevatedButton(
//                   child: Text("Submit",style: TextStyle(fontSize: 22, color: Colors.black),),
//                   onPressed:()
//                   {
//                     print("Submit");
//
//                   },
//
//                 ),
//               ),
//             ],
//           ),
//
//         ),
//
//
//
//
//
//
//       ),
//     );
//
//   }
// }
//


import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginPage(),
    );
  }
}

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final TextEditingController userController = TextEditingController();
  final TextEditingController passController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Container(
              width: 330,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.95),
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 15,
                    offset: Offset(0, 8),
                  )
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircleAvatar(
                    radius: 35,
                    backgroundColor: Colors.blue,
                    child: Icon(Icons.person, size: 40, color: Colors.white),
                  ),
                  const SizedBox(height: 15),

                  const Text(
                    "Welcome Back",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 25),

                  TextField(
                    controller: userController,
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.person),
                      labelText: "Username",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  TextField(
                    controller: passController,
                    obscureText: true,
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.lock),
                      labelText: "Password",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        print("Login clicked");
                      },
                      child: const Text(
                        "Login",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}