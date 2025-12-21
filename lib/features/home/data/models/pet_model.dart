import 'package:hive_flutter/hive_flutter.dart';
import 'package:json_annotation/json_annotation.dart';

part 'pet_model.g.dart';

@HiveType(typeId: 0)
@JsonSerializable()
class Weight extends HiveObject {
  @HiveField(0)
  final String imperial;
  @HiveField(1)
  final String metric;

  Weight({
    required this.imperial,
    required this.metric,
  });

  factory Weight.fromJson(Map<String, dynamic> json) => _$WeightFromJson(json);
  Map<String, dynamic> toJson() => _$WeightToJson(this);
}

@HiveType(typeId: 1)
@JsonSerializable(fieldRename: FieldRename.snake)
class Pet extends HiveObject {
  @HiveField(0)
  final Weight weight;
  @HiveField(1)
  final String id;
  @HiveField(2)
  final String name;
  @HiveField(3)
  final String? type;
  @HiveField(4)
  final String? url;
  @HiveField(5)
  final String? cfaUrl;
  @HiveField(6)
  final String? vetstreetUrl;
  @HiveField(7)
  final String? vcahospitalsUrl;
  @HiveField(8)
  final String? temperament;
  @HiveField(9)
  final String? origin;
  @HiveField(10)
  final String? countryCodes;
  @HiveField(11)
  final String? countryCode;
  @HiveField(12)
  final String? description;
  @HiveField(13)
  final String? lifeSpan;
  @HiveField(14)
  final int? indoor;
  @HiveField(15)
  final int? lap;
  @HiveField(16)
  final String? altNames;
  @HiveField(17)
  final int? adaptability;
  @HiveField(18)
  final int? affectionLevel;
  @HiveField(19)
  final int? childFriendly;
  @HiveField(20)
  final int? dogFriendly;
  @HiveField(21)
  final int? energyLevel;
  @HiveField(22)
  final int? grooming;
  @HiveField(23)
  final int? healthIssues;
  @HiveField(24)
  final int? intelligence;
  @HiveField(25)
  final int? sheddingLevel;
  @HiveField(26)
  final int? socialNeeds;
  @HiveField(27)
  final int? strangerFriendly;
  @HiveField(28)
  final int? vocalisation;
  @HiveField(29)
  final int? experimental;
  @HiveField(30)
  final int? hairless;
  @HiveField(31)
  final int? natural;
  @HiveField(32)
  final int? rare;
  @HiveField(33)
  final int? rex;
  @HiveField(34)
  final int? suppressedTail;
  @HiveField(35)
  final int? shortLegs;
  @HiveField(36)
  final String? wikipediaUrl;
  @HiveField(37)
  final int? hypoallergenic;
  @HiveField(38)
  final String? referenceImageId;
  @HiveField(39)
  final int? catFriendly;
  @HiveField(40)
  final int? bidability;

  Pet({
    required this.weight,
    required this.id,
    required this.name,
    this.type,
    this.url,
    this.cfaUrl,
    this.vetstreetUrl,
    this.vcahospitalsUrl,
    this.temperament,
    this.origin,
    this.countryCodes,
    this.countryCode,
    this.description,
    this.lifeSpan,
    this.indoor,
    this.lap,
    this.altNames,
    this.adaptability,
    this.affectionLevel,
    this.childFriendly,
    this.dogFriendly,
    this.energyLevel,
    this.grooming,
    this.healthIssues,
    this.intelligence,
    this.sheddingLevel,
    this.socialNeeds,
    this.strangerFriendly,
    this.vocalisation,
    this.experimental,
    this.hairless,
    this.natural,
    this.rare,
    this.rex,
    this.suppressedTail,
    this.shortLegs,
    this.wikipediaUrl,
    this.hypoallergenic,
    this.referenceImageId,
    this.catFriendly,
    this.bidability,
  });

  factory Pet.fromJson(Map<String, dynamic> json) {
    return Pet(
      weight: json['weight'] == null
          ? Weight(imperial: '', metric: '')
          : Weight.fromJson(json['weight'] as Map<String, dynamic>),
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      type: json['type']?.toString(),
      url: json['url']?.toString(),
      cfaUrl: json['cfa_url']?.toString(),
      vetstreetUrl: json['vetstreet_url']?.toString(),
      vcahospitalsUrl: json['vcahospitals_url']?.toString(),
      temperament: json['temperament']?.toString(),
      origin: json['origin']?.toString(),
      countryCodes: json['country_codes']?.toString(),
      countryCode: json['country_code']?.toString(),
      description: json['description']?.toString(),
      lifeSpan: json['life_span']?.toString(),
      indoor: json['indoor'] is int ? json['indoor'] : 0,
      lap: json['lap'] is int ? json['lap'] : 0,
      adaptability: json['adaptability'] is int ? json['adaptability'] : 0,
      affectionLevel:
          json['affection_level'] is int ? json['affection_level'] : 0,
      childFriendly:
          json['child_friendly'] is int ? json['child_friendly'] : 0,
      dogFriendly: json['dog_friendly'] is int ? json['dog_friendly'] : 0,
      energyLevel: json['energy_level'] is int ? json['energy_level'] : 0,
      grooming: json['grooming'] is int ? json['grooming'] : 0,
      healthIssues: json['health_issues'] is int ? json['health_issues'] : 0,
      intelligence: json['intelligence'] is int ? json['intelligence'] : 0,
      sheddingLevel:
          json['shedding_level'] is int ? json['shedding_level'] : 0,
      socialNeeds: json['social_needs'] is int ? json['social_needs'] : 0,
      strangerFriendly:
          json['stranger_friendly'] is int ? json['stranger_friendly'] : 0,
      vocalisation: json['vocalisation'] is int ? json['vocalisation'] : 0,
      experimental: json['experimental'] is int ? json['experimental'] : 0,
      hairless: json['hairless'] is int ? json['hairless'] : 0,
      natural: json['natural'] is int ? json['natural'] : 0,
      rare: json['rare'] is int ? json['rare'] : 0,
      rex: json['rex'] is int ? json['rex'] : 0,
      suppressedTail:
          json['suppressed_tail'] is int ? json['suppressed_tail'] : 0,
      shortLegs: json['short_legs'] is int ? json['short_legs'] : 0,
      wikipediaUrl: json['wikipedia_url']?.toString(),
      hypoallergenic:
          json['hypoallergenic'] is int ? json['hypoallergenic'] : 0,
      referenceImageId: json['reference_image_id']?.toString(),
      catFriendly: json['cat_friendly'] is int ? json['cat_friendly'] : 0,
      bidability: json['bidability'] is int ? json['bidability'] : 0,
    );
  }

  Map<String, dynamic> toJson() => _$PetToJson(this);
}
