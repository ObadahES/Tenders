import 'package:flutter/material.dart';
import 'package:tenders/constants.dart';

class OffersPage extends StatefulWidget {
  const OffersPage({super.key});
  static String id = "OffersPage";

  @override
  State<OffersPage> createState() => _OffersPageState();
}

class _OffersPageState extends State<OffersPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kThemeColor,
        iconTheme: IconThemeData(
          color: Colors.white,
        ),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true, // للسماح بالتحكم في الارتفاع
              builder: (BuildContext context) {
                return DraggableScrollableSheet(
                  initialChildSize: 0.3, // الحجم الأولي (30% من الشاشة)
                  minChildSize: 0.2, // الحجم الأدنى (20%)
                  maxChildSize: 0.8, // الحجم الأقصى (80%)
                  builder: (BuildContext context,
                      ScrollController scrollController) {
                    return Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(16),
                        ),
                      ),
                      child: ListView(
                        controller: scrollController,
                        children: [
                          ListTile(
                            leading: Icon(Icons.delete),
                            title: Text('Delete'),
                            onTap: () {
                              Navigator.pop(context);
                            },
                          ),
                          ListTile(
                            leading: Icon(Icons.pin_drop),
                            title: Text('Pin this search'),
                            onTap: () {
                              Navigator.pop(context);
                            },
                          ),
                          // يمكن إضافة المزيد من المحتويات هنا
                          ListTile(
                            leading: Icon(Icons.settings),
                            title: Text('Settings'),
                            onTap: () {
                              Navigator.pop(context);
                            },
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            );
          },
          child: Text('Show Draggable Bottom Sheet'),
        ),
      ),
    );
  }
}
