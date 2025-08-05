import 'package:equatable/equatable.dart';

class HomeDataEntityList extends Equatable {
  const HomeDataEntityList({required this.homeDataEntityList});
  final List<HomeDataEntity> homeDataEntityList;

  @override
  List<Object?> get props => [homeDataEntityList];
}

class HomeDataEntity extends Equatable {
  const HomeDataEntity({
    required this.id,
    required this.name,
    required this.age,
    required this.profileImage,
    required this.about,
    required this.profileTitle,
    required this.genderValue,
    required this.isLiked,
    required this.isOnline,
    required this.showAge,
    required this.showGender,
    required this.isSuperLiked,
  });

  final int? id;
  final String? name;
  final int? age;
  final String? profileImage;
  final String? about;
  final String? profileTitle;
  final String? genderValue;
  final bool? isLiked;
  final bool? isOnline;
  final bool? showAge;
  final bool? showGender;
  final bool? isSuperLiked;

  @override
  List<Object?> get props => [
    id,
    name,
    age,
    profileImage,
    about,
    profileTitle,
    genderValue,
    isLiked,
    isOnline,
    showAge,
    showGender,
    isSuperLiked,
  ];
}
