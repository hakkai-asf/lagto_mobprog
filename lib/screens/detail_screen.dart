import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lagto_mobprog/widget/custom_text.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    required this.imageUrl,
    required this.profileImageUrl,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int likes;

  @override
  void initState() {
    super.initState();
    likes = widget.numOfLikes;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text(widget.userName)),
      body: Container(
        color: Colors.white,
        height: ScreenUtil().screenHeight,
        child: SingleChildScrollView(
          child: Column(
            children: [
              if (widget.imageUrl.isNotEmpty)
                _image(
                  widget.imageUrl,
                  width: double.infinity,
                  height: ScreenUtil().setHeight(330),
                ),
              SizedBox(height: ScreenUtil().setHeight(20)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: ScreenUtil().setWidth(20),
                      backgroundColor: Colors.grey[300],
                      backgroundImage: widget.profileImageUrl.isEmpty
                          ? null
                          : _imageProvider(widget.profileImageUrl),
                      child: widget.profileImageUrl.isEmpty
                          ? const Icon(Icons.person)
                          : null,
                    ),
                    SizedBox(width: ScreenUtil().setWidth(10)),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: widget.userName,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        Row(
                          children: [
                            CustomText(
                              text: widget.date,
                              fontSize: ScreenUtil().setSp(12),
                              color: Colors.grey,
                            ),
                            SizedBox(width: ScreenUtil().setWidth(3)),
                            Icon(
                              Icons.public,
                              color: Colors.grey,
                              size: ScreenUtil().setSp(18),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const Spacer(),
                    const Icon(Icons.more_horiz, color: Colors.grey),
                  ],
                ),
              ),
              if (widget.postContent.isNotEmpty)
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    ScreenUtil().setWidth(20),
                    ScreenUtil().setHeight(10),
                    ScreenUtil().setWidth(20),
                    0,
                  ),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: CustomText(
                      text: widget.postContent,
                      fontSize: ScreenUtil().setSp(12),
                      color: Colors.black,
                    ),
                  ),
                ),
              SizedBox(height: ScreenUtil().setHeight(15)),
              const Divider(),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Row(
                  children: [
                    TextButton.icon(
                      onPressed: () {
                        setState(() {
                          likes++;
                        });
                      },
                      icon: const Icon(Icons.thumb_up_alt_outlined),
                      label: Text(likes == 0 ? 'Like' : likes.toString()),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.comment),
                      label: const Text('Comment'),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.share),
                      label: const Text('Share'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _image(String source, {double? width, double? height}) {
    if (source.startsWith('assets/')) {
      return Image.asset(
        source,
        width: width,
        height: height,
        fit: BoxFit.cover,
      );
    }

    return Image.network(
      source,
      width: width,
      height: height,
      fit: BoxFit.cover,
    );
  }

  ImageProvider _imageProvider(String source) {
    if (source.startsWith('assets/')) {
      return AssetImage(source);
    }

    return NetworkImage(source);
  }
}
