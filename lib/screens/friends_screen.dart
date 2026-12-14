import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/app_image.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/custom_text.dart';

class Friend {
  final String name;
  final int mutual;
  final String imageUrl; // asset path, network URL, or '' (= fallback icon)

  const Friend({
    required this.name,
    required this.mutual,
    this.imageUrl = '',
  });
}

const List<Friend> _initialRequests = [
  Friend(name: 'Sofia Lopez', mutual: 12, imageUrl: 'https://picsum.photos/id/64/100/100'),
  Friend(name: 'Daniel Cruz', mutual: 5, imageUrl: 'https://picsum.photos/id/91/100/100'),
  Friend(name: 'Bea Alcantara', mutual: 8),
];

const List<Friend> _initialFriends = [
  Friend(name: 'Maria Santos', mutual: 21, imageUrl: 'https://picsum.photos/id/65/100/100'),
  Friend(name: 'John Dela Cruz', mutual: 15, imageUrl: 'https://picsum.photos/id/177/100/100'),
  Friend(name: 'Anna Reyes', mutual: 30, imageUrl: 'https://picsum.photos/id/338/100/100'),
  Friend(name: 'Carlo Mendoza', mutual: 9),
  Friend(name: 'Liza Garcia', mutual: 18),
  Friend(name: 'Mark Villanueva', mutual: 7),
  Friend(name: 'Jessa Ramos', mutual: 26),
  Friend(name: 'Paolo Aquino', mutual: 11),
];

class FriendsScreen extends StatefulWidget {
  const FriendsScreen({super.key});

  @override
  State<FriendsScreen> createState() => _FriendsScreenState();
}

class _FriendsScreenState extends State<FriendsScreen> {
  late final List<Friend> _requests = List.of(_initialRequests);
  late final List<Friend> _friends = List.of(_initialFriends);

  void _confirm(Friend f) {
    setState(() {
      _requests.remove(f);
      _friends.insert(0, f);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('You and ${f.name} are now friends')),
    );
  }

  void _delete(Friend f) {
    setState(() => _requests.remove(f));
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: EdgeInsets.fromLTRB(15.w, 15.h, 15.w, 0),
      child: CustomText(
        text: title,
        fontSize: 18.sp,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _requestTile(Friend f) {
    return Padding(
      padding: EdgeInsets.all(15.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppImage(
            path: f.imageUrl,
            width: 60.w,
            height: 60.w,
            circular: true,
            fallbackIcon: Icons.person,
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: f.name,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                ),
                CustomText(
                  text: '${f.mutual} mutual friends',
                  fontSize: 12.sp,
                  color: AppColors.greyText,
                ),
                SizedBox(height: 8.h),
                Wrap(
                  spacing: 8.w,
                  children: [
                    CustomButton(
                      buttonName: 'Confirm',
                      onPressed: () => _confirm(f),
                    ),
                    CustomButton(
                      buttonName: 'Delete',
                      buttonType: 'outlined',
                      onPressed: () => _delete(f),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: ListView(
        children: [
          if (_requests.isNotEmpty) ...[
            _sectionTitle('Friend requests (${_requests.length})'),
            ..._requests.map(_requestTile),
            const Divider(height: 1),
          ],
          _sectionTitle('Your friends (${_friends.length})'),
          ..._friends.map(
            (f) => CustomInformation(
              name: f.name,
              post: '${f.mutual} mutual friends',
              description: 'Friends',
              imageUrl: f.imageUrl,
            ),
          ),
        ],
      ),
    );
  }
}