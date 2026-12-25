#!/bin/bash
# Emülatörde Bütçe Takibi'ni kurar, kayıt ekler, her sekmeyi açar; ekran görüntüsü ve çökme kaydı toplar.
set -u
OUT=smoke-out; mkdir -p $OUT
P=com.dragony.butcetakibi
adb root || true; sleep 4; adb wait-for-device
adb install -r -g app/build/outputs/apk/debug/app-debug.apk 2>&1 | tee $OUT/install.txt
adb logcat -c

# Ekrandaki yazıya (text ya da content-desc) dokunur
tap() {
  adb shell uiautomator dump /sdcard/ui.xml >/dev/null 2>&1
  adb pull /sdcard/ui.xml $OUT/ui.xml >/dev/null 2>&1
  local b
  b=$(python3 - "$1" <<'PY'
import re,sys
t=open('smoke-out/ui.xml',encoding='utf-8').read()
q=sys.argv[1]
for m in re.finditer(r'<node [^>]*>',t):
    n=m.group(0)
    if f'text="{q}"' in n or f'content-desc="{q}"' in n:
        b=re.search(r'bounds="\[(\d+),(\d+)\]\[(\d+),(\d+)\]"',n)
        x1,y1,x2,y2=map(int,b.groups()); print((x1+x2)//2,(y1+y2)//2); break
PY
)
  echo "tap '$1' -> ${b:-YOK}" | tee -a $OUT/steps.txt
  [ -n "$b" ] && adb shell input tap $b
  sleep 2
}
shot() { sleep 2; adb exec-out screencap -p > $OUT/$1.png; }

# 1) Boş açılış
adb shell monkey -p $P -c android.intent.category.LAUNCHER 1 >/dev/null 2>&1; sleep 8
tap "Allow"; shot 01-empty

# 2) Üç kayıt ekle (ekleme ekranı tutar alanına odakla açılır)
add() { # tutar, gelir mi
  adb shell am start -W -n $P/.ui.EditTransactionActivity --es tx_type "$2" >/dev/null 2>&1; sleep 4
  adb shell input text "$1"; sleep 1
  [ "$3" != "" ] && tap "$3"
  adb shell input keyevent 111; sleep 1
  shot "02-edit-$1"
  tap "Save"
}
add 32500 INCOME "Salary"
add 1450 EXPENSE "Groceries"
add 640 EXPENSE "Eating out"

adb shell am start -W -n $P/.ui.MainActivity >/dev/null 2>&1; sleep 4; shot 03-overview
adb shell input swipe 160 560 160 200 300; shot 03b-overview-scrolled
tap "Activity"; shot 04-activity
tap "Charts"; shot 05-charts
adb shell input swipe 160 560 160 200 300; shot 05b-charts-scrolled
tap "Budget"; shot 06-budget
tap "Set a budget"; sleep 2; adb shell input text "3000"; tap "Save"; shot 07-budget-set
tap "Overview"; shot 08-overview-budget
adb shell am start -W -n $P/.ui.SettingsActivity >/dev/null 2>&1; sleep 4; shot 09-settings
adb shell input swipe 160 560 160 200 300; shot 09b-settings-scrolled
adb shell am force-stop $P

# Koyu tema: seçim düğmeleri okunuyor mu
adb shell cmd uimode night yes; sleep 3
adb shell am start -W -n $P/.ui.MainActivity >/dev/null 2>&1; sleep 4; shot 10-dark-overview
tap "Activity"; shot 11-dark-activity
tap "Charts"; shot 12-dark-charts
adb shell am start -W -n $P/.ui.SettingsActivity >/dev/null 2>&1; sleep 4; shot 13-dark-settings
adb shell input swipe 160 560 160 200 300; shot 13b-dark-settings-scrolled
adb shell am start -W -n $P/.ui.EditTransactionActivity >/dev/null 2>&1; sleep 4; adb shell input keyevent 111; shot 14-dark-edit
adb shell am force-stop $P
adb shell cmd uimode night no

adb logcat -d -b crash > $OUT/crash.txt
adb logcat -d '*:E' > $OUT/errors.txt
echo "--- crash buffer ---"; head -150 $OUT/crash.txt
grep -E "AndroidRuntime|FATAL|$P" $OUT/errors.txt | head -80
rm -f $OUT/ui.xml
