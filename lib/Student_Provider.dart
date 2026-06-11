
import 'package:flutter/material.dart';

class Student_Provider extends ChangeNotifier{

  List<String> students=[];

  void addStudent(String name){
    students.add(name);
    notifyListeners();
  }

  void UpdateStudent(int index,String newName) {
    students[index] = newName;
    notifyListeners();
  }

  void deleteStudent(int index) {
    students.removeAt(index);
    notifyListeners();
  }
  }

