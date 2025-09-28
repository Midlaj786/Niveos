import 'package:flick_find/provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Loginpage extends StatelessWidget {
  const Loginpage({super.key});

  @override
  Widget build(BuildContext context) {
    final counter = Provider.of<counterProvider>(context);
    return Scaffold(
        appBar: AppBar(
          actions: [Icon(Icons.network_wifi_1_bar_rounded)],
          leading: Icon(Icons.phone),
          centerTitle: true,
          title: Text(
            "Login Page",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        body: SafeArea(
            child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              SizedBox(
                height: 100,
              ),
              Center(
                  child: Text(
                "Welcome to Flick Find",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              )),
              TextFormField(
                decoration: InputDecoration(
                    labelText: "Name",
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)))),
              ),
              SizedBox(
                height: 10,
              ),
              Text('count: ${counter.count}'),
            ],
          ),
        )),
        floatingActionButton: FloatingActionButton(
          onPressed: counter.increment,
          child: Icon(Icons.add),
        ));
  }
}
