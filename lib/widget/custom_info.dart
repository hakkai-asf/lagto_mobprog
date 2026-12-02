import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lagto_mobprog/constant.dart';
import 'package:lagto_mobprog/widget/custom_text.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarUrl,
  });

  final String name;
  final String post;
  final String description;
  final String? avatarUrl;

  @override
  Widget build(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;
    final textColor = isLight ? Colors.black87 : appTextPrimary;
    final accent = isLight ? Colors.black54 : appAccent;
    return Container(
      color: isLight ? Colors.white : appSurface,
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          ClipOval(
            child: SizedBox.square(
              dimension: 40,
              child: CustomImage(
                source: avatarUrl,
                fallback: ColoredBox(
                  color: appPrimary,
                  child: Center(
                    child: Text(
                      name.isEmpty ? '?' : name[0],
                      style: const TextStyle(color: appTextPrimary),
                    ),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: ScreenUtil().setSp(10)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(16),
                  color: textColor,
                  fontWeight: FontWeight.w800,
                ),
                CustomText(
                  text: post,
                  fontSize: ScreenUtil().setSp(13),
                  color: accent,
                ),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: textColor,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
          ),
          Icon(Icons.more_horiz, color: accent),
        ],
      ),
    );
  }
}

class CustomImage extends StatelessWidget {
  const CustomImage({super.key, this.source, required this.fallback});

  final String? source;
  final Widget fallback;

  @override
  Widget build(BuildContext context) {
    final path = source?.trim() ?? '';
    if (path.isEmpty) return fallback;

    if (path.startsWith('http://') || path.startsWith('https://')) {
      return Image.network(
        path,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => fallback,
      );
    }

    return Image.asset(
      path,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => fallback,
    );
  }
}
