import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Adaptive Layout',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Adaptive Layout'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  Widget _buildDrawer() {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final responsiveHeader = _getResponsiveFontSize(screenWidth, 16);
    return SizedBox(
      width: 200,
      child: Drawer(
        shadowColor: Colors.black,
        elevation: 16.0, 
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Container(
              height: 80,
              decoration: BoxDecoration(
                color: Colors.transparent,
                border: Border(
                  bottom: BorderSide(
                    color: Colors.grey,
                    width: 1.0,
                  ),
                ),
              ),
              child: Center(
                child: Text(
                  'Navigation',
                  style: TextStyle(
                    color: Colors.black, 
                    fontSize: _getResponsiveFontSize(screenWidth, 16),
                  ),
                ),
              )
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Home'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Settings'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text('About'),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }

  double _getResponsivePadding(double screenWidth) {
    if (screenWidth < 600) {
      return 16.0;
    } else if (screenWidth < 1000) {
      return 24.0;
    } else {
      return 32.0;
    }
  }

  double _getListResponsivePadding(double screenWidth) {
    if (screenWidth < 600) {
      return 8.0;
    } else if (screenWidth < 1000) {
      return 12.0;
    } else {
      return 16.0;
    }
  }

  double _getListResponsiveMargin(double screenWidth) {
    if (screenWidth < 600) {
      return 8.0;
    } else if (screenWidth < 1000) {
      return 10.0;
    } else {
      return 12.0;
    }
  }
  double _getResponsiveFontSize(double screenWidth, double baseSize) {
    if (screenWidth < 600) {
      return baseSize;
    } else if (screenWidth < 1000) {
      return baseSize * 1.2;
    } else {
      return baseSize * 1.6;
    }
  }

  double _getResponsiveIconSize(double screenWidth, double screenHeight) {
    // Calculate based on both width and height for better responsiveness
    double baseSize = screenWidth < screenHeight ? screenWidth : screenHeight;
    
    if (screenWidth < 600) {
      return baseSize * 0.08;  // 8% of smaller dimension on mobile
    } else if (screenWidth < 1000) {
      return baseSize * 0.10;  // 10% on tablet
    } else {
      return baseSize * 0.12;  // 12% on desktop
    }
  }

  double _getResponsiveSizedBoxHeight(double screenWidth) {
    if (screenWidth < 600) {
      return 6.0;
    } else if (screenWidth < 1000) {
      return 12.0;
    } else {
      return 16.0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isWideScreen = screenWidth > 500;
    final responsivePadding = _getResponsivePadding(screenWidth);
    final listResponsivePadding = _getListResponsivePadding(screenWidth);
    final iconSize = _getResponsiveIconSize(screenWidth, screenHeight);
    final responsiveSizedBoxHeight = _getResponsiveSizedBoxHeight(screenWidth);
    
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(widget.title),
        automaticallyImplyLeading: !isWideScreen,
      ),
      drawer: isWideScreen ? null : _buildDrawer(),
      body: Row(
        children: [
          if (isWideScreen) _buildDrawer(),
          Expanded(
            child: Column(
              children: [
                Flexible(
                  flex: 1,
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(responsivePadding),
                    color: Colors.blue,
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          FlutterLogo(size: iconSize),
                          SizedBox(width: responsiveSizedBoxHeight),
                          Text(
                            'Header Content',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: _getResponsiveFontSize(screenWidth, 24),
                              fontWeight: FontWeight.bold,
                            ),
                          ) 
                        ],
                      )
                    ),
                  ),
                ),
                Flexible(
                  flex: 4,
                  child: Container(
                    width: double.infinity,
                    //color: Colors.green,
                    child: ListView.builder(
                      padding: EdgeInsets.all(responsivePadding),
                      itemCount: 3,
                      itemBuilder: (context, index) {
                        return Container(
                          margin: EdgeInsets.only(bottom: listResponsivePadding),
                          padding: EdgeInsets.all(listResponsivePadding),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 4,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              SizedBox(width: 0),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'List Item ${index + 1}',
                                      style: TextStyle(
                                        fontSize: _getResponsiveFontSize(screenWidth, 14),
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      'This is a description for item ${index + 1}',
                                      style: TextStyle(
                                        fontSize: _getResponsiveFontSize(screenWidth, 14),
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                )
              ],
            )
          )
        ],
      ),
    );
  }
}