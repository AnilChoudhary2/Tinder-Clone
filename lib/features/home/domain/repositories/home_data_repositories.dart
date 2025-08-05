import 'dart:async';
import 'package:tinder_demo/core/error/failures.dart';
import 'package:dartz/dartz.dart';
import '../entities/home.dart';

abstract interface class HomeDataRepositories{

  Future<Either<Failure ,HomeDataEntityList>> getAllHomeData();
}