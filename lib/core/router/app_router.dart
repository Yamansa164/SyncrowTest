import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:test/core/dependency_injection/injection_container.dart';
import 'package:test/featuers/search/presintation/bloc/search_bloc.dart';
import 'package:test/featuers/search/presintation/screen/search_page.dart';
import 'package:test/featuers/search/presintation/screen/user_details_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: "/searchPage",
    navigatorKey: getIt<GlobalKey<NavigatorState>>(),
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: "/searchPage",
        name: "/searchPage",
        builder: (BuildContext context, GoRouterState state) {
          return BlocProvider(
            create: (context) => getIt<SearchBloc>(),
            child: const SearchPage(),
          );
        },
        routes: [
          GoRoute(
            path: "userDetails",
            name: "userDetails",
            builder: (BuildContext context, GoRouterState state) {
              return BlocProvider.value(
                value:
                    (state.extra as Map<String, Object?>)["bloc"] as SearchBloc,
                child: const UserDetailsPage(),
              );
            },
          ),
        ],
      ),
    ],
  );
}
