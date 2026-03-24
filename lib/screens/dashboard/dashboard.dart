import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ionicons/ionicons.dart';
import 'package:nb_utils/nb_utils.dart';

import '../../components/text_styles.dart';
import '../../main.dart';
import '../../utils/colors.dart';
import '../../utils/images.dart';
import '../create_ticket.dart';
import '../fragments/product_registration.dart';
import '../fragments/home_fragment.dart';
import '../fragments/ticket_history.dart';
import '../fragments/profile_fragment.dart';
import 'notification_screen.dart';
import 'settings_screen.dart';

class DashboardScreen extends StatefulWidget {
  static final GlobalKey<_DashboardScreenState> dashboardKey =
      GlobalKey<_DashboardScreenState>();

  DashboardScreen({Key? key}) : super(key: dashboardKey);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  void switchToTicketTab() {
  setState(() {
    currentPageIndex = 2;
  });
}

  int currentPageIndex = 0;

  List<String> title = [getStringAsync('company_name', defaultValue: 'Dashboard'), 'Products Registration', 'Ticket', 'Ticket History', 'Profile'];
  List<Widget> screens = [
    DashboardApp(),
    ProductRegistrationApp(),
    CreateTicketScreen(),
    ServiceHistoryScreen(),
    CompanyProfileApp(),
  ];

  @override
  Widget build(BuildContext context) {
    return Observer(builder: (context) {
      return Scaffold(
        appBar: AppBar(
          surfaceTintColor: appStore.isDarkMode ? scaffoldDarkColor : context.scaffoldBackgroundColor,
          backgroundColor: appStore.isDarkMode ? scaffoldDarkColor : context.scaffoldBackgroundColor,
          elevation: 0,
          title: Text(
            title[currentPageIndex],
            style: primarytextStyle(color: appStore.isDarkMode ? scaffoldLightColor : scaffoldDarkColor),
          ),
          leading: Image.asset(app_icon),
          actions: [
            if (currentPageIndex == 0)
              SvgPicture.asset(notification_icon, color: appStore.isDarkMode ? scaffoldLightColor : scaffoldDarkColor, width: 22, height: 22).onTap(() {
                NotificationScreen().launch(context);
              }),
            if (currentPageIndex == 2)
              ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: scribblrPrimaryColor,
                    elevation: 0,
                  ),
                  child: Text(
                    'Publish',
                    style: TextStyle(color: Colors.white),
                  )),
            if (currentPageIndex == 1 || currentPageIndex == 3) Image.asset(search_icon, color: appStore.isDarkMode ? scaffoldLightColor : scaffoldDarkColor, width: 28, height: 28).onTap(() {}),
            if (currentPageIndex == 4)
              SvgPicture.asset(settings_icon, color: appStore.isDarkMode ? scaffoldLightColor : scaffoldDarkColor, width: 22, height: 22).onTap(() {
                SettingsScreen().launch(context);
              }),
            16.width,
          ],
        ),
        body: screens[currentPageIndex],
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          elevation: 0,
          currentIndex: currentPageIndex,
          onTap: (int index) {
            setState(() {
              currentPageIndex = index;
            });
            log(screens[currentPageIndex]);
          },
          unselectedItemColor: appStore.isDarkMode ? scaffoldLightColor : scaffoldDarkColor,
          selectedItemColor: scribblrPrimaryColor,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          iconSize: 24,
          items: <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Icon(
                Ionicons.home_outline,
                color: appStore.isDarkMode ? scaffoldLightColor : scaffoldDarkColor,
              ),
              activeIcon: Icon(Ionicons.home, color: scribblrPrimaryColor),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Ionicons.cube_outline,
                color: appStore.isDarkMode ? scaffoldLightColor : scaffoldDarkColor,
              ),
              activeIcon: Icon(Ionicons.cube_outline, color: scribblrPrimaryColor),
label: 'Products',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Ionicons.add_circle,
                size: 32,
                color: scribblrPrimaryColor,
              ),
              activeIcon: Icon(Ionicons.add_circle, color: scribblrPrimaryColor),
              label: 'Ticket',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Ionicons.time_outline,
                color: appStore.isDarkMode ? scaffoldLightColor : scaffoldDarkColor,
              ),
              activeIcon: Icon(Ionicons.time_outline, color: scribblrPrimaryColor),
label: 'History',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Ionicons.person_outline,
                color: appStore.isDarkMode ? scaffoldLightColor : scaffoldDarkColor,
              ),
              activeIcon: Icon(Ionicons.person, color: scribblrPrimaryColor),
              label: 'Profile',
            ),
          ],
        ),
      );
    });
  }
}
