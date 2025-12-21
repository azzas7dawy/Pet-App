import 'package:animal_app/features/home/data/datasources/local_data/hive_pet_service.dart';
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
      final cachedPets = await HivePetService.getCachedPets();
if (cachedPets.isNotEmpty) {
  emit(AllbeardsSuccess(cachedPets)..isCashed = true);
  return;
}

final petService = PetService(Dio());
final pets = await petService.getPets();
await HivePetService.cachePets(pets);
emit(AllbeardsSuccess(pets));
    }catch(e)
    {
      emit(AllbeardsFailure(e.toString()));

    }
  }
}
