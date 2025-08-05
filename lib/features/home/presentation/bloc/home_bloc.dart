import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tinder_demo/core/usecase/usecase.dart';
import 'package:tinder_demo/core/utils/database/database_helper.dart';
import '../../domain/entities/home.dart';
import '../../domain/usecases/get_all_home_data_use_case.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetAllHomeDataUseCase _getAllHomeDataUseCase;
  final DatabaseHelper _dataBaseHelper;

  HomeBloc(this._getAllHomeDataUseCase, this._dataBaseHelper) : super(HomeDataInitial()) {
    on<FetchAllHomeData>(_onFetchAllHomeData);
  }

  void _onFetchAllHomeData(
      FetchAllHomeData event,
    Emitter<HomeState> emit,
  ) async {

    emit(HomeLoading());
    final res = await _getAllHomeDataUseCase.execute(NoParams());
    res.fold(
      (l) => emit(HomeDataFailure(l.message)),
      (r) => emit(HomeDataDisplaySuccess(r)),
    );
  }
}
