import 'contact.dart';

class PersonalContact extends Contact {
  String relationship;

  PersonalContact(
    String name,
    String phoneNumber,
    String email,
    this.relationship,
  ) : super(name, phoneNumber, email);

  @override
  void displayInfo() {
    print("=== Kontak Pribadi ===");
    super.displayInfo();
    print("Hubungan   : $relationship");
  }
}
