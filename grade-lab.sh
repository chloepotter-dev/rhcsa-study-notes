#!/usr/bin/env bash
# grade-lab.sh - checks your fixes for the broken lab. Read-only: it changes nothing.
# Run as student, after a reboot:   bash grade-lab.sh
# (It uses sudo only to look inside artist1's home folder.)
# Spoiler warning: this file contains the expected answers.

L="$HOME/broken-lab"
[ -d "$L" ] || { echo "~/broken-lab not found. Run break-lab.sh first."; exit 1; }
cd "$L" || exit 1
pass=0; total=0
ok()  { echo "  PASS: $1"; pass=$((pass+1)); total=$((total+1)); }
bad() { echo "  FAIL: $1"; total=$((total+1)); }
chk() { if eval "$2" >/dev/null 2>&1; then ok "$1"; else bad "$1"; fi; }

echo "== 01 Shell syntax"
chk "01-syntax holds exactly one file, named 'shot notes.txt'" \
  '[ -f "01-syntax/shot notes.txt" ] && [ "$(ls -A 01-syntax | wc -l)" -eq 1 ]'

echo "== 02 User switching"
chk "/home/artist1/render.log exists and is owned by artist1" \
  '[ "$(sudo stat -c %U /home/artist1/render.log)" = artist1 ]'

echo "== 03 Redirection"
chk "good.log holds only the 3 OK lines" \
  '[ "$(cat 03-redirect/good.log)" = "$(printf "frame 0101 OK\nframe 0103 OK\nframe 0104 OK")" ]'
chk "errors.log holds only the 2 MISSING lines" \
  '[ "$(cat 03-redirect/errors.log)" = "$(printf "frame 0102 MISSING\nframe 0105 MISSING")" ]'

echo "== 04 Text filtering"
chk "errors.txt = every line with error in any case (3 lines)" \
  '[ "$(cat 04-filter/errors.txt)" = "$(grep -i error 04-filter/farm.log)" ] && [ "$(wc -l < 04-filter/errors.txt)" -eq 3 ]'
chk "failed.txt = only lines ending with FAILED (3 lines)" \
  '[ "$(cat 04-filter/failed.txt)" = "$(grep "FAILED$" 04-filter/farm.log)" ] && [ "$(wc -l < 04-filter/failed.txt)" -eq 3 ]'
chk "rnode-failed.txt = lines starting rnode AND ending FAILED (2 lines)" \
  '[ "$(cat 04-filter/rnode-failed.txt)" = "$(grep "^rnode.*FAILED$" 04-filter/farm.log)" ] && [ "$(wc -l < 04-filter/rnode-failed.txt)" -eq 2 ]'

echo "== 05 Remote access"
chk "sshd is running" 'systemctl is-active --quiet sshd'
chk "remote-host.txt holds this machine's hostname" \
  '[ "$(cat 05-remote/remote-host.txt)" = "$(hostname)" ]'
chk "received/shotlist.txt was copied and matches" \
  'cmp -s 05-remote/received/shotlist.txt 05-remote/shotlist.txt'

echo "== 06 Archives"
chk "shot042.tar.gz is now really gzip-compressed" 'gzip -t 06-archive/shot042.tar.gz'
chk "the archive lists shot042/frame0001.exr" \
  'tar -tzf 06-archive/shot042.tar.gz | grep -qx "shot042/frame0001.exr"'
chk "restore/shot042 was extracted and matches the original" \
  'cmp -s 06-archive/restore/shot042/frame0001.exr 06-archive/shot042/frame0001.exr'

echo "== 07 Text editing"
chk "render.conf is fixed exactly as the ticket asks" \
  '[ "$(cat 07-edit/render.conf)" = "$(printf "# render settings for shot042\nquality=final\noutput=/renders/shot042\nnotify=artists")" ]'

echo "== 08 File operations"
S=08-files/shots/shot01
chk "shots/shot01 exists" '[ -d "$S" ]'
chk "shot01_v001.exr was moved into shots/shot01" \
  '[ -f "$S/shot01_v001.exr" ] && [ ! -e 08-files/incoming/shot01_v001.exr ]'
chk "shot01_v002.exr was moved AND renamed to shot01_final.exr" \
  '[ "$(cat "$S/shot01_final.exr")" = "shot01 version 2" ] && [ ! -e 08-files/incoming/shot01_v002.exr ] && [ ! -e "$S/shot01_v002.exr" ]'
chk "notes.txt was copied (in both places)" \
  '[ -f "$S/notes.txt" ] && [ -f 08-files/incoming/notes.txt ]'
chk "tmp and old folders are gone" \
  '[ ! -e 08-files/incoming/tmp ] && [ ! -e 08-files/incoming/old ]'

echo "== 09 Links"
chk "latest is a soft link that works and reads version 2" \
  '[ -L 09-links/latest ] && [ "$(cat 09-links/latest)" = "shot042 version 2" ]'
chk "approved.exr is a hard link to versions/v001.exr (same inode)" \
  '[ ! -L 09-links/approved.exr ] && [ "$(stat -c %i 09-links/approved.exr)" = "$(stat -c %i 09-links/versions/v001.exr)" ]'

echo "== 10 Permissions"
chk "project folder is 750" '[ "$(stat -c %a 10-perms/project)" = 750 ]'
chk "secret.txt is 640" '[ "$(stat -c %a 10-perms/project/secret.txt)" = 640 ]'
chk "render.sh is 750" '[ "$(stat -c %a 10-perms/project/render.sh)" = 750 ]'

echo "== 11 Built-in help"
chk "line 1 is the right man section"   '[ "$(sed -n 1p 11-help/answers.txt)" = 5 ]'
chk "line 2 is the right mkdir option"  '[ "$(sed -n 2p 11-help/answers.txt)" = "-m" ]'
chk "line 3 is the right command name"  '[ "$(sed -n 3p 11-help/answers.txt)" = free ]'

echo
echo "Score: $pass / $total"
up=$(awk '{print int($1/60)}' /proc/uptime)
[ "$up" -gt 30 ] && echo "Tip: the machine has been up $up minutes. Reboot and grade again - the real exam grades after a reboot."
[ "$pass" -eq "$total" ] && echo "All tickets closed. Essential Tools: mastered."
exit 0
