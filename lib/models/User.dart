class User {
  String id;
  String FirstName;
  String LastName;
  String Email;
  int PhoneNumber;
  bool? isHasCompany;
  User({
    required this.id,
    required this.FirstName,
    required this.LastName,
    required this.Email,
    required this.PhoneNumber,
    this.isHasCompany,
  });
  factory User.fromJson(JsonData) {
    return User(
      id: JsonData["user"]['_id'],
      FirstName: JsonData["user"]['First_Name'],
      LastName: JsonData["user"]['Last_Name'],
      Email: JsonData["user"]['Email'],
      PhoneNumber: JsonData["user"]['PhoneNumber'],
      isHasCompany: JsonData['isHasCompany'] ?? false,
    );
  }
}
