
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../constants/appButton.dart';
import '../../constants/app_theme.dart';
import '../../controller/loginController.dart';
import '../widget/login/isStudentCheke.dart';
import '../widget/common/promotional_footer.dart';
import '../widget/offline_indicator.dart';

class Login extends StatelessWidget {
  final LoginController loginController = Get.put(LoginController());

  Login({super.key});

  @override
  Widget build(BuildContext context) {

    return GestureDetector(
      behavior: HitTestBehavior.opaque, // يسمح للنقر في أي مكان
      onTap: () => FocusScope.of(context).unfocus(), // إزالة الفوكس
      child: Scaffold(
        backgroundColor: AppTheme.backgroundColor,
        body:

        Stack(
          children: [
            // مؤشر الاتصال بالإنترنت
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: AdvancedOfflineIndicator(showDetails: false),
            ),

            Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // شعار التطبيق
                      Align(
                        alignment: Alignment.center,
                        child: Container(
                          padding: const EdgeInsets.all(AppTheme.spacingLarge),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(AppTheme.radiusXLarge),
                            boxShadow: [
                              BoxShadow(
                                color: AppTheme.primaryColor.withOpacity(0.15),
                                blurRadius: 30,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Image.asset(
                            'assets/icon/app_icon.png',
                            width: 90,
                            height: 90,
                          ),
                        ),
                      ),

                      const SizedBox(height: AppTheme.spacingLarge),

                      // عنوان ترحيبي
                      Text(
                        "مرحباً بك",
                        textAlign: TextAlign.center,
                        style: AppTheme.headingLarge.copyWith(
                          color: AppTheme.primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 6),

                      Text(
                        "سجل دخولك للمتابعة",
                        textAlign: TextAlign.center,
                        style: AppTheme.bodyLarge.copyWith(color: Colors.grey.shade600),
                      ),

                      const SizedBox(height: AppTheme.spacingLarge),


                      // Obx(() {
                      //   // لو لسه البيانات بتتحمل
                      //   if (loginController.savedUsers.isEmpty) {
                      //     // نعرض TextField عادي بدل CircularProgressIndicator
                      //     return TextField(
                      //       controller: loginController.usernameController,
                      //       decoration: InputDecoration(
                      //         labelText: "اسم المستخدم",
                      //         hintText: "أدخل اسم المستخدم",
                      //         prefixIcon: const Icon(Icons.person_outline),
                      //         border: OutlineInputBorder(
                      //           borderRadius: BorderRadius.circular(12),
                      //         ),
                      //       ),
                      //     );
                      //   }
                      //
                      //   // لو فيه بيانات، نستخدم Autocomplete
                      //   return Autocomplete<String>(
                      //     optionsBuilder: (TextEditingValue textEditingValue) {
                      //       if (textEditingValue.text.isEmpty) {
                      //         return loginController.savedUsers
                      //             .map((u) => u['username']?.toString() ?? '');
                      //       }
                      //       return loginController.savedUsers
                      //           .map((u) => u['username']?.toString() ?? '')
                      //           .where((option) => option
                      //           .toLowerCase()
                      //           .contains(textEditingValue.text.toLowerCase()));
                      //     },
                      //     displayStringForOption: (option) => option,
                      //     fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
                      //
                      //       return TextField(
                      //         controller: controller,
                      //         focusNode: focusNode,
                      //         decoration: InputDecoration(
                      //           labelText: "اسم المستخدم",
                      //           hintText: "أدخل اسم المستخدم",
                      //           prefixIcon: const Icon(Icons.person_outline),
                      //           border: OutlineInputBorder(
                      //             borderRadius: BorderRadius.circular(12),
                      //           ),
                      //         ),
                      //       );
                      //     },
                      //     onSelected: (selection) {
                      //       print("selection=====${selection}");
                      //       loginController.usernameController.text = selection;
                      //       final selectedUser = loginController.savedUsers
                      //           .firstWhere((u) => u['username'] == selection);
                      //       loginController.passwordController.text =
                      //           selectedUser['password'] ?? '';
                      //     },
                      //   );
                      // }),
                      //
                      Obx(() {
                        final users = loginController.savedUsers;
                          if (loginController.savedUsers.isEmpty) {
                            // نعرض TextField عادي بدل CircularProgressIndicator
                            return TextField(
                              controller: loginController.usernameController,
                              decoration: InputDecoration(
                                labelText: "اسم المستخدم",
                                hintText: "أدخل اسم المستخدم",
                                prefixIcon: const Icon(Icons.person_outline),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            );
                          }
                        return Autocomplete<String>(
                          optionsBuilder: (TextEditingValue textEditingValue) {
                            if (users.isEmpty) return const Iterable<String>.empty();

                            if (textEditingValue.text.isEmpty) {
                              return users.map((u) => u['username']?.toString() ?? '');
                            }

                            return users
                                .map((u) => u['username']?.toString() ?? '')
                                .where((option) =>
                                option.toLowerCase().contains(textEditingValue.text.toLowerCase()));
                          },
                          displayStringForOption: (option) => option,
                          fieldViewBuilder: (context, textEditingController, focusNode, onFieldSubmitted) {
                            // استمع لتغييرات النص
                            textEditingController.addListener(() {
                              loginController.usernameController.text = textEditingController.text;
                            });

                            return TextField(
                              controller: textEditingController, // لازم يكون هذا
                              focusNode: focusNode,
                              decoration: InputDecoration(
                                labelText: "اسم المستخدم",
                                hintText: "أدخل اسم المستخدم",
                                prefixIcon: const Icon(Icons.person_outline),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            );
                          },
                          onSelected: (selection) {
                            loginController.usernameController.text = selection;
                            final selectedUser =
                            users.firstWhere((u) => u['username'] == selection);
                            loginController.passwordController.text =
                                selectedUser['password'] ?? '';
                          },
                        );
                      }),


                      const SizedBox(height: 16),

                      // حقل كلمة المرور مع زر إظهار/إخفاء
                      Obx(() => TextField(
                        controller: loginController.passwordController,
                        obscureText: !loginController.isPasswordVisible.value,
                        decoration: InputDecoration(
                          labelText: "كلمة المرور",
                          hintText: "********",
                          prefixIcon: const Icon(Icons.lock_outline),
                          suffixIcon: IconButton(
                            icon: Icon(loginController.isPasswordVisible.value
                                ? Icons.visibility_off
                                : Icons.visibility),
                            onPressed: () {
                              loginController.togglePasswordVisibility();
                            },
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      )),

                      const SizedBox(height: AppTheme.spacingXLarge),

                      // زر الدخول
                      Obx(() => AppButton(
                        text: "تسجيل الدخول",
                        isLoading: loginController.isLoading.value,
                        onPressed: () {
                          if (loginController.isStudent.value) {
                            loginController.select_data_Student();
                          } else {
                            loginController.select_data_user();
                          }
                        },
                      )),

                      const SizedBox(height: 12),

                      // اختيار الدخول كطالب
                      IsStudentCheke(),

                      const SizedBox(height: 12),

                      // رابط نسيان كلمة المرور
                      TextButton(
                        onPressed: () {
                          Get.snackbar("معلومة", "تواصل مع الإدارة لإعادة كلمة المرور");
                        },
                        child: Text(
                          "نسيت كلمة المرور؟",
                          style: AppTheme.bodyMedium.copyWith(
                            color: AppTheme.primaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),

                      const SizedBox(height: AppTheme.spacingXLarge),

                      // Footer ترويجي
                      PromotionalFooter(),
                    ],
                  ),
                ),
              ),
            ),
          ],
        )

      ),
    );
  }
}
