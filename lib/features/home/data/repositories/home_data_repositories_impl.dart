import 'dart:io';
import 'package:tinder_demo/core/error/failures.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../domain/entities/home.dart';
import '../../domain/repositories/home_data_repositories.dart';
import '../datasourses/home_data_source.dart';

class HomeDataRepositoriesImpl implements HomeDataRepositories {
  final HomeDataSource homeDataSource;

  HomeDataRepositoriesImpl(this.homeDataSource);

  @override
  Future<Either<Failure, HomeDataEntityList>> getAllHomeData() async {
    try {
      final blogs = await homeDataSource.getAllHomeData();
      List<HomeDataEntity> list = [];
      for (var i in blogs) {
        list.add(i.toEntity());
      }
      HomeDataEntityList homeDataEntityList =
          HomeDataEntityList(homeDataEntityList: list);
      return Right(homeDataEntityList);
    } on ServerException catch (e) {
      return const Left(ServerFailure('An error has occurred'));
    } on SocketException {
      return const Left(ConnectionFailure('Failed to connect to the network'));
    }
  }
}
