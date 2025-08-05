import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/home_model.dart';

abstract interface class HomeDataSource {
  Future<List<HomeModel>> getAllHomeData();
}

class HomeDatasourceImpl implements HomeDataSource {
  final http.Client client;

  HomeDatasourceImpl(this.client);

  @override
  Future<List<HomeModel>> getAllHomeData() async {
      debugPrint("homeModel : Started");

      List<HomeModel> homeModel = [
        const HomeModel(
          id: 1,
          name: "Sophia",
          age: 25,
          profileImage: "https://media.istockphoto.com/id/2206470250/photo/attractive-and-seductive-woman-standing-against-white-background.jpg?s=1024x1024&w=is&k=20&c=jWc7qYFuWXhitMWfI7a_YQkJsq-9-vEb3_W6iG7lilc=",
          about: "Dog lover, bookworm & coffee addict ☕📚",
          profileTitle: "UX Designer",
          genderValue: "Female",
          isLiked: false,
          isSuperLiked: false,
          isOnline: true,
          showAge: true,
          showGender: true,
        ),
        const HomeModel(
          id: 2,
          name: "Jackson",
          age: 27,
          profileImage: "https://media.istockphoto.com/id/2197507240/photo/young-man-in-a-blue-shirt-looking-thoughtfully-outdoors-during-golden-hour.jpg?s=1024x1024&w=is&k=20&c=3d7wgt8qFnvmVyjvl-4qOMlG7PNpHz9BraqZ6rpOyqA=",
          about: "Gym rat. Foodie. Into tech & travel ✈️💪",
          profileTitle: "Software Engineer",
          genderValue: "Male",
          isLiked: false,
          isSuperLiked: false,
          isOnline: false,
          showAge: true,
          showGender: true,
        ),
        const HomeModel(
          id: 3,
          name: "Lily",
          age: 24,
          profileImage: "https://images.pexels.com/photos/33272456/pexels-photo-33272456.jpeg?_gl=1*1t2kydf*_ga*MTkzNzE4NTExNC4xNzU0MzgzNzI3*_ga_8JE65Q40S6*czE3NTQzODM3MjYkbzEkZzEkdDE3NTQzODQ0MDIkajQyJGwwJGgw",
          about: "Nature hikes & art museums 🎨🌲",
          profileTitle: "Photographer",
          genderValue: "Female",
          isLiked: false,
          isSuperLiked: false,
          isOnline: true,
          showAge: true,
          showGender: true,
        ),
        const HomeModel(
          id: 4,
          name: "Aiden",
          age: 29,
          profileImage: "https://media.istockphoto.com/id/1959574383/photo/confident-bearded-man-in-casual-attire-standing-outdoors-with-a-focused-expression-and-urban.jpg?s=1024x1024&w=is&k=20&c=7kJ2wwPxIsIpqXAqvKmKbUDCdxPRYIx84emwwtWLte8=",
          about: "Music, memes, and movies 🎧😂🍿",
          profileTitle: "Product Manager",
          genderValue: "Male",
          isLiked: false,
          isSuperLiked: false,
          isOnline: true,
          showAge: true,
          showGender: true,
        ),
        const HomeModel(
          id: 5,
          name: "Emma",
          age: 26,
          profileImage: "https://images.pexels.com/photos/33279017/pexels-photo-33279017.jpeg?_gl=1*1t5ec2d*_ga*MTkzNzE4NTExNC4xNzU0MzgzNzI3*_ga_8JE65Q40S6*czE3NTQzODM3MjYkbzEkZzEkdDE3NTQzODQ0MDIkajQyJGwwJGgw",
          about: "Writer. Dreamer. Ice cream lover 🍦✍️",
          profileTitle: "Content Creator",
          genderValue: "Female",
          isLiked: false,
          isSuperLiked: false,
          isOnline: false,
          showAge: true,
          showGender: true,
        ),
        const HomeModel(
          id: 6,
          name: "Liam",
          age: 28,
          profileImage: "https://media.istockphoto.com/id/1489669316/photo/attractive-young-businessman-using-a-digital-tablet-while-standing-in-front-of-office.jpg?s=1024x1024&w=is&k=20&c=uuV8S6D_cKOQoHgcwlZuqHQn612Vz8I2QGzqIPL6_QY=",
          about: "Adventurer & amateur chef 🌍🍳",
          profileTitle: "Architect",
          genderValue: "Male",
          isLiked: false,
          isSuperLiked: false,
          isOnline: false,
          showAge: true,
          showGender: true,
        ),
        const HomeModel(
          id: 7,
          name: "Olivia",
          age: 23,
          profileImage: "https://media.istockphoto.com/id/2195235640/photo/woman-with-glowing-skin-enjoying-a-peaceful-breeze-in-a-serene-natural-setting.jpg?s=1024x1024&w=is&k=20&c=m71gD7nWI0CNviuq3hVjmxf_-LI7J6y2TDQGQ15h95k=",
          about: "Yoga and ocean sunsets 🧘‍♀️🌅",
          profileTitle: "Marketing Specialist",
          genderValue: "Female",
          isLiked: false,
          isSuperLiked: false,
          isOnline: true,
          showAge: true,
          showGender: true,
        ),
        const HomeModel(
          id: 8,
          name: "Noah",
          age: 30,
          profileImage: "https://media.istockphoto.com/id/2167472497/photo/close-up-portrait-of-a-happy-mature-businessman.jpg?s=1024x1024&w=is&k=20&c=0KmJAkT5E3c4r2FBtTb0sQMGDjI4PjD6Nnnd8vVoVKA=",
          about: "Coffee, code, and car rides ☕🚗",
          profileTitle: "Mobile App Developer",
          genderValue: "Male",
          isLiked: false,
          isSuperLiked: false,
          isOnline: true,
          showAge: true,
          showGender: true,
        ),
        const HomeModel(
          id: 9,
          name: "Isabella",
          age: 27,
          profileImage: "https://images.unsplash.com/photo-1593575391244-2f16fcf4cbf8?q=80&w=987&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
          about: "Plant mom & brunch queen 🌿🥞",
          profileTitle: "Interior Designer",
          genderValue: "Female",
          isLiked: false,
          isSuperLiked: false,
          isOnline: false,
          showAge: true,
          showGender: true,
        ),
        const HomeModel(
          id: 10,
          name: "Ethan",
          age: 26,
          profileImage: "https://media.istockphoto.com/id/1369199737/photo/portrait-of-a-handsome-young-businessman-working-in-office.jpg?s=1024x1024&w=is&k=20&c=66iJTuElfSkWpYprhc_Zuv01sPlvl4wdVjfPlFvHUpc=",
          about: "Weekend hikes and craft beers 🍺🥾",
          profileTitle: "Graphic Designer",
          genderValue: "Male",
          isLiked: false,
          isSuperLiked: false,
          isOnline: true,
          showAge: true,
          showGender: true,
        ),
      ];

      return homeModel;
      // final response = await client.get(
      //   Uri.parse(ApiConstants.baseUrl + ApiConstants.homeData),
      // );
      // debugPrint("homeModel : ${response.body.toString()}");
      // if (response.statusCode == 200) {
      //   List<HomeModel> homeModel = [];
      //   List<dynamic> jsonList = jsonDecode(response.body);
      //   for (var item in jsonList) {
      //     homeModel.add(HomeModel.fromJson(item));
      //   }
      //   debugPrint("homeModel : ${homeModel.toString()}");
      //   return homeModel;
      // } else {
      //   throw ServerException();
      // }
  }
}
