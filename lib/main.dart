/*import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home:HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,  ///no of tabs
      child: Scaffold(
        appBar: AppBar(
          title: Text("Home"),
          bottom: TabBar(
            indicatorColor: Colors.blueAccent,
              indicatorSize: TabBarIndicatorSize.tab,///label bhi le sakte he
              tabs: [
                Tab(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Icon(Icons.message_outlined),
                      Text("Chats")
                    ],
                  ),
                ),
                Tab(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text("Status")
                    ],
                  ),
                ),
                Tab(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text("calls")
                    ],
                  ),
                ),

              ]
          ),
        ),
        body: TabBarView(
            children:[
              Container(
                width: double.infinity,
                height: double.infinity,
                color: Colors.blue.shade100,
                child: Center(
                  child: Text("Chats"),
                ),
              ),

              Container(
                width: double.infinity,
                height: double.infinity,
                color: Colors.blue.shade100,
                child: Center(
                  child: Text("Status"),
                ),
              ),

              Container(
                width: double.infinity,
                height: double.infinity,
                color: Colors.blue.shade100,
                child: Center(
                  child: Text("Calls"),
                ),
              ),



            ]
        ),
      ),
    );
  }
}

*/

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home:HomePage(),
    );
  }
}

class HomePage extends StatefulWidget{
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>with SingleTickerProviderStateMixin {
  TabController? mController;

 @override
  void initState() {
    mController = TabController(length: 3, vsync: this);
    mController!.index = 1;

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
        bottom: TabBar(
          controller: mController!,
            indicatorColor: Colors.blueAccent,
            indicatorSize: TabBarIndicatorSize.tab,///label bhi le sakte he
            tabs: [
              Tab(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Icon(Icons.message_outlined),
                    Text("Chats")
                  ],
                ),
              ),
              Tab(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text("Status")
                  ],
                ),
              ),
              Tab(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text("calls")
                  ],
                ),
              ),

            ]
        ),
      ),
      body: TabBarView(
        controller: mController,
          children:[
            Container(
              width: double.infinity,
              height: double.infinity,
              color: Colors.blue.shade100,
              child: Center(
                child: Text("Chats"),
              ),
            ),

            Container(
              width: double.infinity,
              height: double.infinity,
              color: Colors.lime.shade100,
              child: Center(
                child: Text("Status"),
              ),
            ),


            Container(
              width: double.infinity,
              height: double.infinity,
              color: Colors.orangeAccent.shade100,
              child: Center(
                child: Text("Calls"),
              ),
            ),



          ]
      ),
    );
  }
}
