.localvar 0 arguments

:[0]
push.v self.image_index
pushi.e 37
cmp.i.v GT
bf [2]

:[1]
pushi.e 38
pop.v.i self.image_index
call.i audio_stop_all(argc=0)
popz.v

:[2]
push.v 35.view_radius
pushi.e 200
cmp.i.v GTE
bf [end]

:[3]
pushi.e 1
pop.v.i self.image_speed
pushi.e 8
conv.i.v
call.i audio_exists(argc=1)
conv.v.b
not.b
bf [end]

:[4]
pushi.e 0
conv.i.v
pushi.e 1000
conv.i.v
pushi.e 8
conv.i.v
call.i audio_play_sound(argc=3)
popz.v

:[end]