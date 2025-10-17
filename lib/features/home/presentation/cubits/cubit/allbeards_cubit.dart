import 'package:animal_app/features/home/data/datasources/pet_service.dart';
import 'package:animal_app/features/home/data/datasources/repos/home_repo.dart';
import 'package:animal_app/features/home/data/models/pet_model.dart';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';

part 'allbeards_state.dart';

class AllbeardsCubit extends Cubit<AllbeardsState> {
  AllbeardsCubit(HomeRepo homeRepo) : super(AllbeardsInitial());

  Future<void> getAllBeards() async {
    emit(AllbeardsLoading());
    try{
      final petService = PetService(Dio());
      final pets = await petService.getPets();
      emit(AllbeardsSuccess(pets as List<Pet>));
    }catch(e)
    {
      emit(AllbeardsFailure(e.toString()));

    }
  }
}
