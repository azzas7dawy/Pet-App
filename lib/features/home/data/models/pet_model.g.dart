// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pet_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class WeightAdapter extends TypeAdapter<Weight> {
  @override
  final int typeId = 0;

  @override
  Weight read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Weight(
      imperial: fields[0] as String,
      metric: fields[1] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Weight obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.imperial)
      ..writeByte(1)
      ..write(obj.metric);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WeightAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class PetAdapter extends TypeAdapter<Pet> {
  @override
  final int typeId = 1;

  @override
  Pet read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Pet(
      weight: fields[0] as Weight,
      id: fields[1] as String,
      name: fields[2] as String,
      type: fields[3] as String?,
      url: fields[4] as String?,
      cfaUrl: fields[5] as String?,
      vetstreetUrl: fields[6] as String?,
      vcahospitalsUrl: fields[7] as String?,
      temperament: fields[8] as String?,
      origin: fields[9] as String?,
      countryCodes: fields[10] as String?,
      countryCode: fields[11] as String?,
      description: fields[12] as String?,
      lifeSpan: fields[13] as String?,
      indoor: fields[14] as int?,
      lap: fields[15] as int?,
      altNames: fields[16] as String?,
      adaptability: fields[17] as int?,
      affectionLevel: fields[18] as int?,
      childFriendly: fields[19] as int?,
      dogFriendly: fields[20] as int?,
      energyLevel: fields[21] as int?,
      grooming: fields[22] as int?,
      healthIssues: fields[23] as int?,
      intelligence: fields[24] as int?,
      sheddingLevel: fields[25] as int?,
      socialNeeds: fields[26] as int?,
      strangerFriendly: fields[27] as int?,
      vocalisation: fields[28] as int?,
      experimental: fields[29] as int?,
      hairless: fields[30] as int?,
      natural: fields[31] as int?,
      rare: fields[32] as int?,
      rex: fields[33] as int?,
      suppressedTail: fields[34] as int?,
      shortLegs: fields[35] as int?,
      wikipediaUrl: fields[36] as String?,
      hypoallergenic: fields[37] as int?,
      referenceImageId: fields[38] as String?,
      catFriendly: fields[39] as int?,
      bidability: fields[40] as int?,
    );
  }

  @override
  void write(BinaryWriter writer, Pet obj) {
    writer
      ..writeByte(41)
      ..writeByte(0)
      ..write(obj.weight)
      ..writeByte(1)
      ..write(obj.id)
      ..writeByte(2)
      ..write(obj.name)
      ..writeByte(3)
      ..write(obj.type)
      ..writeByte(4)
      ..write(obj.url)
      ..writeByte(5)
      ..write(obj.cfaUrl)
      ..writeByte(6)
      ..write(obj.vetstreetUrl)
      ..writeByte(7)
      ..write(obj.vcahospitalsUrl)
      ..writeByte(8)
      ..write(obj.temperament)
      ..writeByte(9)
      ..write(obj.origin)
      ..writeByte(10)
      ..write(obj.countryCodes)
      ..writeByte(11)
      ..write(obj.countryCode)
      ..writeByte(12)
      ..write(obj.description)
      ..writeByte(13)
      ..write(obj.lifeSpan)
      ..writeByte(14)
      ..write(obj.indoor)
      ..writeByte(15)
      ..write(obj.lap)
      ..writeByte(16)
      ..write(obj.altNames)
      ..writeByte(17)
      ..write(obj.adaptability)
      ..writeByte(18)
      ..write(obj.affectionLevel)
      ..writeByte(19)
      ..write(obj.childFriendly)
      ..writeByte(20)
      ..write(obj.dogFriendly)
      ..writeByte(21)
      ..write(obj.energyLevel)
      ..writeByte(22)
      ..write(obj.grooming)
      ..writeByte(23)
      ..write(obj.healthIssues)
      ..writeByte(24)
      ..write(obj.intelligence)
      ..writeByte(25)
      ..write(obj.sheddingLevel)
      ..writeByte(26)
      ..write(obj.socialNeeds)
      ..writeByte(27)
      ..write(obj.strangerFriendly)
      ..writeByte(28)
      ..write(obj.vocalisation)
      ..writeByte(29)
      ..write(obj.experimental)
      ..writeByte(30)
      ..write(obj.hairless)
      ..writeByte(31)
      ..write(obj.natural)
      ..writeByte(32)
      ..write(obj.rare)
      ..writeByte(33)
      ..write(obj.rex)
      ..writeByte(34)
      ..write(obj.suppressedTail)
      ..writeByte(35)
      ..write(obj.shortLegs)
      ..writeByte(36)
      ..write(obj.wikipediaUrl)
      ..writeByte(37)
      ..write(obj.hypoallergenic)
      ..writeByte(38)
      ..write(obj.referenceImageId)
      ..writeByte(39)
      ..write(obj.catFriendly)
      ..writeByte(40)
      ..write(obj.bidability);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PetAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Weight _$WeightFromJson(Map<String, dynamic> json) => Weight(
      imperial: json['imperial'] as String,
      metric: json['metric'] as String,
    );

Map<String, dynamic> _$WeightToJson(Weight instance) => <String, dynamic>{
      'imperial': instance.imperial,
      'metric': instance.metric,
    };

Pet _$PetFromJson(Map<String, dynamic> json) => Pet(
      weight: Weight.fromJson(json['weight'] as Map<String, dynamic>),
      id: json['id'] as String,
      name: json['name'] as String,
      type: json['type'] as String?,
      url: json['url'] as String?,
      cfaUrl: json['cfa_url'] as String?,
      vetstreetUrl: json['vetstreet_url'] as String?,
      vcahospitalsUrl: json['vcahospitals_url'] as String?,
      temperament: json['temperament'] as String?,
      origin: json['origin'] as String?,
      countryCodes: json['country_codes'] as String?,
      countryCode: json['country_code'] as String?,
      description: json['description'] as String?,
      lifeSpan: json['life_span'] as String?,
      indoor: (json['indoor'] as num?)?.toInt(),
      lap: (json['lap'] as num?)?.toInt(),
      altNames: json['alt_names'] as String?,
      adaptability: (json['adaptability'] as num?)?.toInt(),
      affectionLevel: (json['affection_level'] as num?)?.toInt(),
      childFriendly: (json['child_friendly'] as num?)?.toInt(),
      dogFriendly: (json['dog_friendly'] as num?)?.toInt(),
      energyLevel: (json['energy_level'] as num?)?.toInt(),
      grooming: (json['grooming'] as num?)?.toInt(),
      healthIssues: (json['health_issues'] as num?)?.toInt(),
      intelligence: (json['intelligence'] as num?)?.toInt(),
      sheddingLevel: (json['shedding_level'] as num?)?.toInt(),
      socialNeeds: (json['social_needs'] as num?)?.toInt(),
      strangerFriendly: (json['stranger_friendly'] as num?)?.toInt(),
      vocalisation: (json['vocalisation'] as num?)?.toInt(),
      experimental: (json['experimental'] as num?)?.toInt(),
      hairless: (json['hairless'] as num?)?.toInt(),
      natural: (json['natural'] as num?)?.toInt(),
      rare: (json['rare'] as num?)?.toInt(),
      rex: (json['rex'] as num?)?.toInt(),
      suppressedTail: (json['suppressed_tail'] as num?)?.toInt(),
      shortLegs: (json['short_legs'] as num?)?.toInt(),
      wikipediaUrl: json['wikipedia_url'] as String?,
      hypoallergenic: (json['hypoallergenic'] as num?)?.toInt(),
      referenceImageId: json['reference_image_id'] as String?,
      catFriendly: (json['cat_friendly'] as num?)?.toInt(),
      bidability: (json['bidability'] as num?)?.toInt(),
    );

Map<String, dynamic> _$PetToJson(Pet instance) => <String, dynamic>{
      'weight': instance.weight,
      'id': instance.id,
      'name': instance.name,
      'type': instance.type,
      'url': instance.url,
      'cfa_url': instance.cfaUrl,
      'vetstreet_url': instance.vetstreetUrl,
      'vcahospitals_url': instance.vcahospitalsUrl,
      'temperament': instance.temperament,
      'origin': instance.origin,
      'country_codes': instance.countryCodes,
      'country_code': instance.countryCode,
      'description': instance.description,
      'life_span': instance.lifeSpan,
      'indoor': instance.indoor,
      'lap': instance.lap,
      'alt_names': instance.altNames,
      'adaptability': instance.adaptability,
      'affection_level': instance.affectionLevel,
      'child_friendly': instance.childFriendly,
      'dog_friendly': instance.dogFriendly,
      'energy_level': instance.energyLevel,
      'grooming': instance.grooming,
      'health_issues': instance.healthIssues,
      'intelligence': instance.intelligence,
      'shedding_level': instance.sheddingLevel,
      'social_needs': instance.socialNeeds,
      'stranger_friendly': instance.strangerFriendly,
      'vocalisation': instance.vocalisation,
      'experimental': instance.experimental,
      'hairless': instance.hairless,
      'natural': instance.natural,
      'rare': instance.rare,
      'rex': instance.rex,
      'suppressed_tail': instance.suppressedTail,
      'short_legs': instance.shortLegs,
      'wikipedia_url': instance.wikipediaUrl,
      'hypoallergenic': instance.hypoallergenic,
      'reference_image_id': instance.referenceImageId,
      'cat_friendly': instance.catFriendly,
      'bidability': instance.bidability,
    };
