import 'package:api_login/features/auth/domain/repository/auth_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';

import 'features/auth/data/datasource/auth_remote_datasource.dart';
 import 'features/auth/domain/usecases/login_usecase.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/auth/presentation/pages/login_page.dart';

void main() {

  final dio = Dio();

  final datasource = AuthRemoteDatasource(dio);

  final repository = AuthRepositoryImpl(datasource);

  final loginUsecase = LoginUsecase(repository);

  runApp(MyApp(loginUsecase));
}

class MyApp extends StatelessWidget {

  final LoginUsecase loginUsecase;

  const MyApp(this.loginUsecase, {super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner: false,

      home: BlocProvider(
        create: (_) => AuthBloc(loginUsecase),
        child: LoginPage(),
      ),
    );
  }
}