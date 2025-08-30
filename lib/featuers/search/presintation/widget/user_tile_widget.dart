import 'package:flutter/material.dart';
import 'package:test/core/widgets/viewer_image.dart';
import 'package:test/featuers/search/data/models/user_detials_model.dart';
// import '../../domain/entities/user.dart';

class UserTile extends StatelessWidget {
  final UserDetailsModel? user;
  final VoidCallback onTap;
  const UserTile({super.key, required this.user, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(child: ImageViewerWidget(image : user?.avatarUrl ?? '')),

      title: Text(user?.login ?? ''),
      // subtitle: Text(user?.htmlUrl??''),
      onTap: onTap,
    );
  }
}
