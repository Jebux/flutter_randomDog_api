import 'package:flutter/material.dart';
import 'package:flutter_api/models/randomdog_model.dart';
import 'package:flutter_api/services/randomdog_services.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});
  

  @override
  State<MyHomePage> createState()=> _MyHomePageState();


}

class _MyHomePageState extends State<MyHomePage>{
  RandomDogModel? randomDogModel;

  @override
  void initState(){
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final data = await RandomdogService().getRandomDog();
    setState(() {
      randomDogModel = data;
    });
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("RandomDog"),
      ),
      body: Center(
        child: randomDogModel == null
        ? const CircularProgressIndicator()
        : Column(children: [
          CircleAvatar(
            backgroundImage: NetworkImage(randomDogModel!.message),
            radius: 150
          ),
          TextButton(onPressed: _loadData, child: Text("refresh"))
        ],),),
    );
  }

}
