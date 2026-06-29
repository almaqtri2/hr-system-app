ملف lib معدّل جاهز للاستخدام — تفقّد التعليمات التالية قبل التشغيل

1) أين تحط ملفات الـ API في XAMPP
   - انسخ محتوى مجلد "php" الموجود مع ملفات المشروع إلى:
     C:/xampp/htdocs/BSYS_HR_APP/
     أو أي مجلد تختاره، ثم استخدم نفس الاسم في base URL أدناه.

2) إعداد base URL (عنوان السيرفر) للتشغيل على المحاكِي (emulator)
   - لمحاكي أندرويد (Android Studio emulator) استخدم:
     http://10.0.2.2/BSYS_HR_APP
   - لمحاكي Genymotion استخدم:
     http://10.0.3.2/BSYS_HR_APP
   - لتجربة على هاتف حقيقي: استخدم عنوان الـ IPv4 لجهازك (من ipconfig)
     مثل: http://192.168.1.10/BSYS_HR_APP

3) كيفية ضبط التطبيق ليستخدم هذا العنوان
   - التطبيق يقرأ قيمة key بإسم "serverApiUrl" من SharedPreferences.
   - أسهل طريقة: افتح تطبيقك في دارت/فلاتر، وانتقل للـ Connection Settings داخل التطبيق (إذا موجود)
     أو أضف قيمة يدوياً باستخدام كود صغير أو Debug console:
     SharedPreferences prefs = await SharedPreferences.getInstance();
     await prefs.setString('serverApiUrl', 'http://10.0.2.2/BSYS_HR_APP');

4) Endpoints الموجودة (تم العثور عليها في ملفات الـ API المرسلة)
   - testConnect.php
   - login.php
   - (ملفات الـ Permissions و Leaves موجودة داخل مجلدات فرعية)

5) ماذا غيّرت في هذا المجلد lib
   - core/class/crud.dart: تم تحسينه ليقبل GET و POST، وإضافة مهلة وقيم افتراضية.
   - core/linkapi.dart: إضافة تعليق توضيحي لاستخدام 10.0.2.2 للمحاكي.
   - لم أغير بقية الملفات حتى لا أكسر بنيتك الحالية — تغييرات بسيطة وآمنة.

6) إذا واجهت خطأ CORS (أخطاء في المتصفح/خادم) أضف في بداية كل سكربت PHP:
   header("Access-Control-Allow-Origin: *");
   header("Content-Type: application/json; charset=UTF-8");

إذا تبي، أقدر أجهز نسخة مضغوطة من هذا المجلد lib علشان تسحبها مباشرة وتستبدل مجلد lib في مشروعك.
