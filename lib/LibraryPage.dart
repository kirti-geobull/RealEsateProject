import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:practice/Book_Controller.dart';

class Library_Page extends StatefulWidget {
  const Library_Page({super.key});

  @override
  State<Library_Page> createState() => _Library_PageState();
}

class _Library_PageState extends State<Library_Page> {
  final BookController controller =
  Get.put(BookController());

  final TextEditingController bookController =
  TextEditingController();

  final TextEditingController authorController =
  TextEditingController();

  final TextEditingController typeController=TextEditingController();

  @override
  void dispose() {
    bookController.dispose();
    authorController.dispose();
    super.dispose();
  }

  Color getBookColor(ColorType type) {
    switch (type) {
      case ColorType.blue:
        return Colors.blue.shade700;
      case ColorType.green:
        return Colors.green.shade700;
      case ColorType.orange:
        return Colors.orange.shade700;
      case ColorType.purple:
        return Colors.purple.shade700;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),

      appBar: AppBar(
        title: const Text("My Library 📚"),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            /// HEADER CARD
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Colors.indigo,
                    Colors.deepPurple,
                  ],
                ),
                borderRadius:
                BorderRadius.circular(20),
              ),

              child: Column(
                children: [

                  const Icon(
                    Icons.menu_book,
                    color: Colors.white,
                    size: 60,
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "Personal Library",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Obx(
                        () => Text(
                      "${controller.books.length} Books Added",
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// BOOK NAME
            TextField(
              controller: bookController,
              decoration: InputDecoration(
                hintText: "Book Name",
                prefixIcon:
                const Icon(Icons.book),

                border: OutlineInputBorder(
                  borderRadius:
                  BorderRadius.circular(
                      15),
                ),
              ),
            ),

            const SizedBox(height: 12),

            /// AUTHOR NAME
            TextField(
              controller: authorController,
              decoration: InputDecoration(
                hintText: "Author Name",
                prefixIcon:
                const Icon(Icons.person),

                border: OutlineInputBorder(
                  borderRadius:
                  BorderRadius.circular(
                      15),
                ),
              ),
            ),

            const SizedBox(height: 12),

            /// AUTHOR NAME
            TextField(
              controller: typeController,
              decoration: InputDecoration(
                hintText: "Book Type",
                prefixIcon:
                const Icon(Icons.type_specimen),

                border: OutlineInputBorder(
                  borderRadius:
                  BorderRadius.circular(
                      15),
                ),
              ),
            ),

            const SizedBox(height: 15),

            /// ADD BUTTON
            SizedBox(
              width: double.infinity,

              child: ElevatedButton.icon(
                icon: const Icon(Icons.add),

                label: const Text(
                  "Add Book",
                ),

                style:
                ElevatedButton.styleFrom(
                  minimumSize:
                  const Size(
                    double.infinity,
                    50,
                  ),
                ),

                onPressed: () {
                  if (bookController.text
                      .trim()
                      .isEmpty ||
                      authorController.text
                          .trim()
                          .isEmpty) {
                    Get.snackbar(
                      "Required",
                      "Please enter book and author name",
                    );
                    return;
                  }

                  controller.addBook(
                    bookController.text.trim(),
                    authorController.text
                        .trim(),
                    authorController.text.trim(),
                  );

                  Get.snackbar(
                    "Success",
                    "Book Added Successfully",
                    snackPosition:
                    SnackPosition.BOTTOM,
                  );

                  bookController.clear();
                  authorController.clear();
                },
              ),
            ),

            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Colors.indigo,
                    Colors.deepPurple,
                  ],
                ),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                children: [

                  const Icon(
                    Icons.library_books,
                    color: Colors.white,
                  ),

                  const SizedBox(width: 10),

                  const Text(
                    "My Books",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const Spacer(),

                  Obx(
                        () => Text(
                      "${controller.books.length}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

            ),
            const SizedBox(height: 10),

            Expanded(
              child: Obx(() {

                if (controller
                    .books.isEmpty) {
                  return const Center(
                    child: Text(
                      "No Books Added Yet 📚",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.grey,
                      ),
                    ),
                  );
                }

                return ListView.builder(
                  itemCount:
                  controller.books.length,

                  itemBuilder:
                      (context, index) {

                    final book =
                    controller.books[index];

                    return Card(
                      elevation: 4,
                      margin:
                      const EdgeInsets.only(
                        bottom: 12,
                      ),

                      shape:
                      RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius
                            .circular(
                            15),
                      ),

                      child: ListTile(
                        contentPadding:
                        const EdgeInsets
                            .all(12),

                        leading:
                        CircleAvatar(
                          radius: 28,
                          backgroundColor:
                          getBookColor(
                              book.color),

                          child: const Icon(
                            Icons.menu_book,
                            color:
                            Colors.white,
                          ),
                        ),

                        title: Text(
                          book.title,
                          style:
                          const TextStyle(
                            fontWeight:
                            FontWeight
                                .bold,
                          ),
                        ),

                        subtitle: Text(
                          "Author: ${book.author}",
                        ),

                        trailing:
                        PopupMenuButton<
                            String>(
                          onSelected:
                              (value) {

                            if (value ==
                                "edit") {

                              TextEditingController
                              editTitle =
                              TextEditingController(
                                text:
                                book.title,
                              );

                              TextEditingController
                              editAuthor =
                              TextEditingController(
                                text:
                                book.author,
                              );

                              Get.defaultDialog(
                                title:
                                "Edit Book",

                                content:
                                Column(
                                  children: [

                                    TextField(
                                      controller:
                                      editTitle,
                                      decoration:
                                      const InputDecoration(
                                        hintText:
                                        "Book Name",
                                      ),
                                    ),

                                    const SizedBox(
                                        height:
                                        10),

                                    TextField(
                                      controller:
                                      editAuthor,
                                      decoration:
                                      const InputDecoration(
                                        hintText:
                                        "Author Name",
                                      ),
                                    ),
                                  ],
                                ),

                                textCancel:
                                "Cancel",

                                textConfirm:
                                "Update",

                                onConfirm:
                                    () {

                                  controller
                                      .books[
                                  index]
                                      .title = editTitle
                                      .text;

                                  controller
                                      .books[
                                  index]
                                      .author = editAuthor
                                      .text;

                                  controller
                                      .books
                                      .refresh();

                                  Get.back();
                                },
                              );
                            }

                            if (value ==
                                "delete") {

                              Get.defaultDialog(
                                title:
                                "Delete Book",

                                middleText:
                                "Are you sure you want to delete '${book.title}'?",

                                textCancel:
                                "Cancel",

                                textConfirm:
                                "Delete",

                                onConfirm:
                                    () {

                                  controller
                                      .deleteBook(
                                      index);

                                  Get.back();

                                  Get.snackbar(
                                    "Deleted",
                                    "Book removed successfully",
                                    snackPosition:
                                    SnackPosition.BOTTOM,
                                  );
                                },
                              );
                            }
                          },

                          itemBuilder:
                              (context) => [

                            const PopupMenuItem(
                              value: "edit",
                              child:
                              Text("Edit"),
                            ),

                            const PopupMenuItem(
                              value:
                              "delete",
                              child: Text(
                                  "Delete"),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}