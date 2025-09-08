import 'package:flutter/material.dart';


class InstaStory extends StatelessWidget {
  final String name;
  final String image;
  const InstaStory({
    super.key,
    required this.name,
    required this.image
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column( children: [
        CircleAvatar( radius: 45,
          backgroundImage: AssetImage(image),
        ),
        const SizedBox(height: 5),
        Text( name,
          style: const TextStyle(color: Colors.white, fontSize: 12),
        ),
      ],
      ),
    );
  }
}
class InstaPost extends StatelessWidget {
  final String username;
  final String userImage;
  final String postImage;
  const InstaPost({
    super.key,
    required this.username,
    required this.userImage,
    required this.postImage,
  });
  @override Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [ ListTile(
        leading: CircleAvatar(
        backgroundImage: AssetImage(userImage), ),
        title: Text(username, style: const TextStyle(
            fontWeight: FontWeight.bold, color: Colors.white)),
        trailing: const Icon(Icons.more_vert, color: Colors.white), ),
        Image.asset(postImage, fit: BoxFit.cover, width: double.infinity),
        Row( children: const [
          SizedBox(width: 8),
          Icon(Icons.favorite_border, size: 28, color: Colors.white),
          SizedBox(width: 12),
          Icon(Icons.comment_outlined, size: 28, color: Colors.white),
          SizedBox(width: 12),
          Icon(Icons.send, size: 28, color: Colors.white), ], ),
        const SizedBox(height: 12), ], ); } }










