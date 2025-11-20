import '../models/contact.dart';

class ContactManager {
  List<Contact> contacts = [];

  void addContact(Contact contact) {
    contacts.add(contact);
    print("Kontak berhasil ditambahkan.");
  }

  void listContacts() {
    if (contacts.isEmpty) {
      print("Tidak ada kontak.");
      return;
    }

    for (var c in contacts) {
      c.displayInfo();
      print("-----------------------------");
    }
  }

  Contact? searchContact(String name) {
    try {
      return contacts.firstWhere(
          (c) => c.name.toLowerCase() == name.toLowerCase());
    } catch (e) {
      return null;
    }
  }

  void removeContact(String name) {
    final contact = searchContact(name);
    if (contact != null) {
      contacts.remove(contact);
      print("Kontak dihapus.");
    } else {
      print("Kontak tidak ditemukan.");
    }
  }

  void editContact(String name, String newPhone, String newEmail) {
    final contact = searchContact(name);
    if (contact != null) {
      contact.phoneNumber = newPhone;
      contact.email = newEmail;
      print("Kontak berhasil diperbarui.");
    } else {
      print("Kontak tidak ditemukan.");
    }
  }
}
