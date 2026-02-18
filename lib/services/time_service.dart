import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class TimeService {

  static void init() {
    tz.initializeTimeZones();
    tz.setLocalLocation(tz.getLocation('America/Santo_Domingo'));
  }

  static String getHoraActual() {
    final now = tz.TZDateTime.now(tz.local);

    return "${now.day}/${now.month}/${now.year} "
           "${now.hour.toString().padLeft(2, '0')}:"
           "${now.minute.toString().padLeft(2, '0')}:"
           "${now.second.toString().padLeft(2, '0')}";
  }
}
