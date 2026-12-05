import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constant.dart';
import '../widget/custom_button.dart';
import '../widget/custom_info.dart';
import '../widget/custom_text.dart';
import '../widget/post_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const profileName = 'Harry Lagto';
  static const _followers = '120';
  static const _following = '85';
  static const _avatar = 'assets/images/profile_avatar.jpg';

  @override
  Widget build(BuildContext context) {
    final spacing = ScreenUtil().setWidth(20);
    final avatarRadius = ScreenUtil().setWidth(50);

    return Theme(
      data: ThemeData.light(),
      child: ColoredBox(
        color: Colors.white,
        child: DefaultTabController(
          length: 3,
          child: NestedScrollView(
            headerSliverBuilder: (context, _) => [
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Image.asset(
                          'assets/images/profile_cover.jpg',
                          height: 200,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                        Positioned(
                          bottom: -avatarRadius,
                          left: spacing,
                          child: Stack(
                            children: [
                              CircleAvatar(
                                radius: avatarRadius,
                                backgroundImage: const AssetImage(_avatar),
                              ),
                              const Positioned(
                                bottom: 0,
                                right: 0,
                                child: CircleAvatar(
                                  radius: 15,
                                  backgroundColor: Color(0xFFE0E0E0),
                                  child: Icon(
                                    Icons.camera_alt,
                                    size: 16,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: avatarRadius + 10),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: spacing),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: profileName,
                            fontSize: ScreenUtil().setSp(20),
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                          const SizedBox(height: 8),
                          const Text.rich(
                            TextSpan(
                              style: TextStyle(color: Colors.black54),
                              children: [
                                TextSpan(
                                  text: _followers,
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                TextSpan(text: ' followers • '),
                                TextSpan(
                                  text: _following,
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                TextSpan(text: ' following'),
                              ],
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              CustomButton(
                                buttonName: 'Follow',
                                buttonType: 'elevated',
                                onPressed: () {},
                              ),
                              const SizedBox(width: 10),
                              CustomButton(
                                buttonName: 'Message',
                                onPressed: () {},
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    const TabBar(
                      indicatorColor: profileBlue,
                      labelColor: Colors.black,
                      unselectedLabelColor: Colors.black87,
                      tabs: [
                        Tab(text: 'Posts'),
                        Tab(text: 'About'),
                        Tab(text: 'Photos'),
                      ],
                    ),
                  ],
                ),
              ),
            ],
            body: TabBarView(children: [_posts(), _about(), _photos()]),
          ),
        ),
      ),
    );
  }

  Widget _posts() {
    return ListView(
      key: const PageStorageKey('profile_posts'),
      padding: EdgeInsets.zero,
      children: const [
        PostCard(
          userName: profileName,
          postContent: 'Finished the profile screen for Mobile Programming.',
          date: 'Today at 10:30 AM',
          numOfLikes: 12,
          avatarUrl: _avatar,
        ),
        PostCard(
          userName: profileName,
          postContent: 'Added a photos tab using GridView.',
          date: 'Yesterday at 3:45 PM',
          numOfLikes: 8,
          avatarUrl: _avatar,
        ),
        PostCard(
          userName: profileName,
          postContent: 'Reused the newsfeed card for my profile posts.',
          date: '2 days ago at 1:15 PM',
          numOfLikes: 9,
          avatarUrl: _avatar,
        ),
      ],
    );
  }

  Widget _about() {
    return ListView(
      key: const PageStorageKey('profile_about'),
      padding: EdgeInsets.zero,
      children: const [
        CustomInfo(
          atProfiles: true,
          name: 'School',
          post: 'National University',
          description: 'College of Computing and Information Technologies',
        ),
        CustomInfo(
          atProfiles: true,
          name: 'Course',
          post: 'Mobile Programming',
          description: 'Learning to build mobile apps with Flutter',
        ),
        CustomInfo(
          atProfiles: true,
          name: 'Project',
          post: 'PulseBoard',
          description: 'A Flutter app for my laboratory activities',
        ),
      ],
    );
  }

  Widget _photos() {
    return GridView.count(
      key: const PageStorageKey('profile_photos'),
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: [
        for (var number = 1; number <= 4; number++)
          Image.asset('assets/images/photo$number.jpg', fit: BoxFit.cover),
      ],
    );
  }
}
