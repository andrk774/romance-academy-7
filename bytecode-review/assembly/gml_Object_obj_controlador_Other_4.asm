.localvar 0 arguments

:[0]
pushbltn.v self.room
pushi.e 5
cmp.i.v EQ
bf [2]

:[1]
pushi.e 60
conv.i.v
pushi.e 0
conv.i.v
call.i alarm_set(argc=2)
popz.v

:[2]
push.s "Interfaz.ini"@300
conv.s.v
call.i ini_open(argc=1)
popz.v
push.s "ES"@4
conv.s.v
push.s "Idioma"@301
conv.s.v
push.s "Interfaz"@302
conv.s.v
call.i ini_read_string(argc=3)
pop.v.v global.idioma
push.s "ES"@4
conv.s.v
push.s "Nombre"@303
conv.s.v
push.s "Datos"@304
conv.s.v
call.i ini_read_string(argc=3)
pop.v.v global.Name
call.i ini_close(argc=0)
popz.v

:[end]