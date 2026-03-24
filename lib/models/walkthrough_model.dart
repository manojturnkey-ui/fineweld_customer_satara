import '../main.dart';
import '../utils/images.dart';

class WalkModel {
  String Function() imagePath;
  String title;
  String subtitle;

  WalkModel(this.imagePath, this.title, this.subtitle);
}

List<WalkModel> walkthroughList = [
  WalkModel(
          () => appStore.isDarkMode ? home_dark : home_light,
      'Highest CapEx Sales OTC \nYear 2021-2022',
      'Mr. A. N. Sahasrabuddhe, born in Bhusawal, Vidarbha, \nstarted his career in industrial \napplications and welding in 1981...'),
  WalkModel(
          () => appStore.isDarkMode ? create_dark : create_light,
      'Welding & Automation Division',
      'KEMPERwas founded in Vreden, Germany in1977 \nand is a pioneer and a leader in technology\nin the eld of welding smoke extraction...'),
  WalkModel(
          () => appStore.isDarkMode ? profile_dark : profile_light,
      "Material Handling Division",
      'Jungheinrich are global leaders \nin the manufacturer and development of advanced materials\n handling technology, from forklifts to fully automated warehouses...'),
];
