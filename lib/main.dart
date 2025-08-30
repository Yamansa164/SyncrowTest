import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:bot_toast/bot_toast.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:test/core/constants/colors.dart';
import 'package:test/core/dependency_injection/injection_container.dart';
import 'package:test/core/handle_controller/handle_cubit.dart';
import 'package:test/core/router/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
 await configureDependencies();

  final botToastBuilder = BotToastInit();
  runApp(MainApp(botToastBuilder: botToastBuilder));
}

class MainApp extends StatelessWidget {
  final TransitionBuilder? botToastBuilder;
  const MainApp({super.key, this.botToastBuilder});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<HandleCubit>(
      create: (context) => HandleCubit(),
      child: ScreenUtilInit(
        designSize: const Size(393, 852),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return MaterialApp.router(
            routerConfig: AppRouter.router,
            debugShowCheckedModeBanner: false,

            theme: ThemeData(
              primaryColor: AppColors.primaryColor,
              colorScheme: ColorScheme.fromSwatch()
                  .copyWith(
                    secondary: AppColors.secondary,
                    primary: AppColors.primaryColor,
                  )
                  .copyWith(background: Colors.white)
                  .copyWith(surfaceTint: Colors.white),
            ),
            builder: (context, child) {
              return MediaQuery(
                data: MediaQuery.of(
                  context,
                ).copyWith(textScaler: const TextScaler.linear(1.0)),
                child: botToastBuilder!(
                  context,
                  GestureDetector(
                    onTap: () {
                      FocusManager.instance.primaryFocus?.unfocus();
                    },
                    child: BlocListener<HandleCubit, HandleState>(
                      listenWhen: (previous, current) => previous != current,
                      listener: (context, state) {
                        if (state is ErrorState) {
                          final snackBar = SnackBar(
                            elevation: 0,
                            duration: const Duration(seconds: 3),
                            behavior: SnackBarBehavior.floating,
                            backgroundColor: Colors.transparent,
                            content: AwesomeSnackbarContent(
                              title: "Error",
                              message: state.message,
                              contentType: ContentType.failure,
                            ),
                          );
                          ScaffoldMessenger.of(context)
                            ..hideCurrentSnackBar()
                            ..showSnackBar(snackBar);
                        }
                        //
                        else if (state is SuccessState) {
                          final snackBar = SnackBar(
                            duration: const Duration(seconds: 3),
                            elevation: 0,
                            behavior: SnackBarBehavior.floating,
                            backgroundColor: Colors.transparent,
                            content: AwesomeSnackbarContent(
                              title: "Operation Success",
                              message: state.message,
                              contentType: ContentType.success,
                              color: Colors.green[300],
                            ),
                          );
                          ScaffoldMessenger.of(context)
                            ..hideCurrentSnackBar()
                            ..showSnackBar(snackBar);
                        }
                      },
                      child: child,
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
