# V02 - Log in and switch users

## Lesson prep (not the exam task)
- sudo useradd -m alice  = make user alice with a home folder
- sudo passwd alice      = give alice a password
- "BAD PASSWORD: shorter than 8 characters" is only a warning.
  When root/sudo sets it, the short password is still saved.

## Targets (what mode the system boots into)
- systemctl get-default                = which target it boots into
- systemctl is-active multi-user.target = is that target running
- multi-user.target = normal text-mode, many users can log in

## Switching users
- su alice      = become alice, but STAY in my current folder and settings
- su - alice    = become alice with a LOGIN shell
                  (goes to /home/alice, uses alice's settings)
                  The dash matters! The exam usually wants su -
- su - alice -c "CMD" = run one command as alice, then come right back
- exit          = leave the switched shell, go back to who I was
                  (it prints "logout")
- su asks for the password of the user I'm switching TO (alice's)

## sudo versions
- sudo -u alice CMD = run one command as alice (needs MY password)
- sudo -i           = becomes root with a login shell
- sudo whoami       = prints root (quick sudo test)

## How to tell who I am
- Look at the prompt: alice@node1 vs student@note1
- whoami = my user name
- id     = my user ID and groups
- pwd    = which folder I'm in

## File ownership
- ls -l shows the owner in the 3rd column, group in the 4th:
  -rw-r--r--. 1 alice alice 0 Dec 5 lab2.txt
                 ^owner ^group
- Whoever creates a file owns it.
  So to make a file owned by alice, BE alice when you create it.
  (sudo touch would make root the owner = wrong)

## My mistakes / lessons
- login alice did nothing: login only works for root
- Typed commands.md as a command -> use cat to READ a file
- ~rhcsa-lab-ok (no slash) failed:
    ~/folder = folder in MY home
    ~name    = the home folder of user "name"
- Run the checker as student, not alice:
  the checker uses sudo, and alice isn't allowed to use sudo

## Getting help
- man su, man sudo
