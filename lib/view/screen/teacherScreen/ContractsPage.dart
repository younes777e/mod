import 'package:althfeth/constants/function.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../api/LinkApi.dart';
import '../../../api/apiFunction.dart';


// ===== الصفحة =====
class ContractsPage extends StatelessWidget {
  final ContractsController controller = Get.put(ContractsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('عقود  ${controller.data_user["username"]}')),

      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Obx(() {
          final userContracts = controller.allContracts
              .where((c) =>
          c['id_user'] == controller.data_user["id_user"])
              .toList();

          if (userContracts.isEmpty) {
            return Center(child: Text('لا توجد عقود'));
          }

          return ListView.builder(
            itemCount: userContracts.length,
            itemBuilder: (context, index) {
              final contract = userContracts[index];
              final bool isNotApproved = contract['status'] == 0;

              return Card(
                elevation: 4,
                margin: const EdgeInsets.symmetric(vertical: 8),
                color: isNotApproved
                    ? Colors.red.shade50
                    : Colors.green.shade50,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(14.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ===== رقم العقد + الحالة =====
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'تجديد عقد العمل',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Chip(
                            label: Text(
                              isNotApproved
                                  ? 'لم يتم القبول'
                                  : 'تم التجديد',
                              style: TextStyle(color: Colors.white),
                            ),
                            backgroundColor: isNotApproved
                                ? Colors.red
                                : Colors.green,
                          )
                        ],
                      ),

                      const Divider(),

                      // ===== التواريخ =====
                      Row(
                        children: [
                          Icon(Icons.date_range, size: 18),
                          SizedBox(width: 6),
                          Text(
                            'من ${contract['start_date']} إلى ${contract['end_date']}',
                          ),
                        ],
                      ),

                      const SizedBox(height: 8),

                      // ===== الملاحظة =====
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.note, size: 18),
                          SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              contract['notes'],
                              style: TextStyle(color: Colors.grey[800]),
                            ),
                          ),
                        ],
                      ),

                      // ===== زر الاعتماد =====
                      if (isNotApproved) ...[
                        const SizedBox(height: 12),
                        Align(
                          alignment: Alignment.centerRight,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              Get.defaultDialog(
                                title: 'تأكيد اعتماد العقد',
                                middleText: 'هل أنت متأكد من اعتماد هذا العقد؟',
                                textConfirm: 'نعم، اعتماد',
                                textCancel: 'إلغاء',
                                confirmTextColor: Colors.white,
                                cancelTextColor: Colors.grey,
                                buttonColor: Colors.green,
                                onConfirm: () {
                                  controller.update_contract(contract['id_contract']);

                                  Get.back(); // إغلاق الديالوج
                                },
                              );

                            },
                            icon: Icon(Icons.check),
                            label: Text('اعتماد العقد'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                            ),
                          ),
                        ),
                      ]
                    ],
                  ),
                ),
              );
            },
          );
        }),
      ),
    );
  }
}









// ===== الكنترولر =====
class ContractsController extends GetxController {
  var data_user ;

  var allContracts = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    // جلب الـ id_user من Get.arguments عند فتح الصفحة

    data_user = Get.arguments;
    selectContracts();
  }

  void selectContracts()async {

    final response = await handleRequest<dynamic>(
      isLoading: RxBool(false),
      loadingMessage: "جاري تحميل ...",
      useDialog:true,
      immediateLoading: true,
      action: () async {
        return await postData(Linkapi.selectContracts, {
          "id_user": data_user["id_user"]
        });
      },
    );

    if (response == null) return;

    if (response is! Map) {
      mySnackbar("خطأ", "فشل الاتصال بالخادم");
      return;
    }

    if (response["stat"] == "ok") {
      allContracts.assignAll(List<Map<String, dynamic>>.from(response["data"]));
    } else if(response["stat"]=="no") {
      allContracts.clear();
    }else{
      String errorMsg = response["msg"] ?? "تعذّر تحميل ";
      mySnackbar("خطأ", errorMsg);
    }
  }

  // ===== اعتماد العقد =====
  void update_contract(int id_contract) async{
    // البحث عن العقد
    final index = allContracts.indexWhere((c) => c['id_contract'] == id_contract);
    if (index != -1) {
      final response = await handleRequest<dynamic>(
        isLoading: RxBool(false),
        loadingMessage: "جاري تحميل ...",
        useDialog:true,
        immediateLoading: true,
        action: () async {
          return await postData(Linkapi.update_contract, {
            "id_contract": id_contract
          });
        },
      );

      if (response == null) return;

      if (response is! Map) {
        mySnackbar("خطأ", "فشل الاتصال بالخادم");
        return;
      }

      if (response["stat"] == "ok") {
        allContracts[index]['status'] = 1; // اعتماد العقد
        allContracts.refresh(); // تحديث الـ UI

      } else if(response["stat"]=="no") {
        mySnackbar("تنبية", "لم يتم الموافقة بشكل صحيح الرجاء المحاوله لاحثا");

      }else{
        String errorMsg = response["msg"] ?? "تعذّر تحميل ";
        mySnackbar("خطأ", errorMsg);
      }

    }
  }
}
