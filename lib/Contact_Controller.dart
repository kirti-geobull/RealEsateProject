import 'package:get/get.dart';
class Contact{
  String ContactName;
  int Mobno;
  String address;

  Contact(
  {
    required this.ContactName,
    required this.Mobno,
    required this.address,
});
}

class ContactController extends GetxController {
  RxList<Contact> contacts = <Contact>[].obs;


  void addContactDetails(String ContactName, int Mobno,String address) {
  contacts.add(
  Contact(
  ContactName: ContactName,
  Mobno: Mobno,
  address: address,
  ),
  );
  }

  void updateContact(int index, String newContact,int newMobno,String newAddress) {
  contacts[index].ContactName = newContact;
  contacts[index].Mobno=newMobno;
  contacts[index].address=newAddress;
  contacts.refresh();
  }

  void deleteContact(int index) {
  contacts.removeAt(index);
  }
  }


