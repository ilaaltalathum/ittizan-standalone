# خلاصة الاتزان — نسخة مستقلة (Render)

نسخة ثابتة مستقلة من موقع خلاصة الاتزان، تُبنى تلقائيًا على Render.
`build.sh` يجمع ملفات الموقع ثم ينزّل ملفات الصوت كلها إلى `dist/a/`، فالصوت يُقدَّم من نفس الاستضافة.

- الملفات: index.html · 1-sum.json · 1-media.json · 1-tx-*.json · 1-dur.json
- الصوت: dist/a/<code>.mp3 (المصدر مسجّل في audio-sources.tsv)
- الروابط في 1-media.json نسبية (a/<code>.mp3) فتشغّل على أي استضافة.
auto-deploy probe 03:35:06
