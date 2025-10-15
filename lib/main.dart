import 'package:flutter/material.dart';

void main() => runApp(GadgetCatalogApp());

class GadgetCatalogApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tech Gadget Catalog',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: GadgetListScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class GadgetListScreen extends StatelessWidget {
  final List<Map<String, dynamic>> gadgets = [
    {'name': 'Smartphone', 'price': 25000},
    {'name': 'Laptop', 'price': 45000},
    {'name': 'Smartwatch', 'price': 12000},
    {'name': 'Wireless Earbuds', 'price': 8000},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Best-Selling Gadgets')),
      body: ListView(
        children: gadgets.map((gadget) {
          String name = gadget['name'];
          String price = '₱${gadget['price']}';

          return Card(
            margin: EdgeInsets.all(8),
            child: ListTile(
              leading: Icon(Icons.devices),
              title: Text(name),
              subtitle: Text(price),
              trailing: TextButton(
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('You purchased $name!')),
                ),
                child: Text('Buy'),
              ),
              onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('You viewed $name - $price.')),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}



















// import 'package:flutter/material.dart';

// void main(){
//   runApp(GadgetCatalogApp());
// }
// class GadgetCatalogApp extends StatelessWidget{
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Tech Gadget Catalog',
//       theme: ThemeData(
//       primarySwatch: Colors.blue,
//     ),
//    );
//   }
// }
// class GadgetListScreen extends StatelessWidget {
//   final List<Map<String, dynamic>> gadgets = [
//     {'name': 'Smartphone', 'price': 25000},
//     {'name': 'Laptop', 'price': 45000},
//     {'name': 'Smartwatch', 'price': 12000},
//     {'name': 'Wireless Earbbuds', 'price': 8000},
//   ];
//   @override
//   Widget build(BuildContext context){
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Best-Selling Gadgets'),
//       ),
//       body: ListView.builder(
//         itemCount: gadgets.length,
//         itemBuilder: (context, index) {
//           final gadget = gadgets[index];
//           final name = gadget['name'];
//           final price = gadget['price'];
//           final formattedPrice = '₱${price.toStringAsFixed(0)}';

//           return GestureDetector(
//             onTap: (){
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(
//                   content: Text('You viewed $name - $formattedPrice.'),
//                 ),
//               );
//             },
//             child: Card(
//               margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//               child: ListTile(
//                 leading: Icon(Icons.devices),
//                 title: Text(name),
//                 subtitle: Text(formattedPrice),
//                 trailing: TextButton(
//                   child: Text('Buy'),
//                   onPressed: (){
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       SnackBar(
//                         content: Text('You purchased $name!'),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }