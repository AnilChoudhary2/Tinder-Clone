part of 'home_bloc.dart';


abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeDataInitial extends HomeState {}

class HomeLoading extends HomeState{}

class HomeDataFailure extends HomeState {
  final String error;
  const HomeDataFailure(this.error);

  @override
  List<Object?> get props => [error];
}


class HomeDataDisplaySuccess extends HomeState {
  final HomeDataEntityList homeData;
  const HomeDataDisplaySuccess(this.homeData);

  @override
  List<Object?> get props => [homeData];
}