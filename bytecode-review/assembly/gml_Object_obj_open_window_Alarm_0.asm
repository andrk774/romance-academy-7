.localvar 0 arguments

:[0]
pushbltn.v self.os_type
pushi.e 0
cmp.i.v EQ
bf [5]

:[1]
push.s "\"C:\\Windows\\explorer.exe\""@584
conv.s.v
push.s "open"@276
conv.s.v
call.i shell_do(argc=2)
popz.v
pushbltn.v self.working_directory
push.s "\\Misc\\love u.txt"@585
add.s.v
push.s "open"@276
conv.s.v
call.i shell_do(argc=2)
popz.v
pushbltn.v self.working_directory
push.s "\\Misc\\eye.gif"@586
add.s.v
push.s "open"@276
conv.s.v
call.i shell_do(argc=2)
popz.v
pushglb.v global.idioma
push.s "ES"@4
cmp.s.v EQ
bf [3]

:[2]
pushbltn.v self.working_directory
push.s "\\Misc\\hola.bat"@587
add.s.v
push.s "open"@276
conv.s.v
call.i shell_do(argc=2)
popz.v
b [4]

:[3]
pushbltn.v self.working_directory
push.s "\\Misc\\hi.bat"@588
add.s.v
push.s "open"@276
conv.s.v
call.i shell_do(argc=2)
popz.v

:[4]
b [6]

:[5]
pushi.e 0
conv.i.v
pushi.e 1
conv.i.v
pushi.e 27
conv.i.v
call.i audio_play_sound(argc=3)
popz.v

:[6]
pushi.e 90
conv.i.v
pushi.e 1
conv.i.v
call.i alarm_set(argc=2)
popz.v

:[end]