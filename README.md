# 📥 أداة التحميل المباشر من منصة Threads على أندرويد (مشروع خيري مجاني)
### Threads Direct Video Downloader for Android (`Full` & `Lite` Editions)

> **🤍 وقفٌ خيريٌّ علميٌّ مجاني:**
> أُنشئ هذا المشروع لوجه الله تعالى؛ لتيسير حفظ المقاطع التعليمية والهادفة من منصة **Threads** على أجهزة أندرويد بنقرة واحدة، مع مراعاة اختلاف سعات الأجهزة بين الهواتف الحديثة والهواتف ذات المساحة المحدودة.
> **إعداد وتوثيق:** **Mrs My** | حساب GitHub: `msrhy131-lab`

---

## ⚖️ اختر النسخة المناسبة لهاتفك (I أو II)

| القسم | الفئة المستهدفة | الحجم التقريبي | المميزات المشمولة |
| :---: | :--- | :---: | :--- |
| **I. النسخة الكاملة (`Full`)** | الهواتف ذات السعة التخزينية الجيدة | ~110 MB | أعلى جودة فيديو وصوت (مع `FFmpeg`) + حفظ في `Download/Threads` + ربط تلقائي مع تطبيق **YTDLnis**. |
| **II. النسخة الخفيفة (`Lite`)** | الهواتف البسيطة أو ذات المساحة المحدودة | < 35 MB | تحميل سريع وخفيف بصيغة MP4 مباشرة (بدون `FFmpeg`) + حفظ في `Download/Threads` دون استهلاك الذاكرة. |

---

## 🚀 التثبيت التلقائي بأمر واحد (في تطبيق Termux)

### 🔹 أولاً (I): تثبيت النسخة الكاملة (`Full Edition`)
انسخ الأمر التالي بالكامل والصقه في **Termux** ثم اضغط **Enter**:
```bash
printf "https://%s.%s/%s/%s/main/install_full.sh" "raw" "githubusercontent.com" "msrhy131-lab" "Threads-Direct-Downloader" | xargs curl -sL | bash

``` 

### 🔹 ثانياً (II): تثبيت النسخة الخفيفة (`Lite Edition`)
انسخ الأمر التالي بالكامل والصقه في **Termux** ثم اضغط **Enter**:
```bash
printf "https://%s.%s/%s/%s/main/install_lite.sh" "raw" "githubusercontent.com" "msrhy131-lab" "Threads-Direct-Downloader" | xargs curl -sL | bash

``` 
