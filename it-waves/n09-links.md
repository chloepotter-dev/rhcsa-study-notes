# n09 - Hard links and soft (symbolic) links

## What's an inode?
- Every file's data lives in an "inode" (a numbered spot on the disk)
- A file NAME just points to an inode
- ls -i shows the inode number (first column)

## Hard link: ln existing new
- A SECOND NAME for the exact same data (same inode)
- Link count goes up (the number after the permissions: 2, 3,...)
- Delete the original -> the hard link STILL WORKS (data stays
  until the last name is deleted)
- Can't cross filesystems/disks
- Can't link to a directory

## Soft (symbolic) link: ln -s target linkname
- A tiny seperate file that stores a PATH to the target
- Has its OWN inode
- ls -l shows it with an l at the start and an arrow:
  lrwxrwxrwx ... base-soft.txt -> base.txt
- Delete the original -> soft link is BROKEN
  (cat says "No such file or directory")
- CAN cross filesystems
- CAN link to a directory

## The soft link path trap
- The target path is read starting from the LINK'S OWN folder
- Link inside links/ pointing at links/base.txt:
    RIGHT: ln -s base.txt links/base-soft.txt
    WRONG: ln -s links/base.txt links/base.soft.txt
           (looks for links/links/base.txt = broken)
- Safe alternative: use a full path starting with /
    ln -s /home/student/links/base.txt links/base-soft.txt

## Useful commands
- ls -li dir        = long list with inode numbers
- readlink linkname = show where a soft link points
- echo text >> file = add a line to a file (> would replace it)

## The practice task
- mkdir links
- echo lab9 > links/base.txt
- ln links/base.txt links/base-hard.txt      (hard)
- ln -s base.txt links/base-soft.txt         (soft)
- ls -li links -> base.txt and base-hard.txt share inode 26426033,
  link count 2; base-soft.txt has its own inode and -> base.txt

## Quick compare
|                  | Hard link | Soft link |
|------------------|-----------|-----------|
| Inode            | same      | its own   |
| Original deleted | works     | broken    |
| Other disks      | no        | yes       |
| Directories      | no        | yes       |

## My mistakes / lessons
- Used cd on practice.md again -> cat reads files, cd enters folders
- Typed rhcsa-lab-setup instead of rhcsa-lab-ok -> check spelling
- Ran the checking commands before doing the steps -> do the task first
- Commands typed while VMware isn't focused go to windows:
  click inside the VM first (or Ctrl+G)

## Real world (VFX)
- Studios use soft links a lot, e.g. a "latest" link that points to
  the newest version of a shot or render

## Getting help
- man ln
