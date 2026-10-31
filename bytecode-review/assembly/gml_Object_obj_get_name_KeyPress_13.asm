.localvar 0 arguments

:[0]
push.v self.active
pushi.e 1
cmp.i.v EQ
bf [end]

:[1]
push.v self.Text
push.s ""@138
cmp.s.v EQ
bf [3]

:[2]
pushi.e 255
pop.v.i self.image_blend
pushi.e 0
conv.i.v
pushi.e 10
conv.i.v
pushi.e 24
conv.i.v
call.i audio_play_sound(argc=3)
popz.v
pushi.e 60
conv.i.v
pushi.e 1
conv.i.v
call.i alarm_set(argc=2)
popz.v
pushi.e 60
push.i 100006
pushi.e 0
pop.v.i [array]self.alarm
pushi.e 2
pop.v.i 6.[instance]self.image_index
b [13]

:[3]
push.v self.confirmado
pushi.e 0
cmp.i.v EQ
bf [5]

:[4]
pushi.e 0
conv.i.v
pushi.e 10
conv.i.v
pushi.e 22
conv.i.v
call.i audio_play_sound(argc=3)
popz.v

:[5]
push.i 4235519
pop.v.i self.image_blend
pushglb.v global.idioma
push.s "ES"@4
cmp.s.v EQ
bf [7]

:[6]
push.s "¿Estás seguro?, no podrás cambiarlo después."@420
pop.v.s self.confirmacion
b [12]

:[7]
pushglb.v global.idioma
push.s "EN"@8
cmp.s.v EQ
bf [9]

:[8]
push.s "Are you sure ?, can not change it later."@421
pop.v.s self.confirmacion
b [12]

:[9]
pushglb.v global.idioma
push.s "RU"@11
cmp.s.v EQ
bf [11]

:[10]
push.s "Вы уверены, что?, Не можете изменить его позже."@422
pop.v.s self.confirmacion
b [12]

:[11]
push.s "Tem certeza?, Não pode alterá-lo mais tarde."@423
pop.v.s self.confirmacion

:[12]
pushi.e 1
pop.v.i self.confirmado
push.s "."@397
pop.v.s self.digit
push.s ""@138
pop.v.s self.nombre

:[13]
push.v self.save
pushi.e 1
cmp.i.v EQ
bf [15]

:[14]
push.v self.Text
push.s ""@138
cmp.s.v NEQ
b [16]

:[15]
push.e 0

:[16]
bf [end]

:[17]
pushi.e 60
push.i 100006
pushi.e 0
pop.v.i [array]self.alarm
pushi.e 1
pop.v.i 6.[instance]self.image_index
pushi.e 0
conv.i.v
pushi.e 10
conv.i.v
pushi.e 23
conv.i.v
call.i audio_play_sound(argc=3)
popz.v
push.i 65280
pop.v.i self.image_blend
push.s ""@138
pop.v.s self.confirmacion
push.s ""@138
pop.v.s self.nombre
push.s "."@397
pop.v.s self.digit
pushi.e 90
conv.i.v
pushi.e 2
conv.i.v
call.i alarm_set(argc=2)
popz.v
push.s "Interfaz.ini"@300
conv.s.v
call.i ini_open(argc=1)
popz.v
push.v self.Text
call.i string_upper(argc=1)
push.s "Nombre"@303
conv.s.v
push.s "Datos"@304
conv.s.v
call.i ini_write_string(argc=3)
popz.v
call.i ini_close(argc=0)
popz.v
pushi.e 0
pop.v.i self.active

:[end]