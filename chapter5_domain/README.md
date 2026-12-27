# فصل ۵ — مدل‌سازی دامنه

- `chapter5_domain.tex`: گزارش فارسی کامل. فونت B Nazanin و Times New Roman را روی سیستم خود نصب کنید (فونت‌ها در بسته نیستند).
- `diagrams/01_*.puml` تا `06_*.puml`: شش نمای قابل ویرایش PlantUML، `domain_full.puml`: نمودار جامع.
- `diagrams/*.png`: تصاویر اولیه Graphviz، حاصل همان فهرست کلاس‌ها و روابط؛ نیازی به نصب PlantUML برای کامپایل اولیه نیست.
- `diagrams/*.dot`: منبع تصاویر اولیه Graphviz.

## ساخت گزارش

در پوشه پروژه:

```sh
xelatex chapter5_domain.tex
xelatex chapter5_domain.tex
```

برای تولید مجدد نمودارها با PlantUML (به Java و Graphviz و PlantUML نیاز دارد):

```sh
./render_uml.sh
xelatex chapter5_domain.tex
xelatex chapter5_domain.tex
```

اگر فایل jar را به‌جای فرمان plantuml دارید:

```sh
PLANTUML_JAR=/path/to/plantuml.jar ./render_uml.sh
```

برای نمودار جامع به صورت مستقل:

```sh
plantuml -tsvg diagrams/domain_full.puml
```

در Overleaf، همه فایل‌ها را با حفظ ساختار پوشه‌ها بارگذاری و XeLaTeX را انتخاب کنید؛ فونت‌های مجاز خود را اضافه کنید. بعد از ساخت نمودارهای PlantUML می‌توانید توضیح مربوط به تولید تصاویر اولیه با Graphviz را در متن سند به‌روز کنید.

نام و مشارکت واقعی اعضای تیم و موارد باز را پیش از تحویل تکمیل کنید. منابع PlantUML در محیط تهیه فایل قابل اجرا نبودند؛ تصاویر اولیه از Graphviz هستند.
