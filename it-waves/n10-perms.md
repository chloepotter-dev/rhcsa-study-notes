# n10 - File permissions

## Reading ls -l
  -rw-r-----.  1 student student ... notes.txt
  ^\_/\_/\_/^
  | u  g  o  SELinux marker (the dot)
  type
- First character = TYPE:  - = file   d = directory   l = link
- Then 3 groups of 3:  user (owner) | group | others
- ls -ld dir = show the folder ITSELF, not what's inside it

## What r, w, x mean
|   | On a FILE          | On a DIRECTORY                 |
|---|--------------------|--------------------------------|
| r | read the contents  | list the names inside (ls)     |
| w | change it          | create/delete files inside     |
| x | run it as a program| ENTER it (cd) and use files in |

## The numbers (add them up per group)
- r = 4,  w = 2,  x = 1
- 7 = rwx (4+2+1)   6 = rw- (4+2)   5 = r-x (4+1)
- 4 = r--           0 = ---
- Common ones:
    644 = rw-r--r--   normal file
    640 = rw-r-----   file, others locked out
    755 = rwxr-xr-x   normal folder / program
    750 = rwxr-x---   folder, others locked out

## chmod: change permissions
- Numbers (sets everything at once):
    chmod 640 file
- Letters (changes one thing):
    chmod u+x file   = give the user (owner) execute
    chmod g+w file   = give the group write
    chmod o-r file   = take read away from others
    u = user, g = group, o = others, a = all
    + = add, - = remove

## Reading errors
- cat: x: Permission denied     = missing r on the file
- cd: x: Permission denied      = missing x on the directory

## The practice task
- mkdir lab10
- touch lab10/notes.txt  ->  chmod 640 lab10/notes.txt
- mkdir lab10/shared     ->  chmod 750 lab10/shared
- Create FIRST, then chmod (two seperate commands)

## My mistakes / lessons
- Used touch to make "shared" -> it became a FILE (-rwxr-x---),
  not a directory. Green name = executable file.
  touch = files, mkdir = folders!
- Fix: rm lab10/shared -> mkdir lab10/shared -> chmod 750 lab10/shared
- Check the FIRST character of ls -l to see what something really is

## Real world (VFX)
- 750 on a shared project folder = owner full access, the artist
  group can read/enter, everyone else is locked out
- Same idea protects render storage and shot folders

## Getting help
- man chmod, man ls
