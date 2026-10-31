.localvar 0 arguments

:[0]
pushi.e 330
conv.i.v
pushi.e 240
conv.i.v
call.i random_range(argc=2)
pushi.e 0
conv.i.v
call.i alarm_set(argc=2)
popz.v
push.v 16.image_xscale
pop.v.v self.image_xscale
push.v 16.image_yscale
pop.v.v self.image_yscale
push.v 16.x
pushi.e 14
push.v self.image_xscale
mul.v.i
add.v.v
pop.v.v self.x
push.v 16.y
pushi.e 119
push.v self.image_yscale
mul.v.i
sub.v.v
pop.v.v self.y
pushi.e 0
pop.v.i self.image_speed
pushi.e 0
pop.v.i self.image_index
pushi.e 1
pop.v.i self.close
pushi.e 0
pop.v.i self.anim

:[end]