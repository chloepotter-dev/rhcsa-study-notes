# V01 - shell syntax

## Reading the prompt: student@node1:~$
- student = who I am
- node1   = which machine
- ~       = which folder I'm in (~ means my home folder)
- $       = normal user.  # = root (be careful!)

## How a command is built
- command  option  arguement
- Example: ls -l /etc/hostname
  ls = the command, -l = option (long list), /etc/hostname = what to look at
- Always put a space between each part.

## Exit status: type echo $? right after a command
- 0   = it worked
- 1   = missing something (like mkdir with no name)
- 2   = bad option or the path doesn't exist
- 127 = command not found (typo, like "lab" instead of "ls")

## Paths
- ~ = my home folder (/home/student)
- / = "go inside"
- ~/lab1/notes.txt = the file notes.txt, inside lab1, inside my home folder
- Commands work in whatever folder I'm in, unless I give a full path.
  My mistake: I was in ~/rhcsa-lab-ok, so lab1 got me there by accident.
- pwd = shows which folder I'm in
- touch can make a file, but NOT the folder it goes in. Make the folder first.

## Spaces and quotes
- touch my file    = makes TWO files: "my" and "file"
- touch "my file"  = makes ONE file called "my file"
- A space-split can say nothing and still be wrong (exit status 0).

## Making things
- mkdir NAME   = make a folder
- touch NAME   = make an empty file
- ls -l FOLDER = list what's inside, in detail
- rmdir NAME   = delete an empty folder
- rm NAME      = delete a file

## Getting help
- COMMAND --help = quick summary
- man COMMAND    = full manual (q to quit). Works in the exam!
