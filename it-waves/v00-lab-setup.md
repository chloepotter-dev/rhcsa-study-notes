# v00 - Lab setup

## my lab
- VM name in VMware : RHEL10 (the OS inside is Rocky Linux 10.2)
- VM files live in C:\VMs\RHEL10 (NOT in OneDrive)
- 2 CPUs, 4 GB RAM, 20 GB main disk (nvme0n1)
- 2 extra blank 5 GB disks for storage labs: sda and sdb
- Hostname: node1. User: student (has sudo)
- Snapshot "clean" = fresh start. Revert to it before every lesson.

## Commands I learned
- cat /etc/redhat-release = which Linux version this is
- nproc                   = how many CPUs
- free -h                 = how much memory
- lsblk                   = list disks and partitions
- getenforce              = SELinux mode (should say Enforcing)
- sudo hostnamectl set-hostname NAME = change the hostname permanently
- hostnamectl --static    = show the saved hostname
- sudo useradd -m -s /bin/bash NAME = make a user with a home folder and bash
- id NAME                 = check a user exists and see its groups
- sudo systemctl reboot   = restart the machine

## Problems I hit and how I fixed them
- "student is not in the sudoers file"
  Fix: su - (become root), then usermod -aG wheel student
  The wheel group = people allowed to use sudo.
  Always use -aG (append). Without -a it removes your other groups.
- sudo still failed after adding wheel
  Fix: log out and log back in (or reboot). New groups only apply at a new login.
- VM was stored in OneDrive and got locked ("appears to be in use")
  Fix: moved the VM folder to C:\VMs, reopened it with File > Open.
- NVMe disk option was greyed out
  Reason: the VM was running. Used SCSI instead (works while running).
- git clone asked for a username
  Reason: I typed the repo name wrong. Check spelling first.

## Exam tips
- Always reboot and re-check. Changes must survive a reboot.
- Take snapshots BEFORE doing a challenge, never after.
