.localvar 0 arguments

:[0]
pushglb.v global.idioma
push.s "ES"@4
cmp.s.v EQ
bf [2]

:[1]
pushi.e 0
conv.i.v
pushi.e 100
conv.i.v
pushi.e 7
conv.i.v
call.i audio_play_sound(argc=3)
popz.v
b [end]

:[2]
pushi.e 0
conv.i.v
pushi.e 100
conv.i.v
pushi.e 10
conv.i.v
call.i audio_play_sound(argc=3)
popz.v
pushi.e 10010
conv.i.v
pushi.e 2
conv.i.v
pushi.e 10
conv.i.v
call.i audio_sound_gain(argc=3)
popz.v
push.d 0.5
pop.v.d self.s
push.d 0.75
pop.v.d self.spd

:[end]