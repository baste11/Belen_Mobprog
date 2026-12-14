import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_info.dart';

class NotificationItem {
  final String name;
  final String post;
  final String description;
  final String imageUrl; // asset path, network URL, or '' (= fallback icon)

  const NotificationItem({
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl = '',
  });
}

const List<NotificationItem> notifications = [
  NotificationItem(name: 'Maria Santos', post: 'Beach photos', description: 'Maria shared new photos from Batangas.', imageUrl: 'https://picsum.photos/id/64/100/100'),
  NotificationItem(name: 'John Dela Cruz', post: 'Flutter project', description: 'John finished his mobile app project.', imageUrl: 'https://picsum.photos/id/91/100/100'),
  NotificationItem(name: 'Anna Reyes', post: 'Birthday', description: 'Anna invited you to her birthday party.', imageUrl: 'https://picsum.photos/id/65/100/100'),
  NotificationItem(name: 'Carlo Mendoza', post: 'Study group', description: 'Carlo posted in the study group.', imageUrl: 'assets/images/post_image.png'),
  NotificationItem(name: 'Liza Garcia', post: 'Recipe', description: 'Liza shared her adobo recipe.', imageUrl: 'https://picsum.photos/id/177/100/100'),
  NotificationItem(name: 'Mark Villanueva', post: 'Basketball game', description: 'Mark posted the game schedule.'),
  NotificationItem(name: 'Jessa Ramos', post: 'New profile photo', description: 'Jessa updated her profile picture.', imageUrl: 'https://picsum.photos/id/338/100/100'),
  NotificationItem(name: 'Paolo Aquino', post: 'Road trip', description: 'Paolo shared a road trip album.'),
  NotificationItem(name: 'Kim Bautista', post: 'Music playlist', description: 'Kim shared a new playlist.'),
  NotificationItem(name: 'Rhea Navarro', post: 'Class reminder', description: 'Rhea reminded everyone about the quiz.'),
  NotificationItem(name: 'Dennis Cruz', post: 'Gaming night', description: 'Dennis invited you to a gaming night.'),
  NotificationItem(name: 'Trisha Lim', post: 'Art work', description: 'Trisha posted her latest drawing.'),
  NotificationItem(name: 'Joel Fernandez', post: 'Job update', description: 'Joel shared news about his new job.'),
  NotificationItem(name: 'Nina Castillo', post: 'Pet photos', description: 'Nina posted photos of her puppy.'),
  NotificationItem(name: 'Ryan Soriano', post: 'Workout', description: 'Ryan shared his workout routine.'),
  NotificationItem(name: 'Grace Tan', post: 'Coffee shop', description: 'Grace checked in at a coffee shop.'),
  NotificationItem(name: 'Miguel Torres', post: 'Graduation', description: 'Miguel posted graduation pictures.'),
  NotificationItem(name: 'Alyssa Pascual', post: 'Book review', description: 'Alyssa shared a book review.'),
  NotificationItem(name: 'Vince Domingo', post: 'Concert', description: 'Vince is going to a concert.'),
  NotificationItem(name: 'Camille Flores', post: 'Throwback', description: 'Camille shared a throwback photo.'),
];

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: notifications.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = notifications[index];
          return CustomInformation(
            name: item.name,
            post: 'Posted: ${item.post}',
            description: item.description,
            imageUrl: item.imageUrl,
          );
        },
      ),
    );
  }
}
