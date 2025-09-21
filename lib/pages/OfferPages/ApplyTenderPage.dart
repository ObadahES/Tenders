// import 'package:flutter/material.dart';
// import 'package:tenders/models/Tender.dart';
// import 'package:tenders/pages/OfferPages/FinancialEnvelopePage.dart';
// import 'package:tenders/pages/OfferPages/TechnicalEnvelopePage.dart';

// class ApplyTenderPage extends StatelessWidget {
//   static String id = "envelope_selection";

//   const ApplyTenderPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     Tender tender = ModalRoute.of(context)!.settings.arguments as Tender;
//     return Scaffold(
//       appBar: AppBar(title: const Text("Give your offer")),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Text(
//               "Select the envelope type",
//               style: TextStyle(fontSize: 20),
//             ),
//             const SizedBox(height: 30),
//             GestureDetector(
//               onTap: () => Navigator.pushNamed(
//                 context,
//                 FinancialEnvelopePage.id,
//                 arguments: tender,
//               ),
//               child: Container(
//                 width: 200,
//                 height: 120,
//                 decoration: BoxDecoration(
//                   color: Colors.green[200],
//                   borderRadius: BorderRadius.circular(16),
//                 ),
//                 child: const Center(
//                   child: Text("Financial", style: TextStyle(fontSize: 18)),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 20),
//             GestureDetector(
//               onTap: () => Navigator.pushNamed(
//                 context,
//                 TechnicalEnvelopePage.id,
//                 arguments: tender,
//               ),
//               child: Container(
//                 width: 200,
//                 height: 120,
//                 decoration: BoxDecoration(
//                   color: Colors.blue[200],
//                   borderRadius: BorderRadius.circular(16),
//                 ),
//                 child: const Center(
//                   child: Text("Technical", style: TextStyle(fontSize: 18)),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
