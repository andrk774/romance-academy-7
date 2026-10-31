.localvar 0 arguments

:[0]
pushi.e 0
pop.v.i self.image_speed
pushi.e 0
pop.v.i self.image_index
push.v self.image_angle
pop.v.v self.angle
pushi.e 10
pop.v.i self.decrease
pushi.e 300
conv.i.v
pushi.e 0
conv.i.v
call.i alarm_set(argc=2)
popz.v

:[end]