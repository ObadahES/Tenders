class Ad {
  final String id;
  final String title;
  final String authority;
  final String category;
  // final DateTime startDate;
  final String publishDate;
  final String announcementDate;
  final String price;
  final String status;
  final String? details;
  final String? userFirstName;
  final String? userLastName;

  Ad({
    required this.id,
    required this.title,
    required this.authority,
    required this.category,
    // required this.startDate,
    required this.publishDate,
    required this.announcementDate,
    required this.price,
    required this.status,
    required this.details,
    this.userFirstName,
    this.userLastName,
  });

  factory Ad.fromJson(Map<String, dynamic> jsonData) {
    return Ad(
      id: jsonData["_id"],
      title: jsonData["title"] ?? "UnKnown",
      authority: jsonData["authority"] ?? "UnKnown",
      category: jsonData["category"] ?? "Unclassified",
      // startDate: DateTime.parse(jsonData["Start_Time"]),
      publishDate: jsonData["publishDate"],
      announcementDate: jsonData["announcementDate"],
      // publishDate: DateTime.parse(
      //   jsonData["Publish_Date"] ?? jsonData["Start_Time"],
      // ),
      // announcementDate: DateTime.parse(
      //   jsonData["Announce_Date"] ?? jsonData["Start_Time"],
      // ),
      price: jsonData["price"]?.toString() ?? "غير محدد",
      details: jsonData["details"]?.toString() ?? "No Description",
      status: jsonData["status"] ?? "Soon",
      // userFirstName: jsonData['User_id']?["First_Name"],
      // userLastName: jsonData['User_id']?["Last_Name"],
    );
  }
}
