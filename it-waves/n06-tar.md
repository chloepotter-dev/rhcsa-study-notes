# n06 - Archive and compress with tar, gzip, bzip2

## Archive vs compress
- Archive  = pack many files/folders into ONE file (like a box)
- Compress = make a file smaller (like vacuum-sealing a box)
- tar does archiving, and can compress at the same time with z or j
- An archive (backup.tar.gz) is a file made my tar, NOT a folder.

## tar letters (remember: Create, lisT, eXtract)
- c = create an archive
- t = list what's inside
- x = extract (unpack)
- z = gzip compression    (.tar.gz)
- j = bzip2 compression   (.tar.bz2, smaller but slower)
- f = file name of the archive - ALWAYS LAST, right before the name
- -C folder = extract INTO that folder (capital C)

## Common commands
- tar -cf  a.tar dir          = archive, no compression
- tar -czf a.tar.gz dir       = archive + gzip
- tar -cjf a.tar.bz2 dir      = archive + bzip2
- tar -tf  a.tar              = list contents (add z or j if compressed)
- tar -xzf a.tar.gz           = extract here
- tar -xzf a.tar.gz -C dest   = extract into dest
- Order for create: archive name FIRST, then what goes in it

## Single-file compression (replaces the original file)
- gzip file     -> file.gz        gunzip file.gz   -> back to file
- bzip2 file    -> file.bz2       bunzip2 file.bz2 -> back to file
- bzip2 may not be installed: sudo dnf install -y bzip2
- which bzip2 = check if a program is installed

## The practice task
- tar -czf backup.tar.gz project     (create)
- tar -tzf backup.tar.gz             (check: project/ and project/readme.txt)
- mkdir lab6
- tar -xzf backup.tar.gz -C lab6     (extract into lab6)
- ls lab6/project                    (shows readme.txt)

## My mistakes / lessons
- Typed a.tar.gz and dir literally from the table -> "dir: Cannot stat"
  Table names are BLANKS. Swap in real names before pressing Enter.
- A failed tar create can still leave an empty archive behind
  -> remove it with rm
- Before enter, ask: does every world name something real?

## Real world (VFX)
- Studios use tar to achieve finished shots/projects before moving
  them off expensive fast storage

## Getting help
man tar, man gzip, man bzip2
