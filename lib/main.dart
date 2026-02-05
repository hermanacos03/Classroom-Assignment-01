import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Appa stuffa',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color.fromARGB(255, 159, 238, 162),
      ),
      home: DefaultTabController(
        length: 4,
        child: _TabsNonScrollableDemo(),
      ),
    );
  }
}

class _TabsNonScrollableDemo extends StatefulWidget {
  @override
  __TabsNonScrollableDemoState createState() => __TabsNonScrollableDemoState();
}

class __TabsNonScrollableDemoState extends State<_TabsNonScrollableDemo>
    with SingleTickerProviderStateMixin, RestorationMixin {
  late TabController _tabController;

  final RestorableInt tabIndex = RestorableInt(0);
  final List<Color> tabColors = [
    Colors.red.shade200,
    Colors.blue.shade200,
    Colors.purple.shade200,
    const Color.fromARGB(255, 159, 218, 123),
  ];

  @override
  String get restorationId => 'tab_non_scrollable_demo';

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {
    registerForRestoration(tabIndex, 'tab_index');
    _tabController.index = tabIndex.value;
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      initialIndex: 0,
      length: 4,
      vsync: this,
    );
    _tabController.addListener(() {
      setState(() {
        tabIndex.value = _tabController.index;
      });
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    tabIndex.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
// For the To do task hint: consider defining the widget and name of the tabs here
    final tabs = ['Tabber', 'Taba daba doo', 'richard', 'Tabatha'];

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('here'),
        centerTitle: true,
      ),

      body: TabBarView(
        controller: _tabController,
        children: [
          for (int i = 0; i < tabs.length; i++)
            ColoredBox(
              color: tabColors[i],
              child: Builder(
                builder: (context) {
                  if (i == 0) {
                    // TAB 1: Text + Alert Dialog
                    return Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            'Tabber',
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (ctx) {
                                  return AlertDialog(
                                    title: const Text('get alerted dawg'),
                                    content: const Text(
                                      'roof.',
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () => Navigator.pop(ctx),
                                        child: const Text('Close'),
                                      ),
                                    ],
                                  );
                                },
                              );
                            },
                            child: const Text('Show Alert'),
                          ),
                        ],
                      ),
                    );
                  }

                  if (i == 1) {
                    // TAB 2: Image + Text Inputs
                    return Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: ListView(
                        children: [
                          const Text(
                            'Tab 2: Image + Inputs',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w600,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          Center(
                            child: Image.asset(
                              'lib/pictures/DOGG.jpeg',
                              width: 200,
                              height: 200,
                              fit: BoxFit.cover,
                            ),
                          ),

                          const SizedBox(height: 16),
                          TextField(
                            decoration: InputDecoration(
                              labelText: 'First Input',
                              border: OutlineInputBorder(),
                            ),
                          ),
                          const SizedBox(height: 12),
                          TextField(
                            decoration: InputDecoration(
                              labelText: 'Second Input',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  if (i == 2) {
                    // TAB 3: Button + Snackbar
                    return Center(
                      child: ElevatedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('${tabs[2]}......'),
                            ),
                          );
                        },
                        child: const Text('richard.....'),
                      ),
                    );
                  }

                  // TAB 4: ListView + Cards
                  final items = [
                    {'title': '1'},
                    {'title': '2'},
                    {'title': '3'},
                    {'title': '4'},
                  ];

                  return ListView(
                    padding: const EdgeInsets.all(12),
                    children: [
                      const SizedBox(height: 6),
                      const Center(
                        child: Text(
                          'Tabatha',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      for (final item in items)
                        Card(
                          elevation: 6,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ListTile(
                            title: Text(item['title']!),
                        
                          ),
                        ),
                    ],
                  );
                },
              ),
            ),
        ],
      ),

      bottomNavigationBar: BottomAppBar(
        child: SafeArea(
          child: TabBar(
            controller: _tabController,
            isScrollable: false,
            tabs: [
              for (final tab in tabs) Tab(text: tab),
            ],
          ),
        ),
      ),
    );
  }
}
