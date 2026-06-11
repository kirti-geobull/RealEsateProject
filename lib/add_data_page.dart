import 'package:flutter/material.dart';
import 'package:practice/ListMapProvider.dart';
import 'package:provider/provider.dart';

class AddDataPage extends StatelessWidget {
  AddDataPage({super.key});

  final TextEditingController nameController =
  TextEditingController();

  final TextEditingController mobileController =
  TextEditingController();

  void showValidationDialog(
      BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text(
          "Validation Error",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFAF7FA),

      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Add Contact",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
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

      body: Center(
        child: SingleChildScrollView(
          child: Container(
            width: MediaQuery.of(context).size.width > 900
                ? 500
                : MediaQuery.of(context).size.width * 0.92,
            margin: const EdgeInsets.all(20),

            child: Card(
              elevation: 10,
              shadowColor: Colors.black12,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),

              child: Padding(
                padding: const EdgeInsets.all(25),

                child: Column(
                  children: [

                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.deepPurple,
                          width: 2,
                        ),
                      ),
                      child: CircleAvatar(
                        radius: 50,
                        backgroundColor:
                        Colors.deepPurple.shade50,
                        child: const Icon(
                          Icons.person,
                          size: 55,
                          color: Colors.deepPurple,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      "Create New Contact",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      "Save your contacts securely",
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 14,
                      ),
                    ),

                    const SizedBox(height: 35),

                    /// Name Field
                    TextField(
                      controller: nameController,
                      textCapitalization:
                      TextCapitalization.words,
                      decoration: InputDecoration(
                        labelText: "Full Name",
                        prefixIcon: const Icon(
                          Icons.person_outline,
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade50,
                        border: OutlineInputBorder(
                          borderRadius:
                          BorderRadius.circular(18),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    /// Mobile Field
                    TextField(
                      controller: mobileController,
                      keyboardType: TextInputType.number,
                      maxLength: 10,
                      decoration: InputDecoration(
                        counterText: "",
                        labelText: "Mobile Number",
                        prefixIcon: const Icon(
                          Icons.phone_outlined,
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade50,
                        border: OutlineInputBorder(
                          borderRadius:
                          BorderRadius.circular(18),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),

                    const SizedBox(height: 35),

                    /// Save Button
                    SizedBox(
                      width: double.infinity,
                      height: 55,

                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          elevation: 5,
                          backgroundColor:
                          const Color(0xff6A11CB),
                          shape:
                          RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(
                                18),
                          ),
                        ),

                        onPressed: () {
                          String name =
                          nameController.text.trim();

                          String mobile =
                          mobileController.text.trim();

                          /// Name Validation
                          if (name.isEmpty) {
                            showValidationDialog(
                              context,
                              "Please enter contact name",
                            );
                            return;
                          }

                          /// Mobile Empty Validation
                          if (mobile.isEmpty) {
                            showValidationDialog(
                              context,
                              "Please enter mobile number",
                            );
                            return;
                          }

                          /// Digits Only Validation
                          if (!RegExp(r'^[0-9]+$')
                              .hasMatch(mobile)) {
                            showValidationDialog(
                              context,
                              "Mobile number must contain only digits",
                            );
                            return;
                          }

                          /// 10 Digit Validation
                          if (mobile.length != 10) {
                            showValidationDialog(
                              context,
                              "Mobile number must be exactly 10 digits",
                            );
                            return;
                          }

                          context
                              .read<ListMapProvider>()
                              .addData({
                            "name": name,
                            "mobNo": mobile,
                          });

                          Navigator.pop(context);
                        },

                        child: const Row(
                          mainAxisAlignment:
                          MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.save,
                              color: Colors.white,
                            ),
                            SizedBox(width: 10),
                            Text(
                              "Save Contact",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}