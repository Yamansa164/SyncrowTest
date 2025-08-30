// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:test/core/constants/colors.dart';
import 'package:test/core/widgets/loading_widget.dart';

class ImageViewerWidget extends StatelessWidget {
  const ImageViewerWidget({super.key, required this.image});
  final String image;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(100.r),
        child: InteractiveViewer(
          child: CachedNetworkImage(
            imageUrl: image,
            errorWidget:
                (context, url, _) =>
                    Icon(Icons.error, color: AppColors.redColor),
            placeholder:
                (context, url) => Image.asset(
                  "assets/img/placeholder.png",
                  height: 150,
                  width: 80,
                  fit: BoxFit.cover,
                ),
            fit: BoxFit.fill,
            height: 110,
            width: 110,
          ),
        ),
      ),
    );
  }
}
