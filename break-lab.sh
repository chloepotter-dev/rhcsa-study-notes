#!/usr/bin/env bash
# break-lab.sh - builds a "broken" VFX studio workstation for RHCSA Essential Tools practice.
# Run as student (NOT as root):   bash break-lab.sh
# It uses sudo for a few steps (making a user, stopping a service).
# To undo EVERYTHING: revert the VM to the "clean" snapshot.
# Please don't read the rest of this file before you've tried the tickets - it gives away the setup.

set -u
if [ "$(id -u)" -eq 0 ]; then echo "Run this as student, not root."; exit 1; fi
L="$HOME/broken-lab"
if [ -e "$L" ]; then
  echo "~/broken-lab already exists. Revert to the clean snapshot first, then run this again."
  exit 1
fi
echo "Setting up the broken lab. You may be asked for student's sudo password."
sudo -v || { echo "sudo failed - stopping."; exit 1; }

mkdir -p "$L" && cd "$L" || exit 1

# ---------- 01 shell syntax: an unquoted space split one name into two files
mkdir 01-syntax
touch 01-syntax/shot 01-syntax/notes.txt

# ---------- 02 user switching: a file in artist1's home was made by root by mistake
if ! id artist1 >/dev/null 2>&1; then sudo useradd -m artist1; fi
echo 'artist1:redhat123' | sudo chpasswd
sudo touch /home/artist1/render.log

# ---------- 03 redirection: normal output and errors ended up mixed in one log
mkdir 03-redirect
cat > 03-redirect/frame-check.sh <<'EOF'
#!/usr/bin/env bash
# Checks which frames of shot042 rendered. OK lines go to standard output,
# MISSING lines go to standard error.
for f in 0101 0102 0103 0104 0105; do
  if [ "$f" = 0102 ] || [ "$f" = 0105 ]; then
    echo "frame $f MISSING" >&2
  else
    echo "frame $f OK"
  fi
done
EOF
chmod 755 03-redirect/frame-check.sh
bash 03-redirect/frame-check.sh > 03-redirect/all.log 2>&1

# ---------- 04 text filtering: a render farm log to dig through
mkdir 04-filter
cat > 04-filter/farm.log <<'EOF'
rnode01 frame 0101 render OK
rnode02 frame 0102 ERROR out of memory
rnode03 frame 0103 render OK
rnode04 frame 0104 error texture not found
rnode05 frame 0105 FAILED twice, retry OK
rnode06 frame 0106 Error license server timeout
rnode07 frame 0107 render FAILED
rnode08 frame 0108 render OK
rnode09 frame 0109 render FAILED
wsnode1 frame 0110 render FAILED
EOF

# ---------- 05 remote access: the SSH service has been stopped
mkdir 05-remote
printf 'shot040\nshot041\nshot042\n' > 05-remote/shotlist.txt
sudo systemctl stop sshd

# ---------- 06 archives: the "backup" says .tar.gz but was never compressed
mkdir -p 06-archive/shot042
for n in 0001 0002 0003; do echo "frame $n pixels" > 06-archive/shot042/frame$n.exr; done
tar -cf 06-archive/shot042.tar.gz -C 06-archive shot042

# ---------- 07 text editing: a render config with wrong settings
mkdir 07-edit
cat > 07-edit/render.conf <<'EOF'
# render settings for shot042
threads=1
quality=draft
output=/renders/shot042
EOF

# ---------- 08 file operations: a messy incoming folder
mkdir -p 08-files/incoming/tmp 08-files/incoming/old
echo "shot01 version 1" > 08-files/incoming/shot01_v001.exr
echo "shot01 version 2" > 08-files/incoming/shot01_v002.exr
echo "client notes for shot01" > 08-files/incoming/notes.txt
echo junk > 08-files/incoming/old/junk1
echo junk > 08-files/incoming/old/junk2

# ---------- 09 links: a broken "latest" link and a copy that should be a hard link
mkdir -p 09-links/versions
echo "shot042 version 1" > 09-links/versions/v001.exr
echo "shot042 version 2" > 09-links/versions/v002.exr
ln -s versions/v003.exr 09-links/latest
cp 09-links/versions/v001.exr 09-links/approved.exr

# ---------- 10 permissions: a project folder that's wide open
mkdir -p 10-perms/project
echo "client contract - do not share" > 10-perms/project/secret.txt
printf '#!/usr/bin/env bash\necho "rendering shot042..."\n' > 10-perms/project/render.sh
chmod 777 10-perms/project
chmod 666 10-perms/project/secret.txt
chmod 644 10-perms/project/render.sh

# ---------- 11 built-in help: questions to answer from the manual
mkdir 11-help

# ---------- the ticket queue
cat > TICKETS.md <<'EOF'
# Studio help desk - open tickets

Everything lives in ~/broken-lab unless a ticket says otherwise.
Work as student. Use sudo only where a ticket says you may.
When you think you're done: reboot, then run the grader.

## 01 - Shell syntax
A coworker meant to create ONE empty file called "shot notes.txt" in
01-syntax, but typed:   touch shot notes.txt
Clean up the mess so 01-syntax holds exactly one file: "shot notes.txt".

## 02 - User switching
artist1's render.log (/home/artist1/render.log) was created by root by
mistake, so artist1 doesn't own it. Become artist1 with a LOGIN shell
(password: redhat123), and as artist1, replace it with a render.log that
artist1 owns. Don't use sudo or chown for this one.

## 03 - I/O redirection
03-redirect/all.log mixes good frames and missing frames together.
Run 03-redirect/frame-check.sh ONCE so that:
  - the OK lines go into 03-redirect/good.log
  - the MISSING lines go into 03-redirect/errors.log

## 04 - Text filtering
From 04-filter/farm.log, using grep:
  a) every line containing "error" in ANY case  -> 04-filter/errors.txt
  b) only the lines that END with FAILED          -> 04-filter/failed.txt
  c) only lines that START with "rnode" AND END with FAILED
                                                  -> 04-filter/rnode-failed.txt

## 05 - Remote access
Artists report:  ssh localhost   ->   "Connection refused".
Get SSH working again (you may use sudo; the service is called sshd -
check "man systemctl" for how to start a service). Then:
  a) run hostname on localhost over ssh, save the output in
     05-remote/remote-host.txt
  b) use scp to copy 05-remote/shotlist.txt FROM localhost into
     05-remote/received/

## 06 - Archives
06-archive/shot042.tar.gz is named like a gzip archive, but it was never
compressed (try: gzip -t 06-archive/shot042.tar.gz).
  a) Replace it with a real gzip-compressed archive of the shot042 folder.
     Inside the archive, files must be listed as shot042/frame0001.exr
     (tip: run tar from inside 06-archive).
  b) Extract your new archive into 06-archive/restore

## 07 - Text editing (use vim)
Fix 07-edit/render.conf:
  - delete the line  threads=1
  - change  quality=draft  to  quality=final
  - add a new LAST line:  notify=artists

## 08 - File operations
Tidy 08-files/incoming:
  a) create 08-files/shots/shot01 (one command, parents included)
  b) move shot01_v001.exr into shots/shot01
  c) move shot01_v002.exr into shots/shot01, renamed to shot01_final.exr
  d) copy notes.txt into shots/shot01 (the original stays in incoming)
  e) delete the empty tmp folder, and the old folder with everything in it

## 09 - Links
In 09-links:
  a) "latest" is a broken soft link (points to a version that doesn't
     exist). Make "latest" a soft link that points to versions/v002.exr
     and actually works (cat latest should print version 2).
  b) approved.exr is just a copy. Replace it with a HARD link to
     versions/v001.exr

## 10 - Permissions
10-perms/project is wide open. Set:
  - the project folder      -> owner full access, group can read and
                               enter, others nothing
  - project/secret.txt      -> owner read+write, group read, others nothing
  - project/render.sh       -> same as the folder, so the owner can run it
Then prove it runs:  ./render.sh  (from inside the project folder)

## 11 - Built-in help (no internet - only man, --help, man -k)
Create 11-help/answers.txt with exactly three lines:
  line 1: the man SECTION NUMBER that describes the format of /etc/passwd
  line 2: the mkdir option that sets permissions while creating a folder
  line 3: the name of the command whose man page says it displays the
          amount of free and used memory in the system
(If man -k finds nothing, run: sudo mandb -q
 If a page is missing, run:    sudo dnf install -y man-pages)
EOF

echo
echo "Done. Your tickets are in ~/broken-lab/TICKETS.md"
echo "Read them with:   less ~/broken-lab/TICKETS.md     (q to quit)"
echo "Grade your work:  bash grade-lab.sh   (after a reboot)"
