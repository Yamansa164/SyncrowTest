import 'package:test/core/api/exceptions.dart';
import 'package:test/core/dependency_injection/injection_container.dart';
import 'package:test/core/handle_controller/handle_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

mixin BaseHandleApi {
  final ctx = getIt<GlobalKey<NavigatorState>>().currentContext!;
  handleError(exception) {
    if (exception.error is FetchDataException) {
      ctx
          .read<HandleCubit>()
          .errorOperation(exception.error.message ?? "Something Wrong");
    }
    //
    else if (exception.error is InvalidInputException) {
      ctx
          .read<HandleCubit>()
          .errorOperation(exception.error.message ?? "Something Wrong");
    }
    //
    else if (exception.error is UnauthorisedException) {
      ctx
          .read<HandleCubit>()
          .errorOperation(exception.error.message ?? "Something Wrong");
    }
    //
    else if (exception.error is ApiNotRespondingException) {
      ctx
          .read<HandleCubit>()
          .errorOperation(exception.error.message ?? "Something Wrong");
    }
  }
}
