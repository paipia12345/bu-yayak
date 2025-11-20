import 'contact.dart';

class BusinessContact extends Contact {
  String company;
  String jobTitle;

  BusinessContact(
    String name,
    String phoneNumber,
    String email,
    this.company,
    this.jobTitle,
  ) : super(name, phoneNumber, email);

  @override
  void displayInfo() {
    print("=== Kontak Bisnis ===");
    super.displayInfo();
    print("Perusahaan : $company");
    print("Jabatan    : $jobTitle");
  }
}
