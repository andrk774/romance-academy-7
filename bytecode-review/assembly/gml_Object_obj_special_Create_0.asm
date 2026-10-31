.localvar 0 arguments

:[0]
pushi.e 120
conv.i.v
pushi.e 0
conv.i.v
call.i alarm_set(argc=2)
popz.v
pushi.e 0
pop.v.i self.image_speed
pushi.e 825
pop.v.i self.x
pushglb.v global.idioma
push.s "ES"@4
cmp.s.v EQ
bf [2]

:[1]
pushi.e 0
conv.i.v
pushi.e 1000
conv.i.v
pushi.e 8
conv.i.v
call.i audio_play_sound(argc=3)
popz.v
b [3]

:[2]
pushi.e 0
conv.i.v
pushi.e 1000
conv.i.v
pushi.e 12
conv.i.v
call.i audio_play_sound(argc=3)
popz.v
pushi.e 2880
conv.i.v
pushi.e 2
conv.i.v
pushi.e 12
conv.i.v
call.i audio_sound_gain(argc=3)
popz.v

:[3]
push.d 5.75
pop.v.d self.image_xscale
push.d 3.5
pop.v.d self.image_yscale

:[end]