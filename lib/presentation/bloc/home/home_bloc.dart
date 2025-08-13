import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repositories/photo_repository.dart';
import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final PhotoRepository photoRepository;

  HomeBloc({required this.photoRepository}) : super(HomeInitial()) {
    on<LoadPhotos>(_onLoadPhotos);
    on<RefreshPhotos>(_onRefreshPhotos);
  }

  Future<void> _onLoadPhotos(
    LoadPhotos event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoading());

    try {
      final photos = await photoRepository.getPhotos();
      emit(HomeLoaded(photos: photos));
    } catch (e) {
      emit(HomeError(message: e.toString()));
    }
  }

  Future<void> _onRefreshPhotos(
    RefreshPhotos event,
    Emitter<HomeState> emit,
  ) async {
    try {
      final photos = await photoRepository.getPhotos();
      emit(HomeLoaded(photos: photos));
    } catch (e) {
      emit(HomeError(message: e.toString()));
    }
  }
}
