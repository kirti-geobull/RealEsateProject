// import 'package:flutter/material.dart';
// import 'package:practice/ListMapProvider.dart';
// import 'package:practice/add_data_page.dart';
// import 'package:provider/provider.dart';
//
// class ListPage extends StatelessWidget {
//   const ListPage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey.shade100,
//
//       appBar: AppBar(
//         centerTitle: true,
//         backgroundColor: Colors.deepPurple,
//         title: const Text(
//           "My Contacts",
//           style: TextStyle(
//             color: Colors.white,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       ),
//
//       body: Consumer<ListMapProvider>(
//         builder: (context, provider, child) {
//           var allData = provider.getData();
//
//           if (allData.isEmpty) {
//             return const Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(
//                     Icons.contact_phone,
//                     size: 80,
//                     color: Colors.grey,
//                   ),
//                   SizedBox(height: 10),
//                   Text(
//                     "No Contacts Yet",
//                     style: TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   SizedBox(height: 5),
//                   Text(
//                     "Tap + button to add contacts",
//                     style: TextStyle(color: Colors.grey),
//                   ),
//                 ],
//               ),
//             );
//           }
//
//           return Center(
//             child: SizedBox(
//               width: MediaQuery.of(context).size.width > 900
//                   ? 700
//                   : MediaQuery.of(context).size.width * 0.9,
//               child: ListView.builder(
//                 padding: const EdgeInsets.all(16),
//                 itemCount: allData.length,
//                 itemBuilder: (context, index) {
//                   return Card(
//                     elevation: 3,
//                     margin: const EdgeInsets.only(bottom: 12),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(14),
//                     ),
//                     child: Padding(
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 12,
//                         vertical: 10,
//                       ),
//                       child: Row(
//                         children: [
//
//                           CircleAvatar(
//                             radius: 22,
//                             backgroundColor:
//                             Colors.deepPurple.shade100,
//                             child: Text(
//                               allData[index]["name"][0]
//                                   .toUpperCase(),
//                               style: const TextStyle(
//                                 fontSize: 18,
//                                 fontWeight: FontWeight.bold,
//                                 color: Colors.deepPurple,
//                               ),
//                             ),
//                           ),
//
//                           const SizedBox(width: 12),
//
//                           Expanded(
//                             child: Column(
//                               crossAxisAlignment:
//                               CrossAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   allData[index]["name"],
//                                   style: const TextStyle(
//                                     fontSize: 16,
//                                     fontWeight: FontWeight.w600,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 3),
//                                 Text(
//                                   allData[index]["mobNo"],
//                                   style: TextStyle(
//                                     fontSize: 13,
//                                     color:
//                                     Colors.grey.shade600,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//
//                           IconButton(
//                             icon: const Icon(
//                               Icons.edit,
//                               size: 20,
//                               color: Colors.orange,
//                             ),
//                             onPressed: () {
//
//                               TextEditingController
//                               nameController =
//                               TextEditingController(
//                                 text: allData[index]["name"],
//                               );
//
//                               TextEditingController
//                               mobileController =
//                               TextEditingController(
//                                 text: allData[index]["mobNo"],
//                               );
//
//                               showDialog(
//                                 context: context,
//                                 builder: (context) {
//                                   return AlertDialog(
//                                     title: const Text(
//                                         "Update Contact"),
//
//                                     content: Column(
//                                       mainAxisSize:
//                                       MainAxisSize.min,
//                                       children: [
//                                         TextField(
//                                           controller:
//                                           nameController,
//                                           decoration:
//                                           const InputDecoration(
//                                             labelText:
//                                             "Name",
//                                             border:
//                                             OutlineInputBorder(),
//                                           ),
//                                         ),
//
//                                         const SizedBox(
//                                             height: 15),
//
//                                         TextField(
//                                           controller:
//                                           mobileController,
//                                           keyboardType:
//                                           TextInputType
//                                               .phone,
//                                           decoration:
//                                           const InputDecoration(
//                                             labelText:
//                                             "Mobile Number",
//                                             border:
//                                             OutlineInputBorder(),
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//
//                                     actions: [
//                                       TextButton(
//                                         onPressed: () {
//                                           Navigator.pop(
//                                               context);
//                                         },
//                                         child:
//                                         const Text(
//                                             "Cancel"),
//                                       ),
//
//                                       ElevatedButton(
//                                         onPressed: () {
//
//                                           context
//                                               .read<
//                                               ListMapProvider>()
//                                               .updateData(
//                                             {
//                                               "name":
//                                               nameController
//                                                   .text,
//                                               "mobNo":
//                                               mobileController
//                                                   .text,
//                                             },
//                                             index,
//                                           );
//
//                                           Navigator.pop(
//                                               context);
//                                         },
//                                         child:
//                                         const Text(
//                                             "Update"),
//                                       ),
//                                     ],
//                                   );
//                                 },
//                               );
//                             },
//                           ),
//
//                           IconButton(
//                             icon: const Icon(
//                               Icons.delete,
//                               size: 20,
//                               color: Colors.red,
//                             ),
//                             onPressed: () {
//                               showDialog(
//                                 context: context,
//                                 builder: (_) =>
//                                     AlertDialog(
//                                       title: const Text(
//                                           "Delete Contact"),
//                                       content: const Text(
//                                         "Are you sure you want to delete this contact?",
//                                       ),
//                                       actions: [
//                                         TextButton(
//                                           onPressed: () {
//                                             Navigator.pop(
//                                                 context);
//                                           },
//                                           child:
//                                           const Text(
//                                               "Cancel"),
//                                         ),
//                                         ElevatedButton(
//                                           onPressed: () {
//                                             context
//                                                 .read<
//                                                 ListMapProvider>()
//                                                 .deleteData(
//                                                 index);
//
//                                             Navigator.pop(
//                                                 context);
//                                           },
//                                           child:
//                                           const Text(
//                                               "Delete"),
//                                         ),
//                                       ],
//                                     ),
//                               );
//                             },
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),
//           );
//         },
//       ),
//
//       floatingActionButton: FloatingActionButton(
//         backgroundColor: Colors.deepPurple,
//         onPressed: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (_) => AddDataPage(),
//             ),
//           );
//         },
//         child: const Icon(
//           Icons.add,
//           color: Colors.white,
//         ),
//       ),
//     );
//   }
// }





import 'package:flutter/material.dart';
import 'package:practice/ListMapProvider.dart';
import 'package:practice/add_data_page.dart';
import 'package:provider/provider.dart';

class ListPage extends StatefulWidget {
  const ListPage({super.key});

  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  String searchText = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),

      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "My Contacts",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xff6A11CB),
                Color(0xff2575FC),
              ],
            ),
          ),
        ),
      ),

      body: Consumer<ListMapProvider>(
        builder: (context, provider, child) {
          var allData = provider.getData();

          var filteredData = allData.where((contact) {
            return contact["name"]
                .toString()
                .toLowerCase()
                .contains(searchText.toLowerCase());
          }).toList();

          if (allData.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(25),
                    decoration: BoxDecoration(
                      color: Colors.deepPurple.shade50,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.contact_phone,
                      size: 80,
                      color: Colors.deepPurple,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "No Contacts Yet",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Tap Add Contact to begin",
                    style: TextStyle(
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            );
          }

          final colors = [
            Colors.blue,
            Colors.green,
            Colors.orange,
            Colors.pink,
            Colors.teal,
            Colors.red,
            Colors.purple,
          ];

          return Column(
            children: [

              /// Search Bar
              Container(
                margin: const EdgeInsets.all(16),
                child: TextField(
                  onChanged: (value) {
                    setState(() {
                      searchText = value;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: "Search contacts...",
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),

              /// Contact Count
              Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Text(
                      "${filteredData.length} Contacts",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              Expanded(
                child: Center(
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width >
                        900
                        ? 750
                        : MediaQuery.of(context).size.width *
                        0.95,

                    child: ListView.builder(
                      padding: const EdgeInsets.all(12),
                      itemCount: filteredData.length,
                      itemBuilder: (context, index) {
                        return Card(
                          elevation: 5,
                          color: Colors.white,
                          shadowColor: Colors.black12,
                          margin:
                          const EdgeInsets.only(bottom: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(20),
                          ),

                          child: ListTile(
                            contentPadding:
                            const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 10,
                            ),

                            leading: CircleAvatar(
                              radius: 25,
                              backgroundColor:
                              colors[index %
                                  colors.length]
                                  .withOpacity(0.15),

                              child: Text(
                                filteredData[index]["name"][0]
                                    .toUpperCase(),
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight:
                                  FontWeight.bold,
                                  color: colors[index %
                                      colors.length],
                                ),
                              ),
                            ),

                            title: Text(
                              filteredData[index]["name"],
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),

                            subtitle: Padding(
                              padding:
                              const EdgeInsets.only(
                                  top: 4),
                              child: Text(
                                filteredData[index]
                                ["mobNo"],
                                style: TextStyle(
                                  color:
                                  Colors.grey.shade700,
                                ),
                              ),
                            ),

                            trailing: Row(
                              mainAxisSize:
                              MainAxisSize.min,
                              children: [

                                /// EDIT
                                IconButton(
                                  icon: const Icon(
                                    Icons.edit,
                                    color: Colors.orange,
                                  ),
                                  onPressed: () {
                                    TextEditingController
                                    nameController =
                                    TextEditingController(
                                      text:
                                      filteredData[index]
                                      ["name"],
                                    );

                                    TextEditingController
                                    mobileController =
                                    TextEditingController(
                                      text:
                                      filteredData[index]
                                      ["mobNo"],
                                    );

                                    showDialog(
                                      context: context,
                                      builder: (_) =>
                                          AlertDialog(
                                            shape:
                                            RoundedRectangleBorder(
                                              borderRadius:
                                              BorderRadius
                                                  .circular(
                                                  20),
                                            ),
                                            title: const Text(
                                              "Update Contact",
                                            ),
                                            content: Column(
                                              mainAxisSize:
                                              MainAxisSize
                                                  .min,
                                              children: [
                                                TextField(
                                                  controller:
                                                  nameController,
                                                  decoration:
                                                  const InputDecoration(
                                                    labelText:
                                                    "Name",
                                                    border:
                                                    OutlineInputBorder(),
                                                  ),
                                                ),
                                                const SizedBox(
                                                    height:
                                                    15),
                                                TextField(
                                                  controller:
                                                  mobileController,
                                                  decoration:
                                                  const InputDecoration(
                                                    labelText:
                                                    "Mobile Number",
                                                    border:
                                                    OutlineInputBorder(),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            actions: [
                                              TextButton(
                                                onPressed:
                                                    () {
                                                  Navigator.pop(
                                                      context);
                                                },
                                                child:
                                                const Text(
                                                    "Cancel"),
                                              ),
                                              ElevatedButton(
                                                onPressed:
                                                    () {
                                                  provider
                                                      .updateData(
                                                    {
                                                      "name":
                                                      nameController
                                                          .text,
                                                      "mobNo":
                                                      mobileController
                                                          .text,
                                                    },
                                                    allData.indexOf(
                                                        filteredData[
                                                        index]),
                                                  );

                                                  Navigator.pop(
                                                      context);
                                                },
                                                child:
                                                const Text(
                                                    "Update"),
                                              ),
                                            ],
                                          ),
                                    );
                                  },
                                ),

                                /// DELETE
                                IconButton(
                                  icon: const Icon(
                                    Icons.delete,
                                    color: Colors.red,
                                  ),
                                  onPressed: () {
                                    showDialog(
                                      context: context,
                                      builder: (_) =>
                                          AlertDialog(
                                            shape:
                                            RoundedRectangleBorder(
                                              borderRadius:
                                              BorderRadius
                                                  .circular(
                                                  20),
                                            ),
                                            title: const Text(
                                                "Delete Contact"),
                                            content:
                                            const Text(
                                              "Are you sure you want to delete this contact?",
                                            ),
                                            actions: [
                                              TextButton(
                                                onPressed:
                                                    () {
                                                  Navigator.pop(
                                                      context);
                                                },
                                                child:
                                                const Text(
                                                    "Cancel"),
                                              ),
                                              ElevatedButton(
                                                onPressed:
                                                    () {
                                                  provider.deleteData(
                                                    allData.indexOf(
                                                        filteredData[
                                                        index]),
                                                  );

                                                  Navigator.pop(
                                                      context);
                                                },
                                                child:
                                                const Text(
                                                    "Delete"),
                                              ),
                                            ],
                                          ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),

      floatingActionButton:
      FloatingActionButton.extended(
        backgroundColor: const Color(0xff6A11CB),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddDataPage(),
            ),
          );
        },
        icon: const Icon(
          Icons.person_add,
          color: Colors.white,
        ),
        label: const Text(
          "Add Contact",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}