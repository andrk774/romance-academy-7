.localvar 0 arguments

:[0]
push.v self.image_angle
pushi.e 0
cmp.i.v EQ
bf [2]

:[1]
push.v self.image_xscale
push.d 0.25
sub.d.v
pop.v.v self.image_xscale
push.v self.image_yscale
push.d 0.25
sub.d.v
pop.v.v self.image_yscale

:[2]
pushi.e 300
conv.i.v
pushi.e 0
conv.i.v
call.i alarm_set(argc=2)
popz.v

:[end]