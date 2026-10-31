.localvar 0 arguments

:[0]
pushi.e 1
pop.v.i self.image_index
push.v self.image_xscale
push.d 0.1
add.d.v
pop.v.v self.image_xscale
push.v self.image_yscale
push.d 0.1
add.d.v
pop.v.v self.image_yscale
pushi.e 0
conv.i.v
pushi.e 1
conv.i.v
pushi.e 21
conv.i.v
call.i audio_play_sound(argc=3)
popz.v

:[end]