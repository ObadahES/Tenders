class Comment {
  Comment(
      {
        required this.id,
        required this.User_id,
      required this.content,
      required this.FirstName,
      required this.LastName});

  final String FirstName;
  final String LastName;
  final String content;
  final String User_id;
  final String id;

  factory Comment.fromJson(jsonData) {
    return Comment(
        id: jsonData["_id"],
        User_id: jsonData["User_id"]["_id"],
        content: jsonData["Content"],
        FirstName: jsonData["User_id"]['First_Name'],
        LastName: jsonData["User_id"]['Last_Name']);
  }
}
