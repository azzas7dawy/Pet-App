import 'package:animal_app/features/home/data/models/pet_model.dart';
import 'package:hive_flutter/hive_flutter.dart';

class HivePetService {
  static const String boxName = 'pets';

  static Future<void> initHive() async {
    await Hive.initFlutter();
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(WeightAdapter());
    }
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(PetAdapter());
    }
    await Hive.openBox<Pet>(boxName);
  }

  static Future<void> cachePets(List<Pet> pets) async {
    final box = Hive.box<Pet>(boxName);
    await box.clear(); // عشان نضمن مفيش داتا قديمة
    for (var i = 0; i < pets.length; i++) {
      await box.put(i, pets[i]);
    }
  }

  static Future<List<Pet>> getCachedPets() async {
    final box = Hive.box<Pet>(boxName);
    return box.values.toList();
  }
}
