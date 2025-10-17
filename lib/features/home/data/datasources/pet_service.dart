import 'package:animal_app/features/home/data/models/pet_model.dart';
import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';

part 'pet_service.g.dart';

@RestApi(baseUrl: "https://api.thecatapi.com/v1/")
abstract class PetService {
  factory PetService(Dio dio, {String baseUrl}) = _PetService;

  @GET("breeds")
  Future<List<Pet>> getPets();

  @GET("breeds/{id}") 
  Future<Pet> getPet(@Path("id") String id);
}