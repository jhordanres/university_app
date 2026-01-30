import 'package:university_app/features/universities/data/dto/university_dto.dart';
import 'package:university_app/features/universities/domain/entities/university.dart';

class UniversityMapper {
  University toEntity(UniversityDto dto, int index) {
    return University(
      id: '${dto.name}-$index',
      name: dto.name,
      country: dto.country,
      domains: dto.domains,
      webPages: dto.webPages,
    );
  }
}