part of 'home_bloc.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object?> get props => [];
}

class FetchAllHomeData extends HomeEvent{
  const FetchAllHomeData();
  @override
  List<Object?> get props => [];
}
