import 'package:tinder_demo/core/error/failures.dart';
import 'package:tinder_demo/core/usecase/usecase.dart';
import 'package:dartz/dartz.dart';
import '../entities/home.dart';
import '../repositories/home_data_repositories.dart';


class GetAllHomeDataUseCase implements UseCase<HomeDataEntityList , NoParams> {
  final HomeDataRepositories homeDataRepositories;

  GetAllHomeDataUseCase(this.homeDataRepositories);

  @override
  Future<Either<Failure, HomeDataEntityList>> execute(NoParams params) async {

    return await homeDataRepositories.getAllHomeData();
  }

}
