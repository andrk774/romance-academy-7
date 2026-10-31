.localvar 0 arguments

:[0]
pushglb.v global.idioma
push.s "ES"@4
cmp.s.v EQ
bf [2]

:[1]
pushi.e 0
conv.i.v
push.l 100000000000
conv.l.v
pushi.e 9
conv.i.v
call.i audio_play_sound(argc=3)
popz.v
b [3]

:[2]
pushi.e 0
conv.i.v
push.l 100000000000
conv.l.v
pushi.e 11
conv.i.v
call.i audio_play_sound(argc=3)
popz.v
pushi.e 2570
conv.i.v
pushi.e 10
conv.i.v
pushi.e 11
conv.i.v
call.i audio_sound_gain(argc=3)
popz.v

:[3]
pushi.e 5
pop.v.i self.image_xscale
push.d 3.5
pop.v.d self.image_yscale
pushi.e 500
pop.v.i self.x
pushi.e 130
conv.i.v
pushi.e 0
conv.i.v
call.i alarm_set(argc=2)
popz.v
pushi.e 0
conv.i.v
push.s "Background"@558
conv.s.v
call.i layer_hspeed(argc=2)
popz.v

:[end]