# n03 - grep and regular expressions

## What grep does
- grep searches text and prints only the LINES that match
- grep word file = show lines in file that contain word
- Capital letters matter: grep ERROR won't find "error"

## grep options
- -i = ignore case (ERROR, error, Error all match)
- -v = invert: show lines that do NOT match
- -c = count matching lines (prints a number)
- -n = show line numbers
- -r = search every line in a folder
       (protected files need sudo, or you get "Permission denied")
- -E = extended patterns (lets you use | for "or" and +)

## Pattern symbols (put the pattern in 'single quotes')
- ^       = start of line     grep '^2026' file
- $       = end of line       grep 'db$' file
- .       = any one character
- *       = repeat the thing before it, any number of times (even zero)
- [ab]    = one character: a or b
- a|b     = a OR b (needs -E)   grep -E 'ERROR|WARNING' file
- +       = one or more of the thing before (needs -E)

## grep with a pipe
- grep can read another command's output:
  cat server.log | grep -i error
  ps aux | grep sshd

## Building the practice log file (lesson prep)
- First echo line uses >  (starts the file)
- The rest use >>         (add to the file)

## The practice task
- Goal: find all "error" lines (any case) and save them
- Answer: grep -i error server.log > ~/lab4/errors.txt
~ Result: 3 lines (ERROR twice, error once)
- Combines grep + redirection (>) from the last section

## My mistakes / lessons
- Used cd on a file -> "Not a directory". cd = folders, cat = read files
- Ran the checker before doing the task -> it only grades, it doesn't do it
- Ran cat on server.log before creating it -> "No such file"
- Wrote /lab4 instead of ~/lab4:
    /lab4  = top of the whole system (wrong place)
    ~/lab4 = inside my home folder
- Typed WORD and FILE literally -> CAPITALS in templates = blanks to fill in
- Spaces around > make commands easier to read: cmd > file

## Getting help
- man grep
