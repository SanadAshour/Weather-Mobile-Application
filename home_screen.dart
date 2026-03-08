import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  //Map<String, dynamic> data = {};
  double temp = 0.0;
  String text = "";
  String icon = "";
  int isDay = 0;
  String q = "";


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isDay == 1 ? Color(0xff2DAFDD) :Color(0xff134CB2),
      appBar: AppBar(
        backgroundColor: isDay == 1 ? Color(0xff2DAFDD) :Color(0xff134CB2),
        leading: Icon(Icons.menu,size: 24,color: Colors.black,),
        title: Text("Weather App"),
        actions: [
          Icon(Icons.notifications,size: 24,color: Colors.black,),
          SizedBox(width: 12),
          Icon(Icons.shopping_cart,size: 24,color: Colors.black,),
          SizedBox(width: 12),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(),
            TextField(
              onChanged: (search) {
                print(search);
                q = search;
              },
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                filled: true,
                fillColor: isDay == 1 ?
                 Color(0xff248EC3) : 
                Color(0xff08295C),
                labelText: "Search",
                labelStyle: TextStyle(color: Colors.white),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20)
                )
              ),
            ),
            Spacer(),
            Image.network("https:$icon",width: 200,fit: BoxFit.cover),
            Text("$temp",style: TextStyle(color: Colors.white,fontSize: 60),),
            Text(text,style: TextStyle(color: Colors.white,fontSize: 22),),
            Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style:ElevatedButton.styleFrom(backgroundColor: isDay == 1 ?
                 Color(0xff248EC3) : 
                Color(0xff08295C),) ,
                onPressed: (){
                    getWeather();
                  }, 
                child: Text("CHECK WEATHER!",style: TextStyle(fontSize: 20,color: Colors.white),)
              )
            ),
          Spacer()
          ],
        ),
      ),
      
    );
  }

  getWeather() async{
    try {
      String url = 'http://api.weatherapi.com/v1/current.json';
      var response = await Dio().get(url,
      queryParameters: {
      "q": q,
      "key": "37e4984c756c44f5a94122346232008"
      //"lang": "ar"
    },
    
    );  
    icon = response.data['current']['condition']['icon'] ;
    temp = response.data['current']['temp_c'];
    text = response.data['current']['condition']['text'] ;
    isDay = response.data["current"]["is_day"];
    setState(() {
      
    });
    } catch (e) {
      print(e);
    }
  }
}