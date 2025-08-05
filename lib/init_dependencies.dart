import 'package:tinder_demo/core/network/connection_checker.dart';
import 'package:tinder_demo/presentation/bloc/connectivity_bloc/connectivity_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'core/utils/database/database_helper.dart';
import 'package:http/http.dart' as http;
import 'features/dashboard/presentation/cubit/dashboard_cubit.dart';
import 'features/home/data/datasourses/home_data_source.dart';
import 'features/home/data/repositories/home_data_repositories_impl.dart';
import 'features/home/domain/repositories/home_data_repositories.dart';
import 'features/home/domain/usecases/get_all_home_data_use_case.dart';
import 'features/home/presentation/bloc/home_bloc.dart';

final serviceLocator = GetIt.instance;

initDependencies() {
//Http
  serviceLocator.registerLazySingleton(() => http.Client());

// core
  serviceLocator.registerFactory(() => InternetConnection());
  serviceLocator.registerFactory<ConnectionChecker>(
    () => ConnectionCheckerImpl(serviceLocator()),
  );
  _initConnectivity();
  _initApp();
}

void _initApp() {
  serviceLocator
    ..registerFactory<HomeDataSource>(
      () => HomeDatasourceImpl(serviceLocator.get<http.Client>()),
    )
    ..registerFactory<HomeDataRepositories>(
      () => HomeDataRepositoriesImpl(serviceLocator()),
    )
    ..registerFactory(
      () => GetAllHomeDataUseCase(serviceLocator()),
    )
    ..registerLazySingleton<DashboardCubit>(() => DashboardCubit())
    ..registerLazySingleton(
        () => HomeBloc(serviceLocator(), serviceLocator()));
}

void _initConnectivity() {
  //Datasource

  serviceLocator
      .registerLazySingleton<ConnectivityBloc>(() => ConnectivityBloc());

  serviceLocator.registerLazySingleton<DatabaseHelper>(() => DatabaseHelper());
}
