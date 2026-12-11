# n07 - Create and edit text files (vim)

## Getting vim
- vi is always installed on Red Hat systems
- vim (the improved version) comes from: sudo dnf install -y vim-enhanced
- Same keys in both
- which vim = check if it's installed

## Other ways to create/edit files (no editor)
- touch file          = make an empty file
- echo text > file    = write text, REPLACING what's there
- echo text >> file   = ADD text to the end
- cat file            = show the file

## vim has modes
- Normal mode = keys are COMMANDS (vim starts here)
- Insert mode = keys type TEXT (shows -- INSERT -- at the bottom)
- Esc = always gets you back to normal mode
- If typing does weird things, press Esc and start again

## Getting into insert mode
- i = insert before the cursor
- o = open a NEW line below and start typing

## Moving around (normal mode)
- arrow keys = move
- gg = jump to FIRST line
- G  = jump to LAST line
- /text then Enter = search for text (n = next match)

## Editing (normal mode)
- dd = delete the whole current line
- u  = undo (press again to undo more)

## Saving and quitting (normal mode, typed at the bottom)
- :w   = save
- :q   = quit (only works if nothing changed)
- :wq  = save and quit
- :q!  = quit WITHOUT saving (throw away changes)

## The practice task
- vim lab7.txt -> i -> alpha / beta / gamma -> Esc -> :wq
- vim lab7.txt -> cursor on beta -> dd
- G -> o -> delta -> Esc -> :wq
- Result: alpha, gamma, delta

## Swap file warning (E325: ATTENTION)
- vim keeps a hidden backup (.name.swp) while editing
- If a session ends without saving, the swap file stays behind
- "NEWER than swap file" = the real file is newer -> press d (delete swap)
- Otherwise -> press r (recover), then :wq to save
- Avoid it: always :wq before closing or rebooting

## My lessons
- cd ~ first! The task said home directory, and I was in my notes folder
- Paste in vim only in insert mode (Ctrl+Shift+V)

## Getting help
- vimtutor = built-in vim tutorial (about 30 minutes)
- In vim: :help
