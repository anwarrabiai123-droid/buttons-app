# ButtonsApp — IPA بأزرار (SwiftUI) + بناء أوتوماتيكي

هاد المشروع كيبني تطبيق iPhone فيه أزرار، ويصدر `ButtonsApp.ipa` عبر GitHub Actions
(بلا ما تحتاج Mac عندك). من بعد كتوقّعو وتثبتو من الـ PC بـ Sideloadly.

## 1) شنو تحط فـ GitHub (Upload)

حط **هاد الملفات كلها** فـ مستودع GitHub جديد:

```
project.yml
ButtonsApp/ButtonsApp.swift
ButtonsApp/ContentView.swift
.github/workflows/build.yml
README.md
```

> ⚠️ خاص الـ structure يبقى بحال ما هو (المجلدات `ButtonsApp/` و`.github/workflows/`).
> فـ GitHub: **Add file → Upload files**، وجرّ المجلد كامل من Windows (كيحافظ على المجلدات).

## 2) خطوات GitHub

1. سير لـ https://github.com → **Sign up** (مجاني) إلا ما عندكش حساب.
2. **New repository** → سميه `buttons-app` → **Private** ولا Public → **Create**.
3. فـ الصفحة ديال المستودع: **Add file → Upload files** → جرّ الملفات/المجلدات → **Commit changes**.
4. منين تكون فـ المستودع: تبويب **Actions** → إلا طلب منك، اضغط **I understand my workflows, go ahead and enable them**.
5. فـ ليسر: اختار **Build IPA** → **Run workflow** → **Run workflow** (الأزرار الخضراء).
6. تسنى ~3-5 دقايق. منين يولي ✅، دخل لهاد الـ run → تحت **Artifacts** → حمّل **ButtonsApp-ipa**.
7. فكّ الضغط على الـ zip → غادي تلقى **`ButtonsApp.ipa`**.

> ملاحظة: المستودعات الخاصة كتستهلك دقايق macOS من الحصة المجانية (~200 دقيقة/شهر
> بحساب مضاعف 10x). كل build كياخد ~3 دقايق، يعني كافي. إلا بغيتي بلا حدود:
> خلي المستودع **Public**.

## 3) التثبيت على الآيفون من الـ PC (Sideloadly)

1. حمّل **Sideloadly** من https://sideloadly.io (Windows).
2. إلا طلب، ثبّت **iTunes** ولا **Apple Devices** من Microsoft Store (باش يتعرف على الآيفون).
3. وصّل الآيفون بـ USB → فـ الآيفون اضغط **Trust**.
4. حل Sideloadly → جرّ `ButtonsApp.ipa` فـ الخانة → دخل **Apple ID** ديالك → **Start**.
5. دخل كود 2FA إلا طلب → تسنى حتى يكمل.
6. فـ الآيفون: **Settings → General → VPN & Device Management** → اختار الحساب ديالك → **Trust**.
7. iOS 16+ : **Settings → Privacy & Security → Developer Mode** → خليه **On** → عاود شعل الآيفون.
8. حل التطبيق **Buttons** من الشاشة الرئيسية. 🎉

> الحساب المجاني: التطبيق كيبقى **7 أيام** ومن بعد خاصك تعاود تسطبو بنفس الخطوات.
> حساب Apple Developer مدفوع (99$/عام): كيبقى سنة كاملة.

## 4) بدّل الأزرار

فـ `ButtonsApp/ContentView.swift` بدّل هاد الجزء:

```swift
private let items: [PanelItem] = [
    .init(icon: "🎯", title: "AIM"),
    ...
]
```

من بعد عاود دير commit فـ GitHub، والـ workflow غادي يعاود يبني IPA جديد بوحدو.

## 5) حدود مهمة

- هاد التطبيق **واجهة فقط** (أزرار + حالة). ما كيقدرش يقرا/يكتب فـ ذاكرة تطبيق آخر
  (بحال Free Fire) حيت iOS كيمنع هادشي (sandbox). إلا بغيتي وظائف حقيقية، خاصها
  تكون وظائف ديال التطبيق نفسو (حسابات، حفظ، شبكة…).
- ما كاينش أي كسر حماية ولا تعديل على تطبيقات أخرى فـ هاد المشروع.
