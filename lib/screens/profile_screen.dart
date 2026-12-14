import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/app_image.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _following = false;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            SliverToBoxAdapter(child: _header()),
            SliverToBoxAdapter(
              child: TabBar(
                indicatorColor: AppColors.facebookBlue,
                tabs: [
                  Tab(child: CustomText(text: 'Posts', fontSize: 15.sp)),
                  Tab(child: CustomText(text: 'About', fontSize: 15.sp)),
                  Tab(child: CustomText(text: 'Photos', fontSize: 15.sp)),
                ],
              ),
            ),
          ],
          body: TabBarView(
            children: [_posts(), _about(), _photos()],
          ),
        ),
      ),
    );
  }

  
  Widget _header() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            AppImage(
              path: coverImage,
              width: double.infinity,
              height: 200.h,
            ),
            Positioned(
              bottom: -45.h,
              left: 20.w,
              child: Stack(
                children: [
                  Container(
                    padding: EdgeInsets.all(3.r),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: AppImage(
                      path: profileImage,
                      width: 84.r,
                      height: 84.r,
                      circular: true,
                      fallbackIcon: Icons.person,
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: CircleAvatar(
                      radius: 13.r,
                      backgroundColor: Colors.grey[300],
                      child: Icon(Icons.camera_alt,
                          size: 15.sp, color: Colors.black),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 55.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: userName,
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
              ),
              SizedBox(height: 5.h),
              Row(
                children: [
                  CustomText(
                    text: profileFollowers,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.bold,
                  ),
                  SizedBox(width: 5.w),
                  CustomText(
                    text: 'followers',
                    fontSize: 15.sp,
                    color: Colors.grey,
                  ),
                  SizedBox(width: 5.w),
                  Icon(Icons.circle, size: 5.sp, color: Colors.grey),
                  SizedBox(width: 5.w),
                  CustomText(
                    text: profileFollowing,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.bold,
                  ),
                  SizedBox(width: 5.w),
                  CustomText(
                    text: 'following',
                    fontSize: 15.sp,
                    color: Colors.grey,
                  ),
                ],
              ),
              SizedBox(height: 10.h),
              Row(
                children: [
                  CustomButton(
                    buttonName: _following ? 'Following' : 'Follow',
                    onPressed: () => setState(() => _following = !_following),
                  ),
                  SizedBox(width: 10.w),
                  CustomButton(
                    buttonName: 'Message',
                    buttonType: 'outlined',
                    onPressed: () {},
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: 10.h),
      ],
    );
  }

 
  Widget _posts() {
    return Container(
      color: AppColors.background,
      child: ListView(
        padding: EdgeInsets.only(top: 8.h),
        children: const [
          PostCard(
            userName: userName,
            postContent: 'Hello everyone!',
            numOfLikes: 100,
            date: 'December 11',
            profileImageUrl: profileImage,
          ),
          PostCard(
            userName: userName,
            postContent: 'Exploring Flutter network images and custom widgets!',
            numOfLikes: 64,
            date: 'December 10',
            profileImageUrl: profileImage,
          ),
          PostCard(
            userName: userName,
            postContent: 'yo! wassap.',
            numOfLikes: 20,
            date: 'December 9',
            imageUrl: 'https://scontent.fmnl17-6.fna.fbcdn.net/v/t39.30808-6/906078559_4089625901172599_5665780798714490372_n.avif?stp=dst-jpg_tt6&cstp=mx960x960&ctp=s960x960&_nc_cat=103&_nc_map=urlgen_bucketless&ccb=1-7&_nc_sid=a5f93a&_nc_eui2=AeEp3l5iplXIyvPQJRz2cTcR1ZFRF_qltcrVkVEX-qW1ymkIqpJsHzsHYhO8iS7ck09YGmSPK514HUeSbdX2-Ili&_nc_ohc=6BjhWoJ46e0Q7kNvwFLVXWw&_nc_oc=Adr-94Ql1RVky4p2i3C_4CY_pxikSGRlJGPt_64HPhdZ4yzY4y0T4S18ohwyEpMDRr0&_nc_zt=23&_nc_ht=scontent.fmnl17-6.fna&_nc_gid=gBUtvPLR5k5kRoB2NlkZpQ&_nc_ss=7b3a8&oh=00_AQVxfHejPfAq4WYLne1xT3pnjw4Isof3nunfZI1GfMpq2w&oe=6B21F066',
            profileImageUrl: profileImage,
          ),
        ],
      ),
    );
  }

  
  Widget _about() {
    return ListView(
      children: [
        CustomInformation(
          name: 'Works',
          post: 'Your Job or Role',
          description: 'chef at krusty krab',
          imageUrl: 'assets/images/krusty.png',
          showMore: false,
        ),
        CustomInformation(
          name: 'Studied',
          post: 'National University',
          description: 'BSIT-MWA',
          icon: Icon(Icons.school, size: 35.sp),
          showMore: false,
        ),
        CustomInformation(
          name: 'Lives in',
          post: 'Your City',
          description: 'Manila City, Philippines',
          icon: Icon(Icons.home, size: 35.sp),
          showMore: false,
        ),
        CustomInformation(
          name: 'Interests',
          post: 'Your hobbies',
          description: 'Gaming, nature trips, motorcycle rides...',
          icon: Icon(Icons.favorite, size: 35.sp),
          showMore: false,
        ),
      ],
    );
  }

  
  Widget _photos() {
    const List<String> photoPaths = [
      'https://scontent.fmnl4-5.fna.fbcdn.net/v/t39.30808-6/925412904_4114806101987912_2077662775568356698_n.avif?stp=dst-jpg_tt6&cstp=mx960x960&ctp=s960x960&_nc_cat=107&_nc_map=urlgen_bucketless&ccb=1-7&_nc_sid=a5f93a&_nc_eui2=AeGQzjaLTmBPc1VrTJ2UJ7WhJQv7UUj2Vw8lC_tRSPZXD4N7rESA35WKzqF02Ty3kVTC1WNrh4xyPuULyo0Si5XT&_nc_ohc=gg6Nz2XKCcEQ7kNvwGCElhx&_nc_oc=AdrqiCNB0y72hAfj2MsgRovWrIzsrRxWOIMqzYxnpuHYw5hLAQBle9JLrL-FxhCr2u8&_nc_zt=23&_nc_ht=scontent.fmnl4-5.fna&_nc_gid=711zv2qihGl8oRen7-QOQQ&_nc_ss=7b3a8&oh=00_AQWqsKXCwZZ1a5fxLT5bQXzPd_JGrjZMKGI4MmuArt949A&oe=6B253BB0',
      'https://scontent.fmnl25-5.fna.fbcdn.net/v/t39.30808-6/927998811_4114600202008502_4970094260887305953_n.avif?stp=dst-jpg_tt6&cstp=mx960x960&ctp=s960x960&_nc_cat=103&_nc_map=urlgen_bucketless&ccb=1-7&_nc_sid=a5f93a&_nc_eui2=AeHECie1nb9SBTvsVBfSCinSoCrdkXY6bwagKt2RdjpvBjxRQLFgBp7HKM1xJKpLqvGIb-CFlABFuyvrJC5UkwMQ&_nc_ohc=sVpmU7c-8XQQ7kNvwEeYxFt&_nc_oc=AdrKCtcM8qmDdpoOdf6LFjHx9AKNG9DZ5ffV9gqZ3NNDm8VXD4WhQsatDZRBAhA1J2A&_nc_zt=23&_nc_ht=scontent.fmnl25-5.fna&_nc_gid=AY7ViWRnV59FAcFhvPYRuA&_nc_ss=7b3a8&oh=00_AQUDseyXgit0wj84g9-v3YgcnBbjYnvWp-HzMWTjSZ6gOQ&oe=6B251EAD',
     'https://scontent.fmnl25-6.fna.fbcdn.net/v/t1.15752-9/958279117_1684863209910712_342552857851695520_n.jpg?stp=dst-jpg_tt6&cstp=mx3024x4032&ctp=s2048x2048&_nc_cat=104&_nc_map=urlgen_bucketless&ccb=1-7&_nc_sid=9f807c&_nc_eui2=AeGj7AJm04gT4pFSp0S1owN-VeYo1wu45s5V5ijXC7jmzo0rL9_pSPUFuibYzNGylxnCc2kGE2LKwoM4rVce2G0x&_nc_ohc=vNHfKRFPsWYQ7kNvwE580UD&_nc_oc=AdoGvURgSMebOq0SfDhSm8PwF4DPjXed1ekD1seM6uS_x3mrhGCGFLB2JY1vXGj7RuI&_nc_zt=23&_nc_ht=scontent.fmnl25-6.fna&_nc_ss=7b3a8&oh=03_Q7cD7AHaCNMP3wZkiDVUMPDTkxFI8BEAdsQ2rkgRzdsa_RtkDA&oe=6B46E158',
      'https://scontent.fmnl8-3.fna.fbcdn.net/v/t39.30808-6/915632665_4099857766816079_2536748229186581713_n.avif?stp=dst-jpg_tt6&cstp=mx475x475&ctp=s475x475&_nc_cat=108&_nc_map=urlgen_bucketless&ccb=1-7&_nc_sid=a5f93a&_nc_eui2=AeH-AYSOX_Hq-ahod0l6dxSJgU2QaBs8O0GBTZBoGzw7Qa_Ht5rrQq7dATb-i1DGOsRW3obFaczYPAtrlM8wimfD&_nc_ohc=fzeVYWly4C8Q7kNvwGNLE3T&_nc_oc=AdqudJPxWNCTXbub7DTfWHfFSgW0VVhciD5HEtqzPM2zr2zXD4N5TVZohLb6Em3ODZw&_nc_zt=23&_nc_ht=scontent.fmnl8-3.fna&_nc_gid=cDXbj4bkxRUq58KN-aEPGA&_nc_ss=7b3a8&oh=00_AQWZmPciNb6K4mISkINsX8q4JFXTyt7C6JNoOpMtzIDLug&oe=6B2536B6',
      
    ];

    return GridView.count(
      padding: const EdgeInsets.all(20),
      crossAxisCount: 2,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      children: photoPaths
          .map(
            (path) => ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: AppImage(path: path),
            ),
          )
          .toList(),
    );
  }
}