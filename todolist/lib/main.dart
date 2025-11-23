import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final List<String> listTasks = [];
  final myController = TextEditingController();

  void addTaskToList() {
    // print("Завдання '${myController.text}' додано!");
    if (myController.text.isNotEmpty) {
      setState(() {
        listTasks.insert(0, myController.text);
        myController.clear();
      });
    }
  }

  void deleteAllTasks() {
    setState(() {
      listTasks.clear();
    });
  }

  void deleteTask(index) {
    setState(() {
      listTasks.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // theme: ThemeData(primaryColor: Colors.deepOrangeAccent),
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            "Todo App",
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
          ),
        ),
        body: Padding(
          padding: EdgeInsets.all(19.0),
          child: Column(
            children: [
              _inputUser(),
              SizedBox(height: 20.0),
              _list(),
              SizedBox(height: 20.0),
              _btnDelete(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _inputUser() {
    return Container(
      // input + btn "add"
      child: Row(
        children: [
          // input
          Expanded(
            child: TextField(
              controller: myController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Введіть завдання...",
              ),
            ),
          ),
          SizedBox(width: 8),

          // btn "add"
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.purple,
              borderRadius: BorderRadius.circular(10),
            ),
            child: IconButton(
              onPressed: () {
                addTaskToList();
              },
              color: Colors.white,
              iconSize: 35.0,
              icon: Icon(Icons.add),
            ),
          ),
        ],
      ),
    );
  }

  // Widget _list() {
  //   return Expanded(
  //     child: ListView.builder(
  //       // reverse: true,
  //       itemCount: listTasks.length,
  //       itemBuilder: (context, index) {
  //         return Container(
  //           margin: EdgeInsets.all(3),
  //           padding: EdgeInsets.all(2),
  //           decoration: BoxDecoration(color: Colors.grey),
  //           child: ListTile(
  //             title: Text(
  //               listTasks[index],
  //               style: TextStyle(
  //                 fontSize: 18,
  //                 color: Colors.white,
  //                 backgroundColor: Colors.grey,
  //               ),
  //             ),
  //           ),
  //         );
  //         // const SizedBox(5);
  //       },
  //     ),
  //   );
  // }

  Widget _list() {
    return Expanded(
      child: ListView.builder(
        itemCount: listTasks.length,
        itemBuilder: (context, index) {
          // ✅ ВИПРАВЛЕННЯ: Використовуємо ListTile для структури
          return Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  color:
                      Colors.grey[200], // Світліший фон для кращого контрасту
                  borderRadius: BorderRadius.circular(5),
                ),
                margin: const EdgeInsets.symmetric(vertical: 4.0),
                child: ListTile(
                  title: Text(
                    listTasks[index],
                    style: const TextStyle(
                      fontSize: 18,
                      color: Colors.black87, // Чорний текст на світлому фоні
                    ),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.redAccent),
                    onPressed: () => deleteTask(index),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _btnDelete() {
    return Align(
      alignment: Alignment.bottomCenter,

      child: Row(
        children: [
          Text("You have ${listTasks.length} pending tasks"),
          SizedBox(width: 10),
          Container(
            decoration: BoxDecoration(
              color: Colors.purple,
              borderRadius: BorderRadius.circular(5),
            ),
            child: TextButton(
              onPressed: () {
                deleteAllTasks();
              },
              child: Text("Clear All", style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }
}
