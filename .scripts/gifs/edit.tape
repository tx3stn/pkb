Set Height 600
Source '/vhs/.scripts/gifs/base.tape'

Output edit.gif
Require nvim

# create the daily note to edit
Set TypingSpeed 0s
Hide
Type "pkb new --no-edit"
Enter
Sleep 0.8s
Enter
Sleep 0.8s
Type "clear"
Enter
Show
Set TypingSpeed 0.16s

Type "pkb edit"
Enter 1
Sleep 2s

Type "/"
Sleep 0.4s
Type "daily"
Sleep 0.4s
Down 1
Sleep 0.3s
Enter 1
Sleep 3s
