import 'package:appinio_swiper/appinio_swiper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tinder_demo/presentation/common_widgets/app_prompt.dart';
import '../../../../presentation/common_widgets/circular_loading_widget.dart';
import '../../../../presentation/common_widgets/network_image_widget.dart';
import '../../../../presentation/config/app_color.dart';
import '../../domain/entities/home.dart';
import '../bloc/home_bloc.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<HomeDataEntity> homeData = [];
  int currentIndex = 0;
  final AppinioSwiperController swipeController = AppinioSwiperController();
  SwiperPosition? swipePosition;
  String? currentDirection;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<HomeBloc, HomeState>(
        listener: (context, state) {},
        builder: (context, state) {
          if (state is HomeLoading) {
            return const CircularLoadingWidget();
          }
          if (state is HomeDataDisplaySuccess) {
            homeData = state.homeData.homeDataEntityList;

            return SizedBox(
              key: const Key('home_data'),
              height: MediaQuery.of(
                context,
              ).size.height, // Ensure full screen height
              child: Stack(
                children: [
                  // Background swiper container
                  Positioned.fill(
                    child: Container(
                      padding: const EdgeInsets.only(
                        bottom: 60,
                      ), // Leave space for bottom icons
                      decoration: const BoxDecoration(
                        color: Color(0xFFEDEEF1),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(16),
                          topRight: Radius.circular(16),
                        ),
                      ),
                      child: AppinioSwiper(
                        onSwipeEnd: (val1, val2, dee) {
                          swipePosition = null;
                          currentDirection = null;
                          setState(() {});
                        },

                        onCardPositionChanged: (position) {
                          print(
                            position.progressRelativeToThreshold.toString(),
                          );
                          final dx = position.offset.dx;
                          final dy = position.offset.dy;

                          if (dx.abs() > dy.abs()) {
                            if (dx < -10) {
                              currentDirection = 'left';
                            } else if (dx > 10) {
                              currentDirection = 'right';
                            }
                          } else {
                            if (dy < -10) {
                              currentDirection = 'up';
                            } else if (dy > 10) {
                              currentDirection = 'down';
                            }
                          }

                          swipePosition = position;
                          setState(() {});
                        },

                        duration: const Duration(milliseconds: 400),
                        controller: swipeController,
                        loop: true,
                        cardCount: homeData.length,
                        cardBuilder: (BuildContext context, index) {
                          return _buildCard(
                            homeData[index],
                          ); // Extract your card builder into method for readability
                        },
                      ),
                    ),
                  ), // Create this widget
                  // Bottom icons bar
                  Positioned(
                    bottom: 20,
                    left: 20,
                    right: 20,
                    child: buildActionIcons(),
                  ),
                ],
              ),
            );
          }

          if (state is HomeDataFailure) {
            AppPrompt.showToast(mgs: state.error);
          }
          return const Center(child: Text("No Data available"));
        },
      ),
    );
  }

  Row buildActionIcons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        InkWell(
          onTap: () {
            context.read<HomeBloc>().add(const FetchAllHomeData());
          },
          child: _actionButton(
            icon: Icons.refresh,
            color: const Color(0xFFF4B400),
            size: 40,
          ),
        ),
        const SizedBox(width: 6),
        InkWell(
          onTap: () {
            currentDirection = 'left';
            setState(() {});
            swipeController.swipeLeft();
          },
          child: Card(
            shape: const CircleBorder(),
            elevation: 6,
            shadowColor: Colors.black12,
            color: currentDirection == 'left'
                ? const Color(0xFFFD267A)
                : Colors.white,
            child: SizedBox(
              height: 60,
              width: 60,
              child: Icon(
                Icons.clear,
                color: currentDirection == 'left'
                    ? Colors.white
                    : const Color(0xFFFD267A),
                size: 30,
              ),
            ),
          ),
        ),
        const SizedBox(width: 6),
        InkWell(
          onTap: () {
            currentDirection = 'up';
            setState(() {});
            swipeController.swipeUp();
          },
          child: Card(
            shape: const CircleBorder(),
            elevation: 6,
            shadowColor: Colors.black12,
            color: currentDirection == 'up'
                ? const Color(0xFF3CA3FF)
                : Colors.white,
            child: SizedBox(
              height: 40,
              width: 40,
              child: Icon(
                Icons.star,
                color: currentDirection == 'up'
                    ? Colors.white
                    : const Color(0xFF3CA3FF),
                size: 20,
              ),
            ),
          ),
        ),
        const SizedBox(width: 6),
        InkWell(
          onTap: () {
            currentDirection = 'right';
            setState(() {});
            swipeController.swipeRight();
          },
          child: Card(
            shape: const CircleBorder(),
            elevation: 6,
            shadowColor: Colors.black12,
            color: currentDirection == 'right'
                ? const Color(0xFF00E6A0)
                : Colors.white,
            child: SizedBox(
              height: 60,
              width: 60,
              child: Icon(
                Icons.favorite_border_outlined,
                color: currentDirection == 'right'
                    ? Colors.white
                    : const Color(0xFF00E6A0),
                size: 30,
              ),
            ),
          ),
        ),
        const SizedBox(width: 6),
        InkWell(
          onTap: () {
            swipeController.swipeDown();
          },
          child: _actionButton(
            icon: Icons.send,
            color: const Color(0xFF007AFF),
            size: 40,
          ),
        ),
      ],
    );
  }
}

Widget _buildCard(HomeDataEntity data) {
  return Card(
    elevation: 0,
    color: AppColor.whiteFCFCFC,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    child: Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: NetworkImageWidget(
            imageUrl: data.profileImage ?? '',
            fit: BoxFit.cover,
          ),
        ),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  Colors.black.withOpacity(0.9),
                  Colors.black.withOpacity(0.8),
                  Colors.black.withOpacity(0.6),
                  Colors.black.withOpacity(0.2),
                  Colors.transparent,
                ],
              ),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 120),
                Text(
                  "${data.name ?? ''}, ${data.age ?? ''}${data.genderValue != null ? ', ${data.genderValue}' : ''}",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  data.profileTitle ?? '',
                  style: const TextStyle(color: Colors.white70, fontSize: 16),
                ),
                const SizedBox(height: 30)
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

Widget _actionButton({
  required IconData icon,
  required Color color,
  required double size,
}) {
  return Card(
    shape: const CircleBorder(),
    elevation: 6,
    shadowColor: Colors.black12,
    child: SizedBox(
      height: size,
      width: size,
      child: Icon(icon, color: color, size: size == 40 ? 20 : 30),
    ),
  );
}
