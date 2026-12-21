# n11 - Locate, read, and use system documentation

## Why it matters
- No internet in the exam room - man, info, and /usr/share/doc
  are ALL the help I get. Practice using them!

## Setup (once, if missing)
- sudo dnf install -y man-pages info   = extra pages + info reader
- sudo mandb -q                        = build the search index
  ("nothing appropriate" from man -k = index not built yet)

## Finding the right page
- man -k word      = search all page descriptions (same as apropos)
- man -k word | grep '^word '   = only lines starting with that word
- whatis name      = one-line summary + section number
- man -w ls        = where the page file lives

## Reading a page
- man ls           = open the manual for ls
- man 5 group      = open the page from a SPECIFIC section
- COMMAND --help   = quick short summary (faster than man)
- info ls          = the longer GNU manual

## Inside man (the pager)
- Space      = next screen
- /word      = search forward, then Enter
- n          = next match
- q          = quit

## Man sections (the number in brackets)
- 1 = user commands       e.g. ls(1)
- 5 = file formats        e.g. group(5) = format of /etc/group
- 8 = admin commands      e.g. mandb(8)
- Same name cam exist in several sections: man passwd (command)
  vs man 5 passwd (the /etc/passwd file format)

## Package docs
- ls /usr/share/doc   = one folder per installed package
- rpm -qd package     = list a package's documentation files
- head -n 8 file      = first 8 lines of a file

## The practice task
- man ls -> /size -> -S sorts by file size, largest first
- man -k group | grep '^group '  ->  group (5) - user group file
- man 5 group to confirm
- echo -S > lab11/answer.txt
- echo 5 >> lab11/answer,txt     (> starts the file, >> adds a line)

## My mistakes / lessons
- Thought it was -s. Options are CASE-SENSTIVE:
   - s = print each file's size     -S = SORT by size
  Always read the man line carefully.

## Exam tip
- Forgot an option?  man COMMAND, then /keyword
- Need a config file's format?  man 5 FILENAME
- Don't know the command name?  man -k keyword
