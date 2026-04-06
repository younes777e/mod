@echo off
echo ====================================
echo تنظيف مشروع Flutter
echo ====================================
echo.

echo [1/6] حذف مجلد build...
if exist "build" (
    rmdir /s /q "build"
    echo تم حذف build
) else (
    echo build غير موجود
)

echo [2/6] حذف مجلد .dart_tool...
if exist ".dart_tool" (
    rmdir /s /q ".dart_tool"
    echo تم حذف .dart_tool
) else (
    echo .dart_tool غير موجود
)

echo [3/6] حذف ملفات Flutter plugins...
if exist ".flutter-plugins" del /q ".flutter-plugins"
if exist ".flutter-plugins-dependencies" del /q ".flutter-plugins-dependencies"
echo تم حذف ملفات plugins

echo [4/6] حذف مجلد android\.gradle...
if exist "android\.gradle" (
    rmdir /s /q "android\.gradle"
    echo تم حذف android\.gradle
) else (
    echo android\.gradle غير موجود
)

echo [5/6] حذف مجلد android\app\build...
if exist "android\app\build" (
    rmdir /s /q "android\app\build"
    echo تم حذف android\app\build
) else (
    echo android\app\build غير موجود
)

echo [6/6] حذف مجلد android\build...
if exist "android\build" (
    rmdir /s /q "android\build"
    echo تم حذف android\build
) else (
    echo android\build غير موجود
)

echo.
echo ====================================
echo تم التنظيف بنجاح!
echo ====================================
echo.
echo الخطوات التالية:
echo 1. أغلق VS Code تماماً
echo 2. أعد تشغيل الجهاز
echo 3. افتح المشروع مرة أخرى
echo 4. نفذ: flutter pub get
echo 5. نفذ: flutter run
echo.
pause
