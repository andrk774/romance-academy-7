.localvar 0 arguments

:[0]
push.v self.anim
pushi.e 1
cmp.i.v EQ
bf [2]

:[1]
pushi.e 512
pop.v.i self.x
pushi.e 384
pop.v.i self.y
push.v self.s
pop.v.v self.spd
pushi.e 1
pop.v.i self.image_alpha
pushi.e 15
conv.i.v
pushi.e 0
conv.i.v
call.i alarm_set(argc=2)
popz.v
pushi.e 0
pop.v.i self.anim

:[2]
push.v self.mini
pushi.e 1
cmp.i.v EQ
bf [7]

:[3]
push.v 35.view_radius
pushi.e -400
cmp.i.v GT
bf [5]

:[4]
push.v 35.view_radius
pushi.e 15
sub.i.v
pop.v.v 35.view_radius
b [7]

:[5]
push.v 35.view_radius
pushi.e -400
cmp.i.v LTE
bf [7]

:[6]
call.i game_end(argc=0)
popz.v

:[7]
push.v self.spd
pop.v.v self.image_speed

:[end]