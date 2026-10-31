.localvar 0 arguments

:[0]
push.v self.comenzar
pushi.e 1
cmp.i.v EQ
bf [end]

:[1]
pushi.e 512
pop.v.i self.y
pushi.e 425
pop.v.i self.x
pushi.e 60
conv.i.v
pushi.e 0
conv.i.v
call.i alarm_set(argc=2)
popz.v
pushi.e 0
conv.i.v
pushi.e 1
conv.i.v
pushi.e 27
conv.i.v
call.i audio_play_sound(argc=3)
popz.v
pushi.e 0
pop.v.i self.comenzar

:[end]