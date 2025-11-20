class Contact {
  String name;
  String _phoneNumber;
  String _email;

  Contact(this.name, String phoneNumber, String email)
      : _phoneNumber = phoneNumber,
        _email = email;

  String get phoneNumber => _phoneNumber;
  set phoneNumber(String value) => _phoneNumber = value;

  String get email => _email;
  set email(String value) => _email = value;

  void displayInfo() {
    print("Nama       : $name");
    print("Telepon    : $_phoneNumber");
    print("Email      : $_email");
  }
}
