# n04 - Access remote systems using SSH

## What SSH does
- ssh = log into another machine securely over the network
- In this lab there's only one machine, so I connect to "localhost"
  (localhost = this same machine). Real servers work the same way,
  just use their name or IP address instead.

## Command shapes
- ssh user@host          = log in to host as user (interactive)
- ssh host               = same, using my current user name
- ssh user@host command  = run ONE command there, show result here
- ssh host command       = same, using my current user name
- exit                   = leave an interactive ssh session
- ssh -p 2222 host       = connect on a different port (default is 22)

## Copying files with scp (works over ssh)
- scp file host:/path/   = copy MY file TO the other machine
- scp host:/path/file .  = copy a file FROM the other machine to here
  (. = the folder I'm in now)
- Order is always: source first, then destination

## First connection to a new machine
- ssh asks: "Are you sure you want to continue connecting (yes/no)?"
- Type the full word yes (not just y)
- "Permanently added ... to the list of known hosts" = normal,
  it won't ask again for that machine
- Then it asks for the password (nothing shows while typing)

## Reading ssh errors
- Could not resolve hostname = the machine name is wrong
- Permission denied          = machine answered, but login refused
                               (wrong user, password, or key)
- Connection refused         = machine answered, but nothing listening
                               on that port (sshd not running?)

## The practice task
- Goal: run hostname over ssh and save the result
- Answer: ssh localhost hostname > ~/lab5/remote-host.txt
- File contains: node1
- The password prompt still showed even with > because ssh sends
  its prompts straight to the screen, not into the input file

## My mistakes / lessons
- Typed "ssh user@host command" literally -> "Could not resolve
  hostname host". user, host, command are PLACEHOLDERS!
- Pattern to remember: anything that looks generic in a template
  (user, host, file, cmd, WORD) = fill in a real value

## Git reminder (from this session)
- ALways git pull right after reverting, BEFORE pushing
- "rejected (fetch first)" = GitHub has newer work -> git pull --rebase
- "Invalid username or token" = bad paste. Paste with Ctrl+Shift+V
  or right-click Paste, ONCE. Never Ctrl+V in the terminal.

## Getting help
- man ssh, man scp
