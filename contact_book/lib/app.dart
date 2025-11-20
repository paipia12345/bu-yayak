import 'utils/input_helper.dart';
import 'utils/display_helper.dart';
import 'managers/contact_manager.dart';
import 'models/personal_contact.dart';
import 'models/business_contact.dart';

class App {
  final ContactManager manager = ContactManager();

  void run() {
    while (true) {
      showMenu();
      final choice = readInput("Pilih menu: ");

      switch (choice) {
        case "1":
          _addContact();
          break;
        case "2":
          manager.listContacts();
          break;
        case "3":
          _searchContact();
          break;
        case "4":
          _editContact();
          break;
        case "5":
          _removeContact();
          break;
        case "6":
          print("Keluar aplikasi...");
          return;
        default:
          print("Pilihan tidak valid.");
      }
    }
  }

  void _addContact() {
    print("=== Tambah Kontak ===");
    final type = readInput("Tipe (1=Pribadi, 2=Bisnis): ");
    final name = readInput("Nama: ");
    final phone = readInput("Nomor telepon: ");
    final email = readInput("Email: ");

    if (type == "1") {
      final relation = readInput("Hubungan: ");
      manager.addContact(PersonalContact(name, phone, email, relation));
    } else if (type == "2") {
      final company = readInput("Perusahaan: ");
      final job = readInput("Jabatan: ");
      manager.addContact(BusinessContact(name, phone, email, company, job));
    } else {
      print("Tipe tidak dikenal.");
    }
  }

  void _searchContact() {
    final name = readInput("Masukkan nama: ");
    final contact = manager.searchContact(name);

    if (contact == null) {
      print("Kontak tidak ditemukan.");
    } else {
      contact.displayInfo();
    }
  }

  void _editContact() {
    final name = readInput("Nama kontak yang akan diedit: ");

    final newPhone = readInput("Nomor telepon baru: ");
    final newEmail = readInput("Email baru: ");

    manager.editContact(name, newPhone, newEmail);
  }

  void _removeContact() {
    final name = readInput("Nama kontak yang akan dihapus: ");
    manager.removeContact(name);
  }
}
