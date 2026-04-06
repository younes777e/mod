# حل مشكلة توقف Flutter عند assembleDebug

## المشكلة
المشروع يتوقف عند `Running Gradle task 'assembleDebug'...` بسبب:
- خطأ `Out of memory` في Flutter
- خطأ `Could not start worker thread`
- Flutter قديم (3.24.1 من أغسطس 2024)

## الحلول المطلوبة (بالترتيب)

### ✅ الحل 1: إعادة تشغيل الجهاز
```
أعد تشغيل اللابتوب الآن لتحرير الذاكرة
```

### ✅ الحل 2: تنظيف المشروع
بعد إعادة التشغيل، نفذ السكريبت:
```cmd
clean_project.bat
```

أو يدوياً:
```cmd
rmdir /s /q build
rmdir /s /q .dart_tool
rmdir /s /q android\.gradle
rmdir /s /q android\app\build
rmdir /s /q android\build
```

### ✅ الحل 3: تحديث Flutter
```cmd
flutter upgrade --force
flutter doctor -v
```

إذا استمرت المشكلة، أعد تثبيت Flutter:
1. احذف مجلد Flutter القديم: `C:\Users\ACER\AppData\Local\Android\flutter`
2. حمّل أحدث نسخة من: https://flutter.dev/docs/get-started/install/windows
3. فك الضغط في مكان جديد
4. أضف المسار الجديد لمتغيرات البيئة (PATH)

### ✅ الحل 4: إعادة بناء المشروع
```cmd
flutter pub get
flutter pub upgrade
flutter run
```

### ✅ الحل 5: إذا استمرت المشكلة
جرب البناء مباشرة بدون Flutter daemon:
```cmd
cd android
gradlew clean
gradlew assembleDebug
```

## التغييرات المطبقة

### تم تحديث `android/gradle.properties`:
- تقليل استهلاك الذاكرة من 4GB إلى 2GB
- تفعيل Gradle daemon للأداء الأفضل
- تفعيل البناء المتوازي
- تفعيل التخزين المؤقت

## ملاحظات مهمة
- Flutter 3.24.1 قديم جداً (أكثر من سنة)
- يُنصح بالتحديث لـ Flutter 3.27+ (أحدث نسخة مستقرة)
- تأكد من وجود ذاكرة كافية (8GB RAM على الأقل)
- أغلق البرامج الأخرى أثناء البناء

## إذا لم تنجح كل الحلول
قد تحتاج لإعادة إنشاء مجلد android:
```cmd
flutter create --platforms=android .
```
ثم أعد نسخ ملفات التكوين المخصصة.
