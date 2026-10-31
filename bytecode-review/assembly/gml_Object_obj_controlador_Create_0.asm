.localvar 0 arguments

:[0]
call.i scr_load(argc=0)
popz.v
pushglb.v global.quest
pop.v.v self.old_quest
pushi.e 1
pop.v.i self.set_alarm
pushi.e 0
pop.v.i global.textbox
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
pushi.e 20
conv.i.v
pushi.e 5
conv.i.v
call.i irandom_range(argc=2)
pushi.e 10
conv.i.v
pushi.e 0
conv.i.v
call.i irandom_range(argc=2)
call.i choose(argc=2)
pop.v.v global.dado

:[end]