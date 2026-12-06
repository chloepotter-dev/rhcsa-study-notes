# n02 - Input/output redirection

## the 3 streams (every command has these)
- 0 = stdin  (standard input)  = what goes IN (usually the keyboard)
- 1 = stdout (standard output) = normal results
- 2 = stderr (standard error)  = error messages
- 1 and 2 both show on screen by default, but they are SEPERATE.
  That's why an error can print before normal output.

## Redirection symbols
- cmd > file       = send normal output to file (REPLACES what was there)
- cmd >> file      = ADD normal output to the end of file
- cmd 2> file      = send errors to file
- cmd > a 2> b     = normal output to a, errors to b
- cmd > file 2>&1  = BOTH output and errors into one file
                     (order matters: > file must come first)
- cmd 2> /dev/null = throw errors away (/dev/null = trash can)
- cmd < file       = feed a file into a command as input
- cmd1 | cmd2      = pipe: output of cmd1 goes INTO cmd2
- cmd | tee file   = save to file AND show on screen

## Handy commands from the video
- echo "text"  = print text
- cat file     = show a file
- head -n 5    = first 5 lines only
- wc -l        = count lines
- uptime -p    = how long the machine has been running

## The practice task
- Goal: ls two paths, good output to ok.txt, error to err.txt
- Answer: ls /etc/hostname /nonexistent > ~/lab3/ok.txt 2> ~/lab3/err.txt
- No output on screen = it worked (everything went to files)
- ls can make more than one path: ls PATH1 PATH2

## My mistakes / lessons
- Typed "cmd" from the table -> cmd, file, USER are PLACEHOLDERS.
  Replace them, never type them. Extra words become extra arguments.
- Spelling matters: "nonexistent" not "nonexistant"
  (checker looked for the exact word)
- Typed ~ alone -> "Is a directory". Use cd ~ to go home.
- Use the up arrow to bring back the last command and edit it.
- > replaces a file each time, so re-running a fixed command
  cleans up the old contents automatically.

## Getting help
- man bash  (search for REDIRECTION: type /REDIRECTION then Enter)
- man tee
