import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class PostScreen extends StatefulWidget {
  const PostScreen({super.key});

  @override
  State<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> {
  List posts= [];
  bool loading = true;


  @override
  void initState() {
    getPosts();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: loading ?Center(
        child: CircularProgressIndicator(),) : 
        ListView.builder(
          itemCount: posts.length,
          itemBuilder: (context, index) {
            var post = posts[index];
            return Container(
              margin: EdgeInsets.all(8),
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all()
              ),
              child: Column(
                children: [
                  Text("${post["title"]}",style: TextStyle(fontWeight: FontWeight.bold),),
                  Text("${post["body"]}",maxLines: 3,),
                  Row(
                    children: [
                      Icon(Icons.visibility),
                      SizedBox(width: 4,),
                      Text("${post["views"]}"),
                      Spacer(),
                      Text("${post["reactions"]["likes"]}"),
                      SizedBox(width: 4,),
                      Icon(Icons.thumb_up,color: Colors.blue,),
                      SizedBox(width: 4,),
                      Text("${post["reactions"]["dislikes"]}"),
                      SizedBox(width: 4,),
                      Icon(Icons.thumb_down,color: Colors.red,)
                    ],
                  )
                ],
              ),
            );
          },
        )
    );
  }

getPosts  () async {
  loading = true;
  String url = "https://dummyjson.com/posts";
  var response = await Dio().get(url);
  posts = response.data["posts"];
  loading = false;
  setState(() {
    
  });
}
}