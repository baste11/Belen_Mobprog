import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/post_card.dart';

class Post {
  final String userName;
  final String date;
  final String postContent;
  final String imageUrl; // '' = no image
  final String profileImageUrl; // '' = fallback avatar
  final int likes;
  final int comments;
  final int shares;

  const Post({
    required this.userName,
    required this.date,
    required this.postContent,
    this.imageUrl = '',
    this.profileImageUrl = '',
    this.likes = 0,
    this.comments = 0,
    this.shares = 0,
  });
}

const List<Post> posts = [
  // Post 1: YOUR post (name comes from constants.dart). Change the text.
  Post(
    userName: userName,
    date: 'December 11, 2026',
    postContent: 'Goodmorning everyone! Have a great day ahead!',
    profileImageUrl: profileImage,
    likes: 4999,
    comments: 8,
    shares: 3,
  ),
  
  Post(
    userName: "Tiffany Lupena",
    date: 'December 10, 2026',
    postContent: "Cute mo seb! <333",
    profileImageUrl: 'https://scontent.fmnl17-5.fna.fbcdn.net/v/t39.30808-6/829196303_27871376619206645_7084420960806940243_n.jpg?stp=dst-jpg_tt6&cstp=mx1536x2048&ctp=s1536x2048&_nc_cat=103&_nc_map=urlgen_bucketless&ccb=1-7&_nc_sid=f727a1&_nc_eui2=AeHdszHM4EAflHb3ImcHv2a42PzL8XO4J43Y_Mvxc7gnjZw3fYNQts4yv2hQer1xJ0L6HIZTrd3WZifbalnJSryX&_nc_ohc=Naeh-8GkSnMQ7kNvwEtt6Mv&_nc_oc=Adoqc4BCgeGSQD0yNJU0lRxA87RWtkzpImmDVrFfrfLgogvLzSqhzhplUfwcfGgUE4A&_nc_zt=23&_nc_ht=scontent.fmnl17-5.fna&_nc_gid=g13xVUzj_kh2OU9RMrgOhw&_nc_ss=7b3a8&oh=00_AQU_2tLS5Xp0x0xn4nuQqzstYN1mCu2Egrhu2r7pFCVceQ&oe=6B21E54A',
    likes: 30,
    comments: 5,
    shares: 1,
  ),
  Post(
    userName: 'Abdul jamar salsalani',
    date: 'December 9, 2026',
    postContent: 'Beautiful day in Quezon City! Anyone up for coffee later?',
    imageUrl: 'https://picsum.photos/id/237/600/400', 
    profileImageUrl: 'https://picsum.photos/id/64/100/100',
    likes: 24,
    comments: 5,
    shares: 2,
  ),
  Post(
    userName: 'John Dela Cruz',
    date: 'December 8, 2026',
    postContent: 'Just finished my Flutter project. Hot reload is magic!',
    likes: 58,
    comments: 12,
    shares: 4,
  ),
  Post(
    userName: 'Anna Reyes',
    date: 'December 7, 2026',
    postContent: "Throwback to our last trip. Can't wait for the next one!",
    imageUrl: 'assets/images/friend.png',
    profileImageUrl: 'https://picsum.photos/id/65/100/100',
    likes: 102,
    comments: 20,
    shares: 9,
  ),
  Post(
    userName: 'Carlo Mendoza',
    date: 'December 6, 2026',
    postContent: 'Group study at the library tonight. Who is joining?',
    likes: 17,
    comments: 6,
    shares: 0,
  ),
  Post(
    userName: 'Liza Garcia',
    date: 'December 5, 2026',
    postContent: 'Tried a new siopao recipe today. It turned out great!',
    imageUrl: 'assets/images/Siopao.png',
    profileImageUrl: 'https://picsum.photos/id/177/100/100',
    likes: 76,
    comments: 14,
    shares: 5,
  ),
  Post(
    userName: 'Mark Villanueva',
    date: 'December 4, 2026',
    postContent: 'Basketball practice on Saturday morning. Bring water!',
    profileImageUrl: 'assets/images/monkey.png', 
    likes: 12,
    comments: 3,
    shares: 1,
  ),
  Post(
    userName: 'Jessa Ramos',
    date: 'December 3, 2026',
    postContent: 'Finally finished all my requirements for this semester.',
    profileImageUrl: 'https://picsum.photos/id/338/100/100',
    likes: 88,
    comments: 19,
    shares: 6,
  ),
  Post(
    userName: 'Paolo Aquino',
    date: 'December 2, 2026',
    postContent: 'Sunset at the bay was unreal today.',
     profileImageUrl: 'assets/images/dog.png',
    imageUrl: 'assets/images/sunset.png',
    likes: 130,
    comments: 22,
    shares: 11,
  ),
];

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return PostCard(
          userName: post.userName,
          date: post.date,
          postContent: post.postContent,
          imageUrl: post.imageUrl,
          profileImageUrl: post.profileImageUrl,
          numOfLikes: post.likes,
          numOfComments: post.comments,
          numOfShares: post.shares,
        );
      },
    );
  }
}