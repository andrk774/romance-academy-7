.localvar 0 arguments

:[0]
pushbltn.v self.os_type
pushi.e 4
cmp.i.v NEQ
bf [2]

:[1]
pushi.e 0
conv.i.v
pushi.e 10
conv.i.v
pushi.e 22
conv.i.v
call.i audio_play_sound(argc=3)
popz.v
pushi.e 60
push.i 100006
pushi.e 0
pop.v.i [array]self.alarm
pushi.e 1
pop.v.i 6.[instance]self.image_index
push.s "Interfaz.ini"@300
conv.s.v
call.i ini_open(argc=1)
popz.v
push.v self.idioma
push.s "Idioma"@301
conv.s.v
push.s "Interfaz"@302
conv.s.v
call.i ini_write_string(argc=3)
popz.v
call.i ini_close(argc=0)
popz.v
pushi.e 11
conv.i.v
push.v self.depth
pushi.e 5
sub.i.v
pushi.e 240
conv.i.v
pushi.e 235
conv.i.v
call.i instance_create_depth(argc=4)
popz.v
pushi.e 8
conv.i.v
call.i instance_destroy(argc=1)
popz.v
b [end]

:[2]
pushi.e 0
conv.i.v
pushi.e 10
conv.i.v
pushi.e 23
conv.i.v
call.i audio_play_sound(argc=3)
popz.v
pushi.e 60
push.i 100006
pushi.e 0
pop.v.i [array]self.alarm
pushi.e 1
pop.v.i 6.[instance]self.image_index
pushi.e 90
conv.i.v
pushi.e 0
conv.i.v
call.i alarm_set(argc=2)
popz.v
push.s "Interfaz.ini"@300
conv.s.v
call.i ini_open(argc=1)
popz.v
push.v self.idioma
push.s "Idioma"@301
conv.s.v
push.s "Interfaz"@302
conv.s.v
call.i ini_write_string(argc=3)
popz.v
call.i ini_close(argc=0)
popz.v

:[end]