// features/home/providers/control.dart
import 'package:flutter/widgets.dart';
import 'package:market_app/prov/api.dart';
import 'package:url_launcher/url_launcher.dart';

class Control extends ChangeNotifier {
  Api api = Api();
  TextEditingController mes = TextEditingController();
  var storeddata;
  Future StoreData() async {
    storeddata = await api.StoreData();
    print("storeddata===$storeddata");
    print("storeddata===$storeddata");
    notifyListeners();
  }

  Future<void> whatsapp() async {
    print(mes.text);
    // رقم الهاتف لازم يكون بصيغة دولية بدون صفر في البداية
    final String phone = '${api.phone.text}'; // ← استبدل الرقم برقمك
    final String message = Uri.encodeComponent("${mes.text}");
    print(message);
    final Uri url = Uri.parse('https://wa.me/$phone?text=$message');

    if (!await launchUrl(
      url,
      mode: LaunchMode.externalApplication, // يفتح تطبيق واتساب مباشرة
    )) {
      throw Exception('Could not launch WhatsApp');
    }
  }

  Future<void> Telegram() async {
    final String phone = '${api.phone.text}'; // رقمك الأصلي
    final String cleanPhone = phone;//.replaceAll('+', ''); // حذف علامة +

    final Uri url = Uri.parse('https://t.me/$cleanPhone');

    if (await canLaunchUrl(url)) {
      if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
        throw Exception('Could not launch Telegram');
      }
    } else {
      throw Exception('Telegram not installed');
    }
  }
}



// Consumer<Control>(builder: (context, val, child) {
//           return