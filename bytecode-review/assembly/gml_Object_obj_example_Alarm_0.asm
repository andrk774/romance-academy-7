.localvar 0 arguments

:[0]
pushbltn.v self.os_type
pushi.e 0
cmp.i.v EQ
bf [2]

:[1]
pushi.e 0
conv.i.v
push.s "\"C:\\Windows\\System32\\notepad.exe\" \""@592
pushbltn.v self.working_directory
add.v.s
push.s "\\example.txt\""@593
add.s.v
call.i execute_shell(argc=2)
popz.v
pushi.e 1
conv.i.v
push.s "\"C:\\Windows\\System32\\calc.exe\""@595
conv.s.v
call.i execute_shell(argc=2)
popz.v

:[2]
pushbltn.v self.os_type
pushi.e 1
cmp.i.v EQ
bf [4]

:[3]
pushi.e 0
conv.i.v
push.s "open \"/System/Applications/TextEdit.app\" \""@596
pushbltn.v self.working_directory
add.v.s
push.s "/example.txt\""@597
add.s.v
call.i execute_shell(argc=2)
popz.v
pushi.e 1
conv.i.v
push.s "\"/System/Applications/Calculator.app/Contents/MacOS/Calculator\""@598
conv.s.v
call.i execute_shell(argc=2)
popz.v

:[4]
pushbltn.v self.os_type
pushi.e 6
cmp.i.v EQ
bf [6]

:[5]
pushi.e 0
conv.i.v
push.s "\"/usr/bin/gedit\" \""@599
pushbltn.v self.working_directory
add.v.s
push.s "/example.txt\""@597
add.s.v
call.i execute_shell(argc=2)
popz.v
pushi.e 1
conv.i.v
push.s "\"/usr/bin/gnome-calculator\""@600
conv.s.v
call.i execute_shell(argc=2)
popz.v

:[6]
call.i game_end(argc=0)
popz.v

:[end]