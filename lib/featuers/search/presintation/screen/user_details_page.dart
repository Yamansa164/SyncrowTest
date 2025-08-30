import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:test/core/constants/colors.dart';
import 'package:test/core/constants/styles.dart';
import 'package:test/core/widgets/button_widget.dart';
import 'package:test/core/widgets/viewer_image.dart';
import 'package:test/featuers/search/presintation/bloc/search_bloc.dart';
import 'package:test/featuers/search/presintation/widget/info_card_widget.dart';
import 'package:url_launcher/url_launcher.dart';

class UserDetailsPage extends StatelessWidget {
  const UserDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchBloc, SearchState>(
      builder: (context, state) {
        final user = (state as Data).userDetailsModel;
        final updatedDate =
            user?.updatedAt != null
                ? DateTime.tryParse(user?.updatedAt ?? '')?.toLocal()
                : null;
        return Scaffold(
          appBar: AppBar(
            title: Text(
              user?.login?.toUpperCase() ?? 'GitHub User',
              style: AppTextStyles.bold18.copyWith(color: Colors.white),
            ),
            centerTitle: true,
            backgroundColor: AppColors.primaryColor,
            automaticallyImplyLeading: false,
            leading: GestureDetector(
              onTap: () {
                context.pop();
              },
              child: const Icon(
                Icons.arrow_back,
                color: AppColors.backgroundFieldText,
              ),
            ),
          ),
          body: SingleChildScrollView(
            padding: EdgeInsets.all(20.w),
            child: Column(
              children: [
                CircleAvatar(
                  maxRadius: 40.h,
                  child: ImageViewerWidget(image: user?.avatarUrl ?? ''),
                ),
                SizedBox(height: 20.h),
                Text(user?.name ?? 'No Name', style: AppTextStyles.bold24),
                SizedBox(height: 5.h),
                Text(
                  '@${user?.login ?? 'unknown'}',
                  style: AppTextStyles.regular16,
                ),
                SizedBox(height: 20.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    InfoCardWidget(
                      title: 'Repositories',
                      value: user?.publicRepos?.toString() ?? '0',
                    ),
                    InfoCardWidget(
                      title: 'Last Active',
                      value:
                          updatedDate != null
                              ? '${updatedDate.day}/${updatedDate.month}/${updatedDate.year}'
                              : 'Unknown',
                    ),
                  ],
                ),
                SizedBox(height: 30.h),
                ButtonWidget(
                  radius: 20.r,
                  height: 50.h,
                  width: 300.w,
                  color: AppColors.primaryColor,
                  title: 'View on GitHub',
                  icon: const Icon(Icons.open_in_browser),
                  onPressed: () async {
                    if (user?.htmlUrl != null) {

                      await launchUrl(Uri.parse(user?.htmlUrl ?? ''));
                    }
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
