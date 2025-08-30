import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:test/core/constants/colors.dart';
import 'package:test/core/constants/styles.dart';
import 'package:test/core/utils/debouncer.dart';
import 'package:test/core/widgets/inputs/textfield_widget.dart';
import 'package:test/core/widgets/loading_widget.dart';
import 'package:test/featuers/search/presintation/widget/user_tile_widget.dart';
import '../bloc/search_bloc.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  late TextEditingController? nameController;
  late Debouncer _debouncer;

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController();
    _debouncer = Debouncer(delay: const Duration(milliseconds: 500));
  }

  @override
  void dispose() {
    nameController?.dispose();
    _debouncer.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundFieldText,
      appBar: AppBar(
        title: Text(
          'Search Page',
          style: AppTextStyles.bold18.copyWith(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: AppColors.primaryColor,
      ),
      body: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          children: [
            Text(
              'Enter a name to search for a GitHub user',
              style: AppTextStyles.bold16,
            ),
            SizedBox(height: 20.h),
            TextFieldWidget(
              hint: 'john',
              controller: nameController,
              onChanged: (name) {
                _debouncer(() {
                  if (name?.isNotEmpty ?? false) {
                    context.read<SearchBloc>().add(
                      SearchEvent.searchUsers(name: name ?? ''),
                    );
                  } else {
                    context.read<SearchBloc>().add(
                      const SearchEvent.clearList(),
                    );
                  }
                });
              },
            ),

            BlocBuilder<SearchBloc, SearchState>(
              builder: (context, state) {
                final data = state is Data ? state : null;
                return data?.loading == true
                    ? const Padding(
                      padding: EdgeInsets.all(12.0),
                      child: LoadingWidget(),
                    )
                    : ((data?.users?.isEmpty == true) &&
                        (nameController?.text.isEmpty == false))
                    ? Column(
                      children: [
                        SizedBox(height: 30.h),

                        Icon(Icons.no_accounts, size: 35.h),
                        Text('No Users', style: AppTextStyles.bold16),
                      ],
                    )
                    : Visibility(
                      visible: data?.users != null,
                      child: Container(
                        margin: const EdgeInsets.only(top: 4),
                        constraints: BoxConstraints(maxHeight: 300.h),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: const [
                            BoxShadow(color: Colors.black26, blurRadius: 4),
                          ],
                        ),
                        child: ListView.builder(
                          shrinkWrap: true,
                          itemCount: data?.users?.length ?? 0,
                          itemBuilder: (context, index) {
                            return UserTile(
                              onTap: () {
                                context.read<SearchBloc>().add(
                                  SearchEvent.selectUser(index: index),
                                );
                                context.push(
                                  '/searchPage/userDetails',
                                  extra: {"bloc": context.read<SearchBloc>()},
                                );
                              },
                              user: data?.users?[index],
                            );
                          },
                        ),
                      ),
                    );
              },
            ),
          ],
        ),
      ),
    );
  }
}
