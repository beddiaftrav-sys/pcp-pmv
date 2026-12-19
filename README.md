# pcp-pmv

نسخ ونقل الملفات في الطرفية مع شريط تقدّم جميل.
Copy and move files in the terminal with a beautiful progress bar.

```
⠹ Copying ━━━━━━━━━━━━━━━━━━━━━━━━╸━━━━  88% 300.6/340.6 MiB 85.2 MB/s 00:01
⠹ 34/40 movie.mkv ━━━━━━━━━━╸━━━━━━━━━━  52% 20.8/40.0 MiB  85.2 MB/s 00:01
╭─ ✔ Copied ───────────────╮
│  Files  40  in 3 folders │
│   Size  340.6 MiB        │
│   Time  4s               │
│  Speed  85.2 MiB/s       │
╰──────────────────────────╯
```

## التثبيت · Install

يعمل على Arch و Debian و Fedora ومشتقاتها (Manjaro، CachyOS، EndeavourOS، Ubuntu، Mint، Pop!_OS، RHEL…).
Works on Arch, Debian, Fedora and their derivatives.

```sh
curl -fsSL https://raw.githubusercontent.com/beddiaftrav-sys/pcp-pmv/main/install.sh | sh
```

السكربت يثبّت `python3` ومكتبة `rich` بمدير حزم توزيعتك (`pacman` أو `apt` أو `dnf`)، ثم يضع `pcp` و `pmv` في `/usr/local/bin`.
The script installs `python3` and `rich` with your package manager, then puts `pcp` and `pmv` in `/usr/local/bin`.

| | |
|---|---|
| التثبيت في `~/.local/bin` · install to `~/.local/bin` | `curl -fsSL …/install.sh \| sh -s -- --user` |
| الحذف · uninstall | `curl -fsSL …/install.sh \| sh -s -- --uninstall` |

أو من المستودع · or from a clone:

```sh
git clone https://github.com/beddiaftrav-sys/pcp-pmv
cd pcp-pmv
sh install.sh
```

### Arch (حزمة · package)

```sh
git clone https://github.com/beddiaftrav-sys/pcp-pmv
cd pcp-pmv
makepkg -si
```

## الاستعمال · Usage

```sh
pcp  SOURCE... DEST     # نسخ · copy
pmv  SOURCE... DEST     # نقل · move
```

مثل `cp` و `mv`، والمجلدات تُنسخ كاملة دون `-r`.
Same as `cp` and `mv`; folders are copied recursively without `-r`.

| الخيار · Option | |
|---|---|
| `-f`, `--force` | استبدال الملفات الموجودة دون سؤال · overwrite existing files without asking |
| `-n`, `--no-clobber` | تخطي الملفات الموجودة دون سؤال · skip existing files without asking |
| `-m`, `--move` | نقل بدل النسخ (مثل `pmv`) · move instead of copy |
| `-V`, `--version` | رقم الإصدار · version |

## المزايا · Features

- شريط إجمالي وشريط للملف الحالي، مع السرعة والوقت المتبقي · overall bar plus a per-file bar, with speed and time remaining.
- إذا وُجدت ملفات في الوجهة يسأل مرة واحدة قبل البدء: استبدال الكل، تخطي الكل، أو إلغاء · asks once before starting when files already exist.
- Ctrl+C لا يترك ملفا ناقصا: الكتابة في ملف مؤقت `.name.part` ثم إعادة تسمية · never leaves a half-written file.
- النقل داخل نفس القرص فوري؛ بين قرصين يُحذف كل ملف من المصدر بعد اكتمال نسخه · same-disk moves are instant; across disks each source file is removed only after it is fully copied.
- تفريغ دوري إلى القرص، فلا يصل الشريط إلى 100% قبل كتابة البيانات فعلا (مهم مع USB) · periodic flush so the bar is honest on slow USB drives.
- يحافظ على التواريخ والصلاحيات والروابط الرمزية · keeps timestamps, permissions and symlinks.
- يتحقق من المساحة المتاحة قبل البدء · checks free space first.

## ملاحظة · Note

حزمة Performance Co-Pilot تحمل هي أيضا أمرا اسمه `pcp`. إن كانت مثبتة عندك فالأمر الذي يسبق في `PATH` هو الذي يعمل.
The Performance Co-Pilot package also ships a command named `pcp`. If you have it installed, whichever comes first in `PATH` wins.

## الترخيص · License

MIT
