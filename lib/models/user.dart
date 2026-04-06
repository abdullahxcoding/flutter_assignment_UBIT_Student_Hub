class User {
  final String name;
  final String email;
  final String department;
  final String gender;
  final bool isVerified;

  User({
    required this.name,
    required this.email,
    required this.department,
    required this.gender,
    this.isVerified = false,
  });
}