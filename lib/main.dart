
import 'package:flutter/material.dart';
import 'components.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
/*Future<void>*/void main(){ /*async{*/
 /* await SentryFlutter.init(
      (option){
        options.dsn='';
        options.tracesSampleRate=1.0;
        appRunner:()=>*/runApp(const MyInstagramApp());

}


       /* );
      }*/


class MyInstagramApp extends StatelessWidget {
  const MyInstagramApp({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: InstaHome(),
    );
  }
}
class InstaHome extends StatelessWidget {
  const InstaHome({super.key});
  @override
  Widget build(BuildContext context) {
   // try {
      return Scaffold(
        //////////////////////////////////
        appBar: AppBar(
          backgroundColor: Colors.black,
          // elevation: 0,
          title: const Text(
            "Instagram",
            style: TextStyle(
              color: Colors.white, fontWeight: FontWeight.bold,
            ),
          ),
    actions: const [
    Icon(Icons.favorite_border, color: Colors.white, size: 28),
    SizedBox(width: 16),
    Icon(Icons.send, color: Colors.white, size: 28),
    SizedBox(width: 12), ], ),
  //}
     //   ),
        ///////////////////////////////
        backgroundColor: Colors.black,
        //appBar: const InstaAppBar(),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children:  [
                    InstaStory(
                        name: "ghandora_18", image: "assets/images/story1.jpg"),
                    InstaStory(
                        name: "lo_lo29", image: "assets/images/story2.jpg"),
                    InstaStory(
                        name: "dh_u28", image: "assets/images/story3.jpg"),
                    InstaStory(
                        name: "saraa", image: "assets/images/story4.jpg"),
                  ],
                ),
              ),
               SizedBox(height: 10),
              //////////////////////////
               InstaPost(
                username: "ghadeer",
                userImage: "assets/images/story1.jpg",
                postImage: "assets/images/post1.jpg",),
               InstaPost(
                username: "layan",
                userImage: "assets/images/story2.jpg",
                postImage: "assets/images/post2.jpg",),
               InstaPost(
                username: "dohaa",
                userImage: "assets/images/story3.jpg",
                postImage: "assets/images/post3.jpg",),
            ],
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.black,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home, size: 28),
              label: "",
            ),


            BottomNavigationBarItem(icon: Icon(Icons.search, size: 28),
              label: "",
            ),


            BottomNavigationBarItem(icon: Icon(Icons.video_library, size: 28),
              label: "",
            ),


            BottomNavigationBarItem(icon: Icon(Icons.shopping_bag, size: 28),
              label: "",
            ),
          ],
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white,

        ),
      );
    }
  }