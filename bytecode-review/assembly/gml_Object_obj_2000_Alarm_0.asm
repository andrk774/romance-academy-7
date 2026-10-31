.localvar 0 arguments

:[0]
push.s "Interfaz.ini"@300
conv.s.v
call.i file_exists(argc=1)
conv.v.b
not.b
bf [2]

:[1]
call.i room_goto_next(argc=0)
popz.v
b [end]

:[2]
pushi.e 3
conv.i.v
call.i room_goto(argc=1)
popz.v

:[end]