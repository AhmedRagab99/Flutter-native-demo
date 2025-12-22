// Example object to send/receive
import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_module_test/handlers/SpeechRecognizerHelper.dart';
// import 'package:vendor_bridge/vendor_bridge.dart';

import './RechargeOptions.dart';
import './ProductItems.dart';
import './Searchbar.dart';
import './ProductServices.dart';

void main() {
  runApp(const VodafoneApp());
}

class VodafoneApp extends StatelessWidget {
  const VodafoneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vodafone Search',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFFE60000),
        scaffoldBackgroundColor: Colors.white,
        useMaterial3: true,
      ),
      home: const SearchScreen(),
    );
  }
}

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();
  late TabController _tabController;
  String _searchQuery = '';
  File? _selectedImage;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _searchController.addListener(() {
      setState(() {
        SpeechRecognizerHelper.stop();

        _searchQuery = _searchController.text;
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Search',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.close, color: Colors.black),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
      body: Column(
        children: [
          Column(
            children: [
              buildSearchBar(
                searchController: _searchController,
                searchQuery: _searchQuery,
                context: context,
                onImagePicked: (File image) {
                  setState(() {
                    _selectedImage = image;
                  });
                },
              ),
              if (_selectedImage != null)
                Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.file(
                          _selectedImage!,
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          'Image selected from gallery',
                          style: const TextStyle(fontSize: 16),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.grey),
                        onPressed: () {
                          setState(() {
                            _selectedImage = null;
                          });
                        },
                      ),
                    ],
                  ),
                ),
            ],
          ),
          _buildTabBar(),
          Expanded(
            child: TabBarView(
              controller: _tabController,

              // dragStartBehavior: DragStartBehavior.down,
              children: [_buildProductServicesTab(), _buildEShopTab()],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
      ),
      child: TabBar(
        controller: _tabController,

        labelColor: Colors.black,
        unselectedLabelColor: Colors.grey,
        labelStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        indicatorColor: const Color(0xFFE60000),
        indicatorWeight: 3,
        tabs: const [
          Tab(text: 'Product & Services'),
          Tab(text: 'E-shop'),
        ],
      ),
    );
  }

  Widget _buildProductServicesTab() {
    if (_searchQuery.isEmpty) {
      return buildDefaultProductServices(context, _searchController);
    } else if (_searchQuery.toLowerCase() == 'recharge') {
      return buildRechargeResults();
    }
    return buildDefaultProductServices(context, _searchController);
  }

  Widget _buildEShopTab() {
    if (_searchQuery.isEmpty) {
      return const Center(child: Text('Search for products in E-shop'));
    } else if (_searchQuery.toLowerCase() == 'iphone') {
      return buildShopResults();
    }
    return const Center(child: Text('No results found'));
  }
}

// class ExampleData {
//   final String name;
//   final int value;

//   ExampleData({required this.name, required this.value});

//   Map<String, dynamic> toMap() => {'name': name, 'value': value};

//   factory ExampleData.fromMap(Map<dynamic, dynamic> map) =>
//       ExampleData(name: map['name'] as String, value: map['value'] as int);
// }

// // Send object to native and get response
// Future<ExampleData?> sendObjectToNative(ExampleData data) async {
//   try {
//     final result = await _nativeChannel.invokeMethod(
//       'sendObject',
//       data.toMap(),
//     );
//     if (result is Map) {
//       return ExampleData.fromMap(result);
//     }
//   } catch (e) {
//     debugPrint('Error sending object to native: $e');
//   }
//   return null;
// }

// // Receive object from native
// Future<ExampleData?> receiveObjectFromNative() async {
//   try {
//     final result = await _nativeChannel.invokeMethod('receiveObject');
//     if (result is Map) {
//       return ExampleData.fromMap(result);
//     }
//   } catch (e) {
//     debugPrint('Error receiving object from native: $e');
//   }
//   return null;
// }

// // Define the method channel for native communication
// const MethodChannel _nativeChannel = MethodChannel(
//   'com.example.flutter_module_templates/native',
// );

// void main() => runApp(const MyApp());

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Flutter Demo',
//       theme: ThemeData(
//         // This is the theme of your application.
//         //
//         // Try running your application with "flutter run". You'll see the
//         // application has a blue toolbar. Then, without quitting the app, try
//         // changing the primarySwatch below to Colors.green and then invoke
//         // "hot reload" (press "r" in the console where you ran "flutter run",
//         // or press Run > Flutter Hot Reload in a Flutter IDE). Notice that the
//         // counter didn't reset back to zero; the application is not restarted.
//         primarySwatch: Colors.blue,
//       ),
//       home: const MyHomePage(title: 'Flutter Demo Home Page'),
//     );
//   }
// }

// class MyHomePage extends StatefulWidget {
//   const MyHomePage({super.key, required this.title});

//   // This widget is the home page of your application. It is stateful, meaning
//   // that it has a State object (defined below) that contains fields that affect
//   // how it looks.

//   // This class is the configuration for the state. It holds the values (in this
//   // case the title) provided by the parent (in this case the App widget) and
//   // used by the build method of the State. Fields in a Widget subclass are
//   // always marked "final".

//   final String title;

//   @override
//   State<MyHomePage> createState() => _MyHomePageState();
// }

// class _MyHomePageState extends State<MyHomePage> {
//   ExampleData _dataToSend = ExampleData(name: 'Flutter', value: 42);
//   int _counter = 0;
//   ExampleData? _nativeData;
//   String _nativeName = 'iOS Native';
//   int _nativeValue = -1;

//   @override
//   void initState() {
//     super.initState();
//     _getNativeData();
//     _setupNativeListener();
//   }

//   void _setupNativeListener() {
//     _nativeChannel.setMethodCallHandler((call) async {
//       if (call.method == 'updateFromNative') {
//         final args = call.arguments as Map?;
//         if (args != null && args['name'] != null && args['value'] != null) {
//           setState(() {
//             _nativeName = args['name'] as String;
//             _nativeValue = args['value'] as int;
//           });
//         }
//       }
//       return null;
//     });
//   }

//   Future<void> _sendDataToNative() async {
//     final response = await sendObjectToNative(_dataToSend);
//     if (response != null) {
//       setState(() {
//         _nativeData = response;
//       });
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(
//             'Data sent to native! Name: ${response.name}, Value: ${response.value}',
//           ),
//         ),
//       );
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Failed to send data to native!')),
//       );
//     }
//   }

//   void _incrementCounter() {
//     setState(() {
//       _counter++;
//       _dataToSend = ExampleData(name: 'Flutter', value: _counter);
//     });
//   }

//   Future<void> _getNativeData() async {
//     final data = await receiveObjectFromNative();
//     setState(() {
//       _nativeData = data;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text(widget.title)),
//       body: Center(
//         child: SingleChildScrollView(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               const Text('You have pushed the button this many timesssss:'),
//               Text(
//                 '$_counter',
//                 style: Theme.of(context).textTheme.headlineMedium,
//               ),
//               const SizedBox(height: 32),
//               ElevatedButton(
//                 onPressed: _getNativeData,
//                 child: const Text('Get Data from Native'),
//               ),
//               const SizedBox(height: 16),
//               ElevatedButton(
//                 onPressed: _sendDataToNative,
//                 child: const Text('Send Data to Native'),
//               ),
//               const SizedBox(height: 16),
//               if (_nativeData != null) ...[
//                 const Text('Native Data:'),
//                 Text('Name: ${_nativeData!.name}'),
//                 Text('Value: ${_nativeData!.value}'),
//               ],
//               const SizedBox(height: 32),
//               const Divider(),
//               const Text('Live Data from Native (via updateFromNative):'),
//               Text('Name: $_nativeName'),
//               Text('Value: $_nativeValue'),
//             ],
//           ),
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: _incrementCounter,
//         tooltip: 'Increment',
//         child: const Icon(Icons.add),
//       ),
//     );
//   }
// }
