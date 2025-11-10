import 'package:flutter/material.dart';
import 'package:market_app/componant/inpput.dart';
import 'package:market_app/prov/prov.dart';
import 'package:provider/provider.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();

    return Consumer<Control>(
      builder: (context, val, child) {
        return Scaffold(
          appBar: AppBar(title: const Text('Home Page')),
          body: Center(
            child: Form(
              key: formKey, // ✅ الفورم مربوط بالمفتاح
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // رقم الموبايل
                  SizedBox(
                    height: 80,
                    width: 300,
                    child: InputApp(
                      hint: 'ادخل رقم الموبايل',
                      controller: val.api.phone,
                      icon: const Icon(Icons.phone),
                      keyboard: TextInputType.phone,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "من فضلك ادخل رقم الموبايل";
                        } else if (value.length < 10) {
                          return "رقم الموبايل غير صالح";
                        }
                        return null;
                      },
                    ),
                  ), 
                  //message
                  SizedBox(
                    height: 80,
                    width: 300,
                    child: InputApp(
                      hint: 'ادخل الرسالة',
                      controller: val.mes,
                      icon: const Icon(Icons.phone),
                      keyboard: TextInputType.phone,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "من فضلك ادخل الرسالة ";
                        } 
                        return null;
                      },
                    ),
                  ),

                  // القطاع
                  SizedBox(
                    height: 80,
                    width: 300,
                    child: InputApp(
                      hint: 'ادخل القطاع',
                      controller: val.api.sector,
                      icon: const Icon(Icons.business),
                      keyboard: TextInputType.text,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "القطاع مطلوب";
                        }
                        return null;
                      },
                    ),
                  ),

                  // المدينة
                  SizedBox(
                    height: 80,
                    width: 300,
                    child: InputApp(
                      hint: 'ادخل المدينة',
                      controller: val.api.city,
                      icon: const Icon(Icons.location_city),
                      keyboard: TextInputType.text,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "المدينة مطلوبة";
                        }
                        return null;
                      },
                    ),
                  ),

                  // الدولة
                  SizedBox(
                    height: 80,
                    width: 300,
                    child: InputApp(
                      hint: 'ادخل الدولة',
                      controller: val.api.country,
                      icon: const Icon(Icons.public),
                      keyboard: TextInputType.text,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "الدولة مطلوبة";
                        }
                        return null;
                      },
                    ),
                  ),
                  Text(val.storeddata==null? '' : '${val.storeddata['message'] }'),
                  const SizedBox(height: 25),
                  // زر الإرسال
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            // ✅ كل الحقول صحيحة
                            val.StoreData();
                            val.whatsapp();
                          }
                        },
                        child: const Text('WhatsApp'),
                      ),
                      const SizedBox(width: 20),
                      ElevatedButton(
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            // ✅ كل الحقول صحيحة
                            val.StoreData();
                            val.Telegram();
                          }
                        },
                        child: const Text('telegram'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
