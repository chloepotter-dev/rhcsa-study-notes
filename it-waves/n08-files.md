# n08 - Create, copy, move, and delete files and directories

## Making things
- mkdir dir          = make a folder
- mkdir -p a/b/c     = make the whole chain, parent folders included
- mkdir -p lab8/a lab8/b = make several at once (space between them)
- touch file         = make an empty file
- echo text > file   = make a file holding text (replaces content)

## Looking
- ls dir      = list a folder
- ls -R dir   = list a folder AND everything inside its subfolders
- cat file    = show what's in a file

## Copying: cp SOURCE DEST (always needs both!)
- cp file folder/         = copy file INTO folder (same name)
- cp file folder/newname  = copy and give it a new name
- cp -r dir newdir        = copy a whole folder (-r = recursive)
- "missing destination file operand" = I forgot the DEST part,

## Moving / renaming: mv SOURCE DEST
- Same folder, new name  -> RENAME    mv a/one.txt a/two.txt
- Different folder       -> MOVE      mv a/one.txt b/
- mv on folders doesn't need -r

## Deleting (no trash can - it's gone!)
- rm file     = delete a file
- rmdir dir   = delete an EMPTY folder
- rm -r dir   = delete a folder and everything in it (careful!)

## Overwriting - IMPORTANT
- cp and mv OVERWRITE an existing file with the same name WITHOUT asking
- cp -i / mv -i = ask before overwriting (safer)

## Reading errors
- rm: cannot remove 'x': Is a directory  = use rm -r for folders
- rmdir: ... Directory not empty         = rmdir only removes empty folders
- No such file or directory              = check spelling and path

## The practice task
- mkdir -p lab8/a lab8/b
- echo data > lab8/a/one.txt
- cp lab8/a/one.txt lab8/b/
- mv lab8/a/one.txt lab8/a/two.txt
- Order matters: COPY before RENAME (after the rename, one.txt is gone)

## My mistakes / lessons
- cp with no destination -> "missing destination file operand"
- mv lab8/a/one.txt lab8/b/one.txt MOVED it to b instead of renaming,
  and silently overwrote the copy in b. lab8/a ended up empty.
  Fix: cp lab8/b/one.txt lab8/a/two.txt
- Lesson: for a rename, the DEST must be in the SAME folder

## Getting help
- man cp, man mv, man rm, man mkdir 
