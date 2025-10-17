import 'package:animal_app/features/home/data/datasources/pet_service.dart';
import 'package:animal_app/features/home/data/models/pet_model.dart';

class HomeRepo {
  final PetService petService;

  HomeRepo(PetService petService) : petService = petService;
  Future<List<Pet>> fetchPets() async {

    final pets = await petService.getPets();
 
    return pets;
  }

  Future<Pet> fetchPet(String id) async {
 try {
      final pet = await petService.getPet(id);
      return pet;
    } catch (e) {
      throw Exception('Failed to load pet: $e');
 }

  }
}