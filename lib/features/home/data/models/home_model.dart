import '../../domain/entities/home.dart';

class HomeModel extends HomeDataEntity {
  const HomeModel({
    required int id,
    required String name,
    required int age,
    required String profileImage,
    required String about,
    required String profileTitle,
    required String genderValue,
    required bool isLiked,
    required bool isOnline,
    required bool showAge,
    required bool showGender,
    required bool isSuperLiked,
  }) : super(
         id: id,
         name: name,
         age: age,
         profileImage: profileImage,
         about: about,
         profileTitle: profileTitle,
         genderValue: genderValue,
         isLiked: isLiked,
         isOnline: isOnline,
         showAge: showAge,
         showGender: showGender,
         isSuperLiked: isSuperLiked,
       );

  factory HomeModel.fromJson(Map<String, dynamic> json) => HomeModel(
    id: json['id'],
    name: json['name'],
    age: json['age'],
    profileImage: json['profile_image'],
    about: json['about'],
    profileTitle: json['profile_title'],
    isLiked: json['is_liked'],
    isOnline: json['is_online'],
    showAge: json['show_age'],
    showGender: json['show_gender'],
    genderValue: json['gender_value'],
    isSuperLiked: json['is_super_liked'],
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'age': age,
    'profile_image': profileImage,
    'about': about,
    'profileTitle': profileTitle,
    'is_liked': isLiked,
    'is_online': isOnline,
    'show_age': showAge,
    'show_gender': showGender,
    'gender_value': genderValue,
    'is_super_liked': isSuperLiked,
  };

  HomeDataEntity toEntity() => HomeDataEntity(
    id: id,
    name: name,
    age: age,
    profileImage: profileImage,
    about: about,
    profileTitle: profileTitle,
    genderValue: genderValue,
    isLiked: isLiked,
    isOnline: isOnline,
    showAge: showAge,
    showGender: showGender,
    isSuperLiked: isSuperLiked,
  );
}
