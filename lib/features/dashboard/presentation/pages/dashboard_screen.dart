import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/constants.dart';
import '../../../../presentation/common_widgets/common_alert_dialog.dart';
import '../../../../presentation/config/app_color.dart';
import '../../../../presentation/config/typography_font_style.dart';
import '../../../home/presentation/bloc/home_bloc.dart';
import '../../../home/presentation/pages/home_page.dart';
import '../cubit/dashboard_cubit.dart';
import '../widgets/menu_button.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  List<Widget> dashboardTabsList = <Widget>[
    const HomePage(),
    Container(),
    Container(),
    Container(),
  ];

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((Duration time) => init());
    super.initState();
  }

  init() async {
    context.read<HomeBloc>().add(const FetchAllHomeData());
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (didPop) {
          return;
        }
        showAlertDialogOnPressed(
            msg: Constants.doYouWantExitFromApp,
            onPressed: () {
              SystemNavigator.pop();
            },
            context: context);
      },
      child: BlocBuilder<DashboardCubit, int>(
        builder: (context, index) {
          return Scaffold(
           // drawer: const NavigationDrawerWidget(),
            appBar: AppBar(
              elevation: 0,
              leading: const MenuButton(),
              backgroundColor: Colors.white,
              toolbarHeight: 60,
              title:  Text(Constants.appTitle,
                  textAlign: TextAlign.center,
                  style: TypographyFontStyle.semiBold.copyWith(
                    color: AppColor.black,
                    fontSize: 20,
                  )
              ),
            ),
            body: dashboardTabsList.elementAt(index),
            bottomNavigationBar: BottomNavigationBar(
                items: const <BottomNavigationBarItem>[
                  BottomNavigationBarItem(
                      icon: Icon(Icons.home_outlined, size: 25), label: ""),
                  BottomNavigationBarItem(
                      icon: Icon(Icons.favorite_border, size: 25), label: ""),
                  BottomNavigationBarItem(
                      icon: Icon(Icons.access_time, size: 25), label: ""),
                  BottomNavigationBarItem(
                      icon: Icon(Icons.account_circle_outlined, size: 25),
                      label: ""),
                ],
                type: BottomNavigationBarType.fixed,
                currentIndex: index,
                showSelectedLabels: false,
                showUnselectedLabels: false,
                backgroundColor: const Color(0xFFEDEEF1),
                //backgroundColor: Colors.white,
                onTap: (int index) {
                  context.read<DashboardCubit>().onTap(index);
                },
                elevation: 5),
          );
        },
      ),
    );
  }
}
