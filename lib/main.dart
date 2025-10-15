import 'package:flutter/material.dart';

void main() {
  runApp(MyApp()); // ✅ Removed const here
}

class MyApp extends StatelessWidget {
  // wala nay super.key diri
  MyApp();

  final List<Map<String, String>> destinations= [ 
  {'place': 'Paris', 'country': 'France'},
  {'place': 'Tokyo', 'country': 'Japan'},
  {'place': 'New York', 'country': 'USA'},
  {'place': 'Sydney', 'country': 'Australia'},
];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Travel Destinations Guide')),
        body: ListView.builder(
          itemCount: destinations.length,
          itemBuilder: (context, index) {
            final destination = destinations[index];
            return Card(
              margin: const EdgeInsets.all(8.0),
              child: ListTile(
                leading: const Icon(Icons.location_on),
                title: Text(destinations[index]['place']!),
                subtitle: Text('country: ${destinations[index]['country']}'),
                trailing: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    
                    SnackBar(
                      content: Text('Viewing details for ${destinations[index]['place']} in ${destinations[index]['country']}!'),
                    ),   
                  );
                },
                child: const Text('View Details'),
                
              ),
              onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    
                    SnackBar(
                      content: Text('You selected ${destinations[index]['place']} in ${destinations[index]['country']}!'),
                    ),   
                  );
                },
              )
            );
          },
        ),
      ),
    );
  }
}