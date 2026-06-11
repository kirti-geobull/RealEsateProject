import 'package:get/get.dart';

class Book {
  String title;
  String author;
  String type;
  ColorType color;

  Book({
    required this.title,
    required this.author,
    required this.type,
    required this.color,
  });
}

enum ColorType {
  blue,
  green,
  orange,
  purple,
}

class BookController extends GetxController {
  RxList<Book> books = <Book>[].obs;

  void addBook(String title, String author,String type) {
    books.add(
      Book(
        title: title,
        author: author,
        type: type,
        color: ColorType.values[
        books.length % ColorType.values.length],
      ),
    );
  }

  void updateBook(int index, String newTitle) {
    books[index].title = newTitle;
    books.refresh();
  }

  void deleteBook(int index) {
    books.removeAt(index);
  }
}