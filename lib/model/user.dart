class User {
  String userName;
  String password;
  String firstName;
  String lastName;
  String role;

  User({required this.userName, required this.password, this.firstName = '', this.lastName = '', required this.role});
}